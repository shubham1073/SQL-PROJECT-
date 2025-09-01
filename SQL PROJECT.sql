create database stock_market ; 
use stock_market ;

create table customer (
customer_id INT primary key auto_increment ,
first_name varchar ( 25 ) ,
last_name varchar ( 25 )  , 
city varchar ( 25 ) , 
id_proof varchar ( 25 ) , 
phone varchar ( 12 ) unique ,  
creat_date timestamp 
); 

INSERT INTO customer (first_name, last_name, city, id_proof, phone) VALUES
('Amit', 'Sharma', 'Mumbai', 'PAN Card', '901234560001'),
('Priya', 'Verma', 'Delhi', 'PAN Card', '901234560002'),
('Rahul', 'Patel', 'Ahmedabad', 'PAN Card', '901234560003'),
('Sneha', 'Reddy', 'Hyderabad', 'PAN Card', '901234560004'),
('Karan', 'Malhotra', 'Chennai', 'PAN Card', '901234560005'),
('Neha', 'Singh', 'Bangalore', 'PAN Card', '901234560006'),
('Ravi', 'Mehta', 'Pune', 'PAN Card', '901234560007'),
('Anita', 'Joshi', 'Jaipur', 'PAN Card', '901234560008'),
('Vikram', 'Kapoor', 'Kolkata', 'PAN Card', '901234560009'),
('Pooja', 'Nair', 'Kochi', 'PAN Card', '901234560010');

create table stocks (
stock_id INT primary key auto_increment , 
stock_name varchar ( 100 ) , 
price INT 
); 

INSERT INTO stocks (stock_name, price) VALUES
('Reliance Industries', 2700),
('Tata Consultancy Services', 3600),
('Infosys', 1550),
('HDFC Bank', 1650),
('ICICI Bank', 960),
('Larsen & Toubro', 3100),
('Bharti Airtel', 920),
('Asian Paints', 3150),
('Hindustan Unilever', 2700),
('Maruti Suzuki', 10300);


create table orders ( 
order_id INT primary key auto_increment ,
customer_id INT , 
stock_id INT , 
order_type varchar ( 25 ) , 
buy_price INT , 
buy_quantity INT ,  
sell_price INT , 
sell_quantity INT , 
profit iNT , 
loss INT ,
foreign key ( customer_id ) references customer ( customer_id )  ,
foreign key ( stock_id ) references stocks ( stock_id ) 
); 

INSERT INTO orders (customer_id, stock_id, order_type, buy_price, buy_quantity, sell_price, sell_quantity, profit, loss) VALUES
(1, 1, 'Buy', 2500, 10, 2700, 10, 2000, 0),
(2, 2, 'Buy', 3400, 5, 3300, 5, 0, 500),
(3, 3, 'Sell', 1500, 8, 1550, 8, 400, 0),
(4, 4, 'Buy', 1600, 7, 1650, 7, 350, 0),
(5, 5, 'Buy', 950, 20, 940, 20, 0, 200),
(6, 6, 'Buy', 3000, 4, 3200, 4, 800, 0),
(7, 7, 'Sell', 900, 15, 920, 15, 300, 0),
(8, 8, 'Buy', 3100, 6, 3050, 6, 0, 300),
(9, 9, 'Buy', 2600, 5, 2700, 5, 500, 0),
(10, 10, 'Sell', 10200, 2, 10300, 2, 200, 0);

create table transaction (
transaction_id INT primary key auto_increment , 
customer_id INT ,
transaction_type varchar ( 25 ) , 
amount INT ,
method varchar ( 25 ) ,
foreign key ( customer_id ) references customer ( customer_id ) 
) ; 

INSERT INTO transaction (customer_id, transaction_type, amount, method) VALUES
(1, 'Deposit', 50000, 'Net Banking'),
(2, 'Withdrawal', 20000, 'UPI'),
(3, 'Deposit', 75000, 'Credit Card'),
(4, 'Withdrawal', 15000, 'Debit Card'),
(5, 'Deposit', 100000, 'Bank Transfer'),
(6, 'Deposit', 30000, 'UPI'),
(7, 'Withdrawal', 25000, 'Net Banking'),
(8, 'Deposit', 45000, 'Cash'),
(9, 'Withdrawal', 10000, 'Credit Card'),
(10, 'Deposit', 60000, 'Bank Transfer');

