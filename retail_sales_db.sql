CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100),
    gender VARCHAR(10),
    age INT,
    city VARCHAR(50),
    signup_date DATE
);



INSERT INTO customers
(customer_name, gender, age, city, signup_date)
VALUES
('Rahul Patel','Male',28,'Mumbai','2024-01-15'),
('Priya Sharma','Female',25,'Delhi','2024-02-10'),
('Amit Singh','Male',35,'Pune','2024-03-12'),
('Sneha Verma','Female',30,'Mumbai','2024-01-20'),
('Rohan Mehta','Male',27,'Ahmedabad','2024-04-05'),
('Neha Gupta','Female',29,'Delhi','2024-02-18'),
('Karan Shah','Male',33,'Surat','2024-03-15'),
('Anjali Jain','Female',24,'Jaipur','2024-01-25'),
('Vikas Yadav','Male',38,'Lucknow','2024-05-01'),
('Pooja Nair','Female',31,'Bangalore','2024-03-28'),
('Arjun Rao','Male',26,'Hyderabad','2024-04-10'),
('Meera Joshi','Female',32,'Mumbai','2024-02-01'),
('Sanjay Kumar','Male',40,'Delhi','2024-05-15'),
('Ritika Kapoor','Female',28,'Chandigarh','2024-01-30'),
('Deepak Mishra','Male',34,'Patna','2024-03-20'),
('Kavya Iyer','Female',27,'Chennai','2024-04-22'),
('Manish Agarwal','Male',36,'Kolkata','2024-05-05'),
('Nisha Arora','Female',23,'Delhi','2024-02-14'),
('Yash Desai','Male',29,'Ahmedabad','2024-03-01'),
('Simran Kaur','Female',30,'Amritsar','2024-04-18');

select * from customers;

--create table 2

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(50)
);

INSERT INTO categories (category_name)
VALUES
('Electronics'),
('Clothing'),
('Home & Kitchen'),
('Sports'),
('Books');

select * from categories;

--create table 3

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    category_id INT REFERENCES categories(category_id),
    unit_price NUMERIC(10,2)
);

INSERT INTO products
(product_name, category_id, unit_price)
VALUES
('Laptop',1,55000),
('Smartphone',1,25000),
('Headphones',1,3000),
('Smart Watch',1,6000),

('T-Shirt',2,800),
('Jeans',2,1800),
('Jacket',2,2500),
('Sneakers',2,3200),

('Mixer Grinder',3,4500),
('Microwave',3,12000),
('Dining Set',3,15000),
('Vacuum Cleaner',3,7000),

('Cricket Bat',4,2200),
('Football',4,900),
('Yoga Mat',4,1200),
('Dumbbells',4,3500),

('SQL Basics',5,500),
('Data Analytics',5,700),
('Python Programming',5,800),
('Power BI Guide',5,650);

select * from products;

--create 4th table

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date DATE
);

INSERT INTO orders (customer_id, order_date)
VALUES
(1,'2025-01-05'),
(2,'2025-01-06'),
(3,'2025-01-07'),
(4,'2025-01-08'),
(5,'2025-01-10'),
(6,'2025-01-12'),
(7,'2025-01-15'),
(8,'2025-01-18'),
(9,'2025-01-20'),
(10,'2025-01-22'),
(11,'2025-02-01'),
(12,'2025-02-03'),
(13,'2025-02-05'),
(14,'2025-02-07'),
(15,'2025-02-10'),
(16,'2025-02-12'),
(17,'2025-02-15'),
(18,'2025-02-18'),
(19,'2025-02-20'),
(20,'2025-02-22'),
(1,'2025-03-01'),
(2,'2025-03-02'),
(3,'2025-03-04'),
(4,'2025-03-06'),
(5,'2025-03-08'),
(6,'2025-03-10'),
(7,'2025-03-12'),
(8,'2025-03-14'),
(9,'2025-03-16'),
(10,'2025-03-18'),
(11,'2025-04-01'),
(12,'2025-04-03'),
(13,'2025-04-05'),
(14,'2025-04-07'),
(15,'2025-04-09'),
(16,'2025-04-11'),
(17,'2025-04-13'),
(18,'2025-04-15'),
(19,'2025-04-17'),
(20,'2025-04-20'),
(1,'2025-05-01'),
(3,'2025-05-03'),
(5,'2025-05-05'),
(7,'2025-05-07'),
(9,'2025-05-09'),
(11,'2025-05-11'),
(13,'2025-05-13'),
(15,'2025-05-15'),
(17,'2025-05-17'),
(19,'2025-05-19');

select * from orders;

--create 5th table

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT,
    total_amount NUMERIC(10,2)
);

 select * from order_items;

 INSERT INTO order_items
(order_id, product_id, quantity, total_amount)
VALUES
(1,1,1,55000),
(1,3,2,6000),

