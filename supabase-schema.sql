-- Базова схема для спільної бази даних Б66.
-- Увага: політики нижче відкривають доступ усім відвідувачам сайту.
-- Для реального використання з конфіденційними даними спершу налаштуйте Supabase Auth та RLS.
create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  size text,
  category text not null default 'Інше',
  photo_url text,
  created_at timestamptz not null default now()
);
create table if not exists public.inventory_entries (
  id uuid primary key default gen_random_uuid(),
  entry_date date not null,
  entry_type text not null check (entry_type in ('morning','transfer')),
  file_name text,
  payload jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);
create table if not exists public.sales_rows (
  id uuid primary key default gen_random_uuid(),
  sale_date date not null,
  asm text not null default 'B66',
  route text,
  tt text,
  amount numeric not null default 0,
  packs numeric not null default 0,
  raw jsonb not null default '{}'::jsonb,
  source_file text,
  created_at timestamptz not null default now()
);
create index if not exists sales_rows_date_route_idx on public.sales_rows(sale_date,route);
create index if not exists inventory_entries_date_idx on public.inventory_entries(entry_date);