select * from transaction where method  = 'UPI' ; 
select * from orders where order_type like '%BUY%' ; 
select * from transaction where transaction_id between 1 and 5 ; 
select * from customer order by first_name asc ; 
select * from stocks limit 3 ; 

select customer_id , sum(amount) as total_amount
from transaction 
where transaction_type = "Deposit" 
group by customer_id 
having total_amount > 30000 ; 

select stock_id , avg(price) as avg_price 
from stocks 
group by stock_id  ; 

select stock_id , min(price) as min_price 
from stocks 
group by stock_id ; 

select transaction_id , max(amount) as max_amount
from transaction 
where transaction_type = 'withdrawal'
group by transaction_id ; 

select c.first_name , c.last_name 
from customer as c ; 

-- inner join

select c.first_name , c.last_name , o.order_type
from customer c 
inner join orders o on c.customer_id  = o.customer_id ; 

select s.stock_name , o.profit , o.loss 
from stocks s 
inner join orders o on s.stock_id = o.stock_id ; 

-- left join

select c.first_name , c.last_name , t.transaction_type , t.amount , t.method 
from customer c
left join transaction t on c.customer_id = t.customer_id ; 

select c.first_name , c.last_name , s.stock_name ,  o.buy_price , o.buy_quantity , o.sell_price , o.sell_quantity 
from customer c 
left join orders o on c.customer_id = o.customer_id 
left join stocks s on o.stock_id = s.stock_id ; 

-- right join

select c.first_name , c.last_name , s.stock_name , o.order_type
from customer c 
right join orders o on c.customer_id = o.customer_id 
right join stocks s on o.stock_id = s.stock_id ; 

select c.first_name , c.last_name , c.city , c.phone , t.method 
from customer c 
right join transaction t on c.customer_id = t.customer_id ; 

-- cross join 

select s.stock_name , o.profit 
from stocks s 
cross join orders o ; 

-- store procedure 

DELIMITER //

create procedure get_customer_detail  ( IN in_customer_id INT ) 
BEGIN
      select first_name ,  last_name , city , phone 
      from customer 
      where customer_id = in_customer_id ; 
 END //  

DELIMITER ; 

call get_customer_detail ( 5 ) ; 

DELIMITER  //  

-- 

DELIMITER // 

create procedure insert_customer (
in First_name varchar ( 25 ) ,
in Last_name varchar ( 25 ) ,
in City varchar ( 25 ) , 
in Id_proof varchar ( 25 ) 
)

BEGIN 
       insert into customer ( first_name , last_name , city , id_proof ) 
       values ( First_name , Last_name , City , Id_proof ) ; 
END // 

DELIMITER ;      

CALL insert_customer ( 'shubham' , 'joshi' , 'Dhoraji' , 'PAN CARD' ) ;   

-- 
 
 DELIMITER // 
  
  create procedure get_transaction_details ( In in_transaction_id INT ) 
  BEGIN
        select transaction_type , amount , method 
        from transaction 
        where transaction_id = in_transaction_id ; 
  END // 
  
  DELIMITER ; 
  
  call get_transaction_details ( 2 ) ; 
  
  DELIMITER // 
  
  -- view
  
  create view view_for_order_detail as 
  select o.order_id , s.stock_id , c.customer_id  , o.order_type , o.buy_price , o.buy_quantity , o.sell_price , o.sell_quantity , o.profit , o.loss
  from orders o
  inner join customer c on o.customer_id = c.customer_id 
  inner join stocks s on o.stock_id = s.stock_id ; 
  
  select * from view_for_order_detail where order_type = "BUY" ;  

---

  create view view_for_customer_transaction_detail as 
  select c.first_name , c.last_name , t.transaction_type , t.amount , t.method 
  from transaction t 
  inner join customer c on t.customer_id = c.customer_id ; 
  
  select * from view_for_customer_transaction_detail where method = "UPI" ; 

--

create view view_for_customer_profit_and_loss_detail as 
select c.first_name , c.last_name , c.phone , o.profit , o.loss 
from customer c 
inner join orders o on c.customer_id = o.customer_id ; 
 	
