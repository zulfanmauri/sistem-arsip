-- Jalankan di Supabase: SQL Editor -> New query -> paste -> Run
-- 1) Buat 5 bucket publik sesuai soal
insert into storage.buckets (id, name, public) values
  ('bucket-akademik','bucket-akademik',true),
  ('bucket-dosen','bucket-dosen',true),
  ('bucket-materi','bucket-materi',true),
  ('bucket-administrasi','bucket-administrasi',true),
  ('bucket-arsip','bucket-arsip',true)
on conflict (id) do nothing;

-- 2) Izinkan akses publik (anon) agar aplikasi bisa buat/hapus bucket dan kelola file.
--    Longgar karena ini simulasi ujian; JANGAN dipakai untuk aplikasi produksi.
drop policy if exists "anon kelola bucket" on storage.buckets;
create policy "anon kelola bucket" on storage.buckets for all to anon using (true) with check (true);
drop policy if exists "anon kelola file" on storage.objects;
create policy "anon kelola file" on storage.objects for all to anon using (true) with check (true);
