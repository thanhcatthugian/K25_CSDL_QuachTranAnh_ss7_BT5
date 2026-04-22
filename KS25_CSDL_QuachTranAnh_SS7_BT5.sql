/*
Khi sử dụng scarlar subquery sẽ trả về tất cả các dòng nguyên từ ban đầu

*/
drop database if exists ss7bai5;
create database ss7bai5;
use ss7bai5;
create table courses(
id int primary key auto_increment,
title varchar(50) not null,
price decimal(10,2) not null
);
INSERT INTO courses (title, price) VALUES
('HTML & CSS Fundamental', 299.00),
('JavaScript Basics', 499.00),
('React.js Advanced', 899.00),
('C++ Data Structures', 550.00),
('MySQL Database Design', 450.00),
('Full Stack Web Dev', 1200.00),
('Node.js Backend', 650.00),
('Python for Beginners', 350.00),
('UI/UX Design', 400.00),
('System Architecture', 950.00);
select title,price,(price-(select avg(price) from courses)) as priceDifferent
from courses;

