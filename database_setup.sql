## Creating a Database...
create database flipkart_db;

## Creating a Table..
create table product (
product_id serial primary key,
name varchar(100) not null,
sku_code varchar(8) unique not null,
price numeric(10,2) check (price>=0),
stock_quantity int default 0 check (stock_quantity >= 0),
is_available boolean default TRUE,
category text not null,
added_on date default current_date,
last_update timestamp default now()
);

## Inserting the values in the table..
insert into product (name,sku_code,price,stock_quantity,is_available,category)
values
('Wireless Mouse','WM12345',699.99,50,TRUE,'elctronics'),
('Blootooth Speakers','BS23456',1499.00,30,TRUE,'elctronics'),
('Laptop Stand','LS334567',799.50,20,TRUE,'Accessories'),
('USB-C Hub','UC45678',1299.99,15,TRUE,'Accessories'),
('Notebook','NB56789',99.99,100,TRUE,'Stationery'),
('Pen Set','PS67890',199.00,200,TRUE,'stationery'),
('Coffee Mug','CM78901',299.00,75,TRUE,'Home & Kitchen'),
('LED Desk Lamp','DL89013',899.00,40,TRUE,'Home & kitchen'),
('Yoga Mat','YM90123',499.00,25,TRUE,'Fitness'),
('Water Bottle','WB01234',349.00,60,TRUE,'Fitness');

## Viewing the table..
select * from product;
