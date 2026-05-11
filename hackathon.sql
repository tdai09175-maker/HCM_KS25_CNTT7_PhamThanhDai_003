create database hackathon;

use hackathon;

-- 1
--  tao bang Department
create table Department(
department_id varchar(10) primary key,
department_name varchar(100) not null,
location varchar(255) not null
);

--  tao bang Employee
create table Employee(
employee_id varchar(10) primary key,
full_name varchar(100) not null,
email varchar(100) not null unique,
phone_number varchar(15) not null unique,
hire_date date not null,
department_id varchar(10) not null,

foreign key (department_id) references Department(department_id)
);

-- tao bang Project
create table Project(
project_id int auto_increment primary key,
project_name varchar(150) not null,
budget decimal(15,2) not null,
status varchar(50)
);

-- tao bang Assignment
create table Assignment(
assignment_id int auto_increment primary key,
employee_id varchar(10) not null,
project_id int not null,
role varchar(50) not null,
bonus_amount decimal(10,2),

foreign key (employee_id) references Employee(employee_id),
foreign key (project_id) references Project(project_id)
);

-- 2
-- Them vao bang Department
insert into Department(department_id,department_name,location) values
('D001','Information Technology','Floor 4,Building A'),
('D002','Human Resources','Floor 2,Building B'),
('D003','Finance & Accounting','Floor 3,Building A'),
('D004','Marketing & Sales','Floor 5,Building C'),
('D005','Research & Development','Floor 6,Building D');

-- Them vao bang Empolyee
insert into Employee(employee_id,full_name,email,phone_number,hire_date,department_id) values
('E001','Nguyen Thi Minh Anh','anh.nm@company.com','0912345678','2022-01-15','D001'),
('E002','Tran Thi Thanh','thanh.tt@company.com','0923456789','2021-05-20','D002'),
('E003','Phuong Hoang Nam','nam.ph@company.com','0934567890','2023-03-10','D001'),
('E004','Le Thu Thao','thao.lt@company.com','0945678901','2020-11-25','D003'),
('E005','Vu Duc Cuong','cuong.vd@company.com','0956789012','2024-02-01','D005');

-- Them vao bang Project
insert into Project (project_id,project_name,budget,status) values
(1,'ERP System Upgrade',500000.00,'Active'),
(2,'Mobile App Launch',250000.00,'Pending'),
(3,'Annual Fianl Audit',100000.00,'Completed'),
(4,'Market Expansion Asia',800000.00,'Active'),
(5,'Ai Research Pilot',150000.00,'Pending');

-- Them vao bang Assignment
insert into Assignment(assignment_id,employee_id,project_id,role,bonus_amount) values
(1,'E001',1,'Manager',2000.00),
(2,'E003',1,'Developer',1700.00),
(3,'E002',4,'Developer',1500.00),
(4,'E004',3,'Tester',1300.00),
(5,'E001',5,'Tester',1000.00);

--  3 cap nhap location cho id ='D003'
update Department
set location = 'Landmark Tower, HCM city'
where department_id ='D003';

-- 4 cap nhap budget and budget
update Project
set budget = budget*1.2, status='Active'
where project_id=1;

-- 5 delete 
delete from Assignment
where bonus_amount<1200;

-- select co ban
-- 6
select project_id,project_name from Project
where budget > 3000.000 and status ='Active';

-- 7
select full_name,email,phone_number from Employee
where full_name like '%Anh%';

-- 8
select employee_id,full_name,hire_date from Employee
order by hire_date desc;

-- 9
select * from Employee
order by hire_date asc
limit 3;

-- 10
select employee_id, full_name from Employee
limit 2 offset 2;

-- select nang cao

-- 11
select e.employee_id,e.full_name,d.department_name from Employee e
join Department d
on e.department_id= d.department_id
where e.department_id in (select department_id from Department);

-- 14
select sum(a.project_id) projectCount, e.full_name, a.employee_id from Assignment a
join Employee e
on e.employee_id = a.employee_id
where a.employee_id in ( select employee_id from Employee)
group by e.full_name,e.employee_id
having projectCount >=2;






