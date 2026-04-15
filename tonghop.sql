CREATE DATABASE library; 
use library ;
create table books(
bookId char(5) primary key, 
bookName varchar(200) not null ,
quantity int check(quantity >=0), 
rentPrice decimal(10,2) default 5000 
 
); 

alter table books 
add entryDate date ; 

create table borrow_books(
borrowId int auto_increment primary key , 
bookId char(5) not null,
rentDay date default (current_date) , 
foreign key (bookId) references book(bookId)  

) ; 
  