(2,2,1,25000),
(2,17,1,500),

(3,5,2,1600),
(3,6,1,1800),

(4,4,1,6000),
(4,18,2,1400),

(5,9,1,4500),
(5,15,1,1200),

(6,10,1,12000),
(6,19,1,800),

(7,13,1,2200),
(7,14,2,1800),

(8,7,1,2500),
(8,20,1,650),

(9,11,1,15000),
(9,3,1,3000),

(10,2,1,25000),
(10,16,1,3500),

(11,8,1,3200),
(11,17,2,1000),

(12,1,1,55000),
(12,4,1,6000),

(13,12,1,7000),
(13,18,1,700),

(14,5,3,2400),
(14,14,1,900),

(15,2,1,25000),
(15,3,1,3000),

(16,6,2,3600),
(16,15,2,2400),

(17,10,1,12000),
(17,20,2,1300),

(18,7,1,2500),
(18,13,1,2200),

(19,1,1,55000),
(19,19,1,800),

(20,8,2,6400),
(20,17,1,500),

(21,2,1,25000),
(21,5,2,1600),

(22,4,1,6000),
(22,18,1,700),

(23,9,1,4500),
(23,16,1,3500),

(24,11,1,15000),
(24,3,2,6000),

(25,6,1,1800),
(25,20,1,650);

select * from order_items;

--q1. total customers

select count(customer_name) from customers 
as total_customers;

--q2 total orders placed
select count(order_id) from orders as total_orders;

--q3. total revenue

SELECT SUM(total_amount) AS total_revenue
FROM order_items;

--q4 avg total revenue

select avg(total_amount) from order_items;

--q5 total sold product

select sum(quantity) as total_sold_product
from order_items;


--q6. top customers by orders and amount
select * from customers;
select * from products;
select * from orders;
select * from order_items;
select * from categories;

select c.customer_name,o.customer_id, oi.total_amount
from customers c
join orders o
on c.customer_id = o.customer_id
join order_items oi
on o.order_id = oi.order_id
order by total_amount desc
limit 3;

--q7 top5 product by revenue

select p.product_name, sum(oi.total_amount) as revenue
from products p
join order_items oi
on p.product_id = oi.product_id
group by p.product_name
order by revenue desc
limit 5;

--Q8 top selling catogary

select c.category_name,
sum(oi.total_amount) as revenue
from categories c
join products p
on c.category_id = p.category_id
join order_items oi
on p.product_id = oi.product_id
group by c.category_name
order by revenue desc;

--Q9 revenue by city

select c.city, sum(oi.total_amount) as revenue
from customers c
join orders o
on 
c.customer_id = o.customer_id
join order_items oi
on o.order_id = oi.order_id
group by c.city
order by revenue desc;

--Q10 average spwnding by customers

select c.customer_name, 
Round(avg(oi.total_amount)) as avg_spending
from customers c
join orders o
on 
c.customer_id = o.customer_id
join order_items oi
on o.order_id = oi.order_id
group by c.customer_name
order by avg_spending desc;

--Q11 revneue by month
select date_trunc('Month',o.order_date) as months,
sum(oi.total_amount) as revenue
from orders o
join order_items oi
on o.order_id = oi.order_id
group by date_trunc('Month',o.order_date)
order by months desc;

--Q12 top customer each city

select  c.customer_name, c.city, row_number() over(partition by c.city) as row_rank, sum(oi.total_amount) as revenue
from customers c
join orders o
on 
c.customer_id = o.customer_id
join order_items oi
on o.order_id = oi.order_id
group by c.customer_name,c.city
order by c.city asc;

--Q13 rank customer by spending

with customer_revenue as
(select c.customer_name,  
sum(oi.total_amount) as revenue
from customers c
join orders o
on 
c.customer_id = o.customer_id
join order_items oi
on o.order_id = oi.order_id
group by c.customer_name)

select customer_name, revenue,
Rank()over(order by revenue asc) as customer_rank
from customer_revenue;

--Q14 best selling product in each category

WITH product_sales AS (
    SELECT
        c.category_name,
        p.product_name,
        SUM(oi.quantity) AS units_sold
    FROM categories c
    JOIN products p
        ON c.category_id = p.category_id
    JOIN order_items oi
        ON p.product_id = oi.product_id
    GROUP BY c.category_name, p.product_name
)

SELECT
    category_name,
    product_name,
    units_sold
FROM (
    SELECT
        category_name,
        product_name,
        units_sold,
        ROW_NUMBER() OVER (
            PARTITION BY category_name
            ORDER BY units_sold DESC
        ) AS rn
    FROM product_sales
) ranked
WHERE rn = 1;

--Q15 repeat customers

SELECT
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_name
HAVING COUNT(o.order_id) > 1
ORDER BY total_orders DESC;