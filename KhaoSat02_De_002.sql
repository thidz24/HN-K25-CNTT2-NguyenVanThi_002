create database de_002;
use de_002;

-- bảng Movies --
create table movies(
	movie_id varchar(5) primary key not null,
    title varchar(150) not null unique,
    genre varchar(50) not null,
    duration int not null,
    ticket_price decimal(10,2) not null,
    status varchar(20) not null
);

-- bảng Customers --
create table customers(
	customer_id varchar(5) primary key not null,
    full_name varchar(100) not null,
    email varchar(100) not null unique,
    phone varchar(15) not null,
    customer_type varchar(50) not null
);

-- bảng bookings --
create table bookings(
	booking_id int primary key not null auto_increment,
    movie_id varchar(5) not null,
    foreign key (movie_id) references movies(movie_id),
    customer_id varchar(5) not null,
    foreign key (customer_id) references customers(customer_id),
    booking_date date not null,
    seat_number varchar(10)
);

-- bảng Payments --
create table payments(
	payment_id int not null primary key auto_increment,
    booking_id int not null,
    foreign key (booking_id) references bookings(booking_id),
    amount decimal(10,2) not null,
    payment_method varchar(50) not null
);

-- thêm ràng buộc cho cột duration --
alter table movies
add constraint duration check(duration > 0);

-- thiết lập giá trị mặc định cho cột status
alter table movies
modify status varchar(20) not null default 'Coming Soon';

-- thêm cột release_year vào bảng Movies --
alter table movies
add release_year int;

-- chèn dữ liệu vào bảng movies --
insert into movies (movie_id, tilte, genre, duration, ticket_price, status, release_year)
values
('V01', 'Lật Mặt 7', 'Gia đình', 138, 100000.00, 'Showing', 2024),
('V02', 'Dune 2', 'Hành động', 166, 120000.00, 'Ended', 2024),
('V03', 'Conan 27', 'Hoạt hình', 110, 90000.00, 'Showing', 2024),
('V04', 'Mai', 'Tâm lý', 131, 100000.00, 'Ended', 2024),
('V05', 'Joker 2', 'Tâm lý', 138, 150000.00, 'Showing', 2024);

-- chèn dữ liệu vào bảng customers --
insert into customers(customer_id, full_name, email, phone, customer_type)
values
('C01', 'Phạm Minh Tuấn', 'tuan.pm@gmail.com', '0912223344', 'VIP'),
('C02', 'Nguyễn Thu Thủy', 'thuy.nt@gmail.com', '0987778899', 'Standard'),
('C03', 'Trần Trung Kiên', 'kien.tt@gmail.com', '0944556677', 'Student'),
('C04', 'Hoàng Bảo Yến', 'yen.hb@gmail.com', '0966112233', 'Standard'),
('C05', 'Ngô Quang Huy', 'huy.nq@gmail.com', '0977889900', 'VIP');

-- chèn dữ liệu vào bảng Bookings --
insert into bookings(booking_id, movie_id, customer_id, booking_date, seat_number)
values
(1, 'V01', 'C01', '2025-11-10', 'A12'),
(2, 'V03', 'C03', '2025-11-12', 'B05'),
(3, 'V05', 'C05', '2025-11-15', 'F01'),
(4, 'V01', 'C02', '2025-12-01', 'A13'),
(5, 'V03', 'C01', '2025-12-05', 'C10'),
(6, 'V05', 'C04', '2025-12-10', 'G08');

-- chèn dữ liệu vào bảng Payments --
insert into payments(payment_id, booking_id, amount, payment_method)
values
(1, 1, 100000.00, 'Ví điện tử'),
(2, 2, 90000.00, 'Tiền mặt'),
(3, 3, 150000.00, 'Thẻ');

-- cập nhật customer_type của khách hàng 'C02' thàng 'VIP' --
update customers
set customer_type = 'VIP'
where customer_id = 'C02'; 

-- Giảm giá vé đi 5% cho các phim thuộc thể loại 'Tâm lý'
update movies
set ticket_price = ticket_price * 0.05
where genre = 'Tâm lý';

-- Xóa các thanh toán có số tiền nhỏ hơn 100,000
delete from payments
where amount < 100000;

-- cập nhật status của các phim sản xuất năm 2024 thành 'Ended'
update movies
set status = 'Ended'
where release_year = 2024;

-- Cập nhật seat_number thành 'S00' cho khách 'C01' mượn trong tháng 11/2025 mà chưa có số ghế --
update bookings
set seat_number = 'S00'
where booking_id = 'C01' and booking_date(month) = 11 and booking_date(year) = 2025;

-- liệt kê phim có giá vé từ 80000 đến 120000 --
select *
from movies
where tiket_price between 80000 and 120000;

-- lấy full_name, email của khách hàng họ 'Nguyễn' --
select full_name, email
from customers
where full_name like 'Nguyễn%';

-- hiển thị title, genre, sắp xếp theo duration giảm dần --
select title, genre
from movies
order by duration DESC;

-- lấy đơn đặt vé từ ngày '2025-11-01' đến '2025-12-15' --
select *
from bookings
where booking_date between '2025-11-01' and '2025-12-15';

-- lấy ra 3 bộ phim mới nhất --
select *
from movies
order by release_year DESC
limit 3;

-- Hiển thị đơn đặt vé diễn ra trong tháng 11/2025 --
select *
from bookings
where booking_date(month) = 11 and booking_date(year) = 2025;

-- Tìm phim có tên bắt đầu bằng 'L' hoặc kết thúc bằng 'i' --
select title
from movies
where title like 'L%' or title like '%i';

-- Sắp xếp danh sách khách hàng theo tên (A-Z)
select full_name
from customers
order by full_name ASC;

-- hiển thị thông tin đặt vé của khách hàng loại 'VIP' --
select b.booking_date, m.title, m.ticket_price, c.full_name, c.customer_type
from bookings b
join movies m on m.movie_id = b.movie_id
join customers c on c.customer_id = b.customer_id
where c.customer_type = 'VIP';

-- Thống kê mỗi thể loại có bao nhiêu bộ phim --
select m.genre, count(distinct b.movie_id) as total_movie
from movies m
join bookings b on b.movie_id = m.movie_id
group by m.genre;

-- Tìm các bộ phim chưa từng được đặt vé --
select m.title
from movies m
right join bookings b on b.movie_id = m.movie_id
right join customers c on c.customer_id = b.customer_id;

-- Tính tổng số tiền mỗi khách đã thanh toán --
select c.full_name, sum(p.amount)
from customers c
join bookings b on b.customer_id = c.customer_id
join payments p on p.booking_id = b.booking_id
group by c.full_name;

-- Hiển thị tên khách hàng đặt trên 2 bộ phim khác nhau --
select c.full_name, count(distinct b.movie_id) as total_movie
from customers c
join bookings b on b.customer_id = c.customer_id
join movies m on m.movie_id = b.booking_id
group by c.full_name
having total_movie > 2;

-- Tìm khách đã đặt phim có giá vé cao nhất --
select c.full_name, m.price_ticket, p.amount
from customers c
join bookings b on b.customer_id = c.customer_id
join movies m on m.movie_id = b.movie_id
join payments p on p.booking_id = b.booking_id
where p.amount > (select max(p.amount) from payments p2 where p.payment_id = p2.payment_id);

-- Liệt kê phim 'Hành động' đã được đặt vé ít nhất 1 lần --
select m.title, m.genre
from movies m
join bookings on b.movie_id = m.movie_id
where m.genre = 'Hành động';