select * from view_for_customer_profit_and_loss_detail where loss  > 100  ; 

-- 

create view view_for_stock_detail as 
select s.stock_name , s.price , o.stock_id 
from stocks s 
inner join orders o on s.stock_id = o.stock_id ;     

select * from view_for_stock_detail where price > 1500 ; 
      
-- trigger 

--                        before_insert 

DELIMITER //

create trigger before_insert_stock_price 
before insert on stocks 
for each row 
BEGIN 
       if new.price < 0 then
       signal  sqlstate "45000" 
       set message_text = "stock price can not be negative" ; 
 end if ;
 end ;
 //
 
 DELIMITER ; 
 
 insert into stocks ( stock_name , price )
 values ( 'CDSL', -1 ) ; 
 
 DELIMITER // 
 
 --                           before update 
 
 DELIMITER // 
 
 create trigger before_update_transaction_type 
 before update on transaction 
 for each row 
 BEGIN 
       if old.transaction_type = "WITHDRAWAL" and new.transaction_type = "DEPOSIT" then
       signal sqlstate "45000" 
       set message_text = " can not change transaction type without permission  " ;
       end if ;
       end ;
       //
       DELIMITER ; 
       
 UPDATE transaction
 set transaction_type = "DEPOSIT" 
 where transaction_id = "2" ; 
 
 
 --                                        before  delete 
 
DELIMITER //

create trigger before_delete_id_proof
before delete on customer 
for each row
BEGIN 
       if old.id_proof = "PAN CARD" then
       signal sqlstate '45000'
       set message_text = " PAN CARD IS MANDATORY      " ;
       end if ;
       end ; 
       //
       
       --                            after insert 
       
       DELIMITER //

create trigger after_insert_stock_price 
after  insert on stocks 
for each row 
BEGIN 
       if new.price > 10000 then
       signal  sqlstate "45000" 
       set message_text = "don't over trade " ; 
 end if ;
 end ;
 //
 
 DELIMITER ; 
 
  insert into stocks ( stock_name , price )
 values ( 'MRF', 80000) ; 
 
 DELIMITER // 
 
 --                             after delete 
 
 DELIMITER // 
 
 create trigger after_delete_stock_name
 after delete on stocks 
 for each row 
 BEGIN
       if old.stock_name = "HDFC" then
       signal sqlstate '45000'
       set message_text = 'good decision banking sector is very risky' ; 
       end if;
       end 
       //
 DELIMITER ;       
 
 --                                    window function 
 
 -- rank 
 
 select 
 customer_id , 
 stock_id , 
 profit ,
 rank () over ( order by profit desc ) as profit_rank  from orders ; 
 
 
 -- depth rank 
 
 select 
 customer_id , 
 stock_id , 
 profit ,
 dense_rank  () over ( order by profit desc ) as profit_rank from orders ; 
 
 
 
 
 --                             INSIGHTS 
 
 -- 1) Project is based on stock market .
 -- 2) There are 4 tables in project as below , 
--      ( 1 ) customer table 
--      ( 2 ) order table 
--      ( 3 ) stock table 
--      ( 4 ) Transaction table 
--  3) Topics covered in the project 
--      joins , store procedure , view , window function etc.
--  4) Order table is connected with stock and customer table .
--  5) transaction and customer table are connected with each other .
--  6 ) columns of particular table are as below ;
--      ( 1 ) customer table = customer_id , first_name , last_name , city , id_proof , phone 
--            primary key = customer_id 
--      ( 2 ) order table = order_id , customer_id , stock_id , order_type , buy_price , buy_quantity , sell_price , sell_quantity
--                          profit , loss 
--             primary key = order_id
--             foreign key = customer_id , stock_id 
--       (3)  stock table = stock_id , stock_name , price
--            primary key = stock_id 
--        (4) Transaction table = transaction_id , customer_id , transaction_type , amount , method 
--            primary key = transaction_id 
--            foreign key = customer_id 
--  7) between , limit , order by , group by also used in the project . 
--  8) Aggregation functions like sum , avg , min ,max are  covered in the project .   

 
	
    
       
       
       

       
	
 


 
              
       
       
       
       
       
       
  
 

	    
 
       
       
       
	
       
       













