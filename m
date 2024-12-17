From: "shyuen" <shyuen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running flatpak applications on NixOS crashes with segmentation fault
Date: Tue, 17 Dec 2024 20:01:15 +0000
Message-ID: <365726.c2549492207@nixpkgs.nixlore.dev>
In-Reply-To: <365726@nixpkgs.nixlore.dev>
References: <365726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365726#issuecomment-2549492207
X-GitHub-Login: shyuen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not very familiar with `gdb`, but what I did is try to build a local version of flatpak with:
```
nix-build -E 'with import <nixpkgs> {}; enableDebugging flatpak'
```
Then, I followed it up with a `start` and `info shared`
```
[nix-shell:~]$ gdb result/bin/flatpak run io.freetubeapp.FreeTube
Excess command line arguments ignored. (io.freetubeapp.FreeTube)
GNU gdb (GDB) 15.2
Copyright (C) 2024 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<https://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from result/bin/flatpak...
(No debugging symbols found in result/bin/flatpak)
/home/shyuen/run: No such file or directory.
(gdb) start
Temporary breakpoint 1 at 0x4010b0
Starting program: /nix/store/xn4xnbm0gzb9hn20xb6wcv37xj28ysa8-flatpak-1.14.10/bin/flatpak 
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/lib/libthread_db.so.1".

Temporary breakpoint 1, 0x00000000004010b0 in main ()
(gdb) info shared
From                To                  Syms Read   Shared Object Library
0x00007ffff7fc7000  0x00007ffff7fef175  Yes (*)     /nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/lib/ld-linux-x86-64.so.2
0x00007ffff7fba040  0x00007ffff7fba105  Yes (*)     /nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/lib/libpthread.so.0
0x00007ffff7de8840  0x00007ffff7f4f29d  Yes (*)     /nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/lib/libc.so.6
(*): Shared library is missing debugging information.
```
I'm not really sure how to interpret that information.

---

1.  The following is the output when I run `journalctl -xe | grep flatpak`. Problem seems to have relation to `flatpak-wrapped`.
```
journalctl -xe | grep flatpak
Dec 17 12:16:36 nixos drkonqi-coredump-processor[3558]: "/nix/store/0mc70zs0wvqlp98fjd2hllnfwgvfldfa-flatpak-1.14.10/bin/.flatpak-wrapped" 31676 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.359567aaa23f4ff8a89592d506fd794e.31676.1733448344000000.zst"
Dec 17 12:16:36 nixos drkonqi-coredump-launcher[20877]: Unable to find file for pid 31676 expected at "kcrash-metadata/.flatpak-wrapped.359567aaa23f4ff8a89592d506fd794e.31676.ini"
Dec 17 12:16:36 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 41983 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.3b554d8cf4e649a8890cb4e0031e5419.41983.1733554192000000.zst"
Dec 17 12:16:36 nixos drkonqi-coredump-launcher[20897]: Unable to find file for pid 41983 expected at "kcrash-metadata/.flatpak-wrapped.3b554d8cf4e649a8890cb4e0031e5419.41983.ini"
Dec 17 12:16:37 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 38856 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.39a5e57ce0fd4d5999e28eddb3d09a74.38856.1733966664000000.zst"
Dec 17 12:16:37 nixos drkonqi-coredump-launcher[20954]: Unable to find file for pid 38856 expected at "kcrash-metadata/.flatpak-wrapped.39a5e57ce0fd4d5999e28eddb3d09a74.38856.ini"
Dec 17 12:16:37 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 28489 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.5d12a1dbcc4441de93378917176b0d2d.28489.1734139818000000.zst"
Dec 17 12:16:37 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 37208 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.5d12a1dbcc4441de93378917176b0d2d.37208.1734139979000000.zst"
Dec 17 12:16:37 nixos drkonqi-coredump-launcher[20978]: Unable to find file for pid 28489 expected at "kcrash-metadata/.flatpak-wrapped.5d12a1dbcc4441de93378917176b0d2d.28489.ini"
Dec 17 12:16:37 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 38161 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.5d12a1dbcc4441de93378917176b0d2d.38161.1734140085000000.zst"
Dec 17 12:16:37 nixos drkonqi-coredump-launcher[20982]: Unable to find file for pid 37208 expected at "kcrash-metadata/.flatpak-wrapped.5d12a1dbcc4441de93378917176b0d2d.37208.ini"
Dec 17 12:16:37 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 40009 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.5d12a1dbcc4441de93378917176b0d2d.40009.1734140291000000.zst"
Dec 17 12:16:37 nixos drkonqi-coredump-launcher[20986]: Unable to find file for pid 38161 expected at "kcrash-metadata/.flatpak-wrapped.5d12a1dbcc4441de93378917176b0d2d.38161.ini"
Dec 17 12:16:37 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 40489 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.5d12a1dbcc4441de93378917176b0d2d.40489.1734140331000000.zst"
Dec 17 12:16:37 nixos drkonqi-coredump-launcher[20989]: Unable to find file for pid 40009 expected at "kcrash-metadata/.flatpak-wrapped.5d12a1dbcc4441de93378917176b0d2d.40009.ini"
Dec 17 12:16:37 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 40813 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.5d12a1dbcc4441de93378917176b0d2d.40813.1734140367000000.zst"
Dec 17 12:16:37 nixos drkonqi-coredump-launcher[20992]: Unable to find file for pid 40489 expected at "kcrash-metadata/.flatpak-wrapped.5d12a1dbcc4441de93378917176b0d2d.40489.ini"
Dec 17 12:16:38 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 42144 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.5d12a1dbcc4441de93378917176b0d2d.42144.1734140534000000.zst"
Dec 17 12:16:38 nixos drkonqi-coredump-launcher[20995]: Unable to find file for pid 40813 expected at "kcrash-metadata/.flatpak-wrapped.5d12a1dbcc4441de93378917176b0d2d.40813.ini"
Dec 17 12:16:38 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 42200 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.5d12a1dbcc4441de93378917176b0d2d.42200.1734140538000000.zst"
Dec 17 12:16:38 nixos drkonqi-coredump-launcher[20998]: Unable to find file for pid 42144 expected at "kcrash-metadata/.flatpak-wrapped.5d12a1dbcc4441de93378917176b0d2d.42144.ini"
Dec 17 12:16:38 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 42253 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.5d12a1dbcc4441de93378917176b0d2d.42253.1734140541000000.zst"
Dec 17 12:16:38 nixos drkonqi-coredump-launcher[21000]: Unable to find file for pid 42200 expected at "kcrash-metadata/.flatpak-wrapped.5d12a1dbcc4441de93378917176b0d2d.42200.ini"
Dec 17 12:16:38 nixos drkonqi-coredump-launcher[21008]: Unable to find file for pid 42253 expected at "kcrash-metadata/.flatpak-wrapped.5d12a1dbcc4441de93378917176b0d2d.42253.ini"
Dec 17 12:16:38 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 45053 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.5d12a1dbcc4441de93378917176b0d2d.45053.1734140878000000.zst"
Dec 17 12:16:38 nixos drkonqi-coredump-launcher[21012]: Unable to find file for pid 45053 expected at "kcrash-metadata/.flatpak-wrapped.5d12a1dbcc4441de93378917176b0d2d.45053.ini"
Dec 17 12:16:38 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 128720 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.5d12a1dbcc4441de93378917176b0d2d.128720.1734143006000000.zst"
Dec 17 12:16:38 nixos drkonqi-coredump-launcher[21015]: Unable to find file for pid 128720 expected at "kcrash-metadata/.flatpak-wrapped.5d12a1dbcc4441de93378917176b0d2d.128720.ini"
Dec 17 12:16:38 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 128779 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.5d12a1dbcc4441de93378917176b0d2d.128779.1734143009000000.zst"
Dec 17 12:16:38 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 130814 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.5d12a1dbcc4441de93378917176b0d2d.130814.1734143279000000.zst"
Dec 17 12:16:38 nixos drkonqi-coredump-launcher[21017]: Unable to find file for pid 128779 expected at "kcrash-metadata/.flatpak-wrapped.5d12a1dbcc4441de93378917176b0d2d.128779.ini"
Dec 17 12:16:38 nixos drkonqi-coredump-launcher[21021]: Unable to find file for pid 130814 expected at "kcrash-metadata/.flatpak-wrapped.5d12a1dbcc4441de93378917176b0d2d.130814.ini"
Dec 17 12:16:38 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 23479 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.29088e705f7e4ca2b3292dc25c7a82e9.23479.1734296888000000.zst"
Dec 17 12:16:38 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 23902 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.29088e705f7e4ca2b3292dc25c7a82e9.23902.1734296933000000.zst"
Dec 17 12:16:38 nixos drkonqi-coredump-launcher[21025]: Unable to find file for pid 23479 expected at "kcrash-metadata/.flatpak-wrapped.29088e705f7e4ca2b3292dc25c7a82e9.23479.ini"
Dec 17 12:16:38 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 25534 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.29088e705f7e4ca2b3292dc25c7a82e9.25534.1734297104000000.zst"
Dec 17 12:16:38 nixos drkonqi-coredump-launcher[21028]: Unable to find file for pid 23902 expected at "kcrash-metadata/.flatpak-wrapped.29088e705f7e4ca2b3292dc25c7a82e9.23902.ini"
Dec 17 12:16:38 nixos drkonqi-coredump-launcher[21032]: Unable to find file for pid 25534 expected at "kcrash-metadata/.flatpak-wrapped.29088e705f7e4ca2b3292dc25c7a82e9.25534.ini"
Dec 17 12:16:38 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 64688 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.29088e705f7e4ca2b3292dc25c7a82e9.64688.1734299655000000.zst"
Dec 17 12:16:38 nixos drkonqi-coredump-launcher[21036]: Unable to find file for pid 64688 expected at "kcrash-metadata/.flatpak-wrapped.29088e705f7e4ca2b3292dc25c7a82e9.64688.ini"
Dec 17 12:16:38 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 65748 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.29088e705f7e4ca2b3292dc25c7a82e9.65748.1734299772000000.zst"
Dec 17 12:16:38 nixos drkonqi-coredump-launcher[21038]: Unable to find file for pid 65748 expected at "kcrash-metadata/.flatpak-wrapped.29088e705f7e4ca2b3292dc25c7a82e9.65748.ini"
Dec 17 12:16:38 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 24085 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.49001522b750471dad52806b053274b7.24085.1734325657000000.zst"
Dec 17 12:16:38 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 24280 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.49001522b750471dad52806b053274b7.24280.1734325672000000.zst"
Dec 17 12:16:38 nixos drkonqi-coredump-launcher[21043]: Unable to find file for pid 24085 expected at "kcrash-metadata/.flatpak-wrapped.49001522b750471dad52806b053274b7.24085.ini"
Dec 17 12:16:38 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 24368 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.49001522b750471dad52806b053274b7.24368.1734325681000000.zst"
Dec 17 12:16:38 nixos drkonqi-coredump-launcher[21048]: Unable to find file for pid 24280 expected at "kcrash-metadata/.flatpak-wrapped.49001522b750471dad52806b053274b7.24280.ini"
Dec 17 12:16:38 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 24539 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.49001522b750471dad52806b053274b7.24539.1734325697000000.zst"
Dec 17 12:16:38 nixos drkonqi-coredump-launcher[21049]: Unable to find file for pid 24368 expected at "kcrash-metadata/.flatpak-wrapped.49001522b750471dad52806b053274b7.24368.ini"
Dec 17 12:16:39 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 24613 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.49001522b750471dad52806b053274b7.24613.1734325702000000.zst"
Dec 17 12:16:39 nixos drkonqi-coredump-launcher[21052]: Unable to find file for pid 24539 expected at "kcrash-metadata/.flatpak-wrapped.49001522b750471dad52806b053274b7.24539.ini"
Dec 17 12:16:39 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 24684 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.49001522b750471dad52806b053274b7.24684.1734325709000000.zst"
Dec 17 12:16:39 nixos drkonqi-coredump-launcher[21055]: Unable to find file for pid 24613 expected at "kcrash-metadata/.flatpak-wrapped.49001522b750471dad52806b053274b7.24613.ini"
Dec 17 12:16:39 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 25750 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.49001522b750471dad52806b053274b7.25750.1734325813000000.zst"
Dec 17 12:16:39 nixos drkonqi-coredump-launcher[21058]: Unable to find file for pid 24684 expected at "kcrash-metadata/.flatpak-wrapped.49001522b750471dad52806b053274b7.24684.ini"
Dec 17 12:16:39 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 25812 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.49001522b750471dad52806b053274b7.25812.1734325817000000.zst"
Dec 17 12:16:39 nixos drkonqi-coredump-launcher[21063]: Unable to find file for pid 25750 expected at "kcrash-metadata/.flatpak-wrapped.49001522b750471dad52806b053274b7.25750.ini"
Dec 17 12:16:39 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 31848 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.49001522b750471dad52806b053274b7.31848.1734326591000000.zst"
Dec 17 12:16:39 nixos drkonqi-coredump-launcher[21065]: Unable to find file for pid 25812 expected at "kcrash-metadata/.flatpak-wrapped.49001522b750471dad52806b053274b7.25812.ini"
Dec 17 12:16:39 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 32534 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.49001522b750471dad52806b053274b7.32534.1734326685000000.zst"
Dec 17 12:16:39 nixos drkonqi-coredump-launcher[21068]: Unable to find file for pid 31848 expected at "kcrash-metadata/.flatpak-wrapped.49001522b750471dad52806b053274b7.31848.ini"
Dec 17 12:16:39 nixos drkonqi-coredump-launcher[21074]: Unable to find file for pid 32534 expected at "kcrash-metadata/.flatpak-wrapped.49001522b750471dad52806b053274b7.32534.ini"
Dec 17 12:16:39 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 39542 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.b1371cffe65943da8c19c98a91794d4d.39542.1734389867000000.zst"
Dec 17 12:16:39 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 39978 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.b1371cffe65943da8c19c98a91794d4d.39978.1734389898000000.zst"
Dec 17 12:16:39 nixos drkonqi-coredump-launcher[21079]: Unable to find file for pid 39542 expected at "kcrash-metadata/.flatpak-wrapped.b1371cffe65943da8c19c98a91794d4d.39542.ini"
Dec 17 12:16:39 nixos drkonqi-coredump-processor[3558]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 42654 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.b1371cffe65943da8c19c98a91794d4d.42654.1734390114000000.zst"
Dec 17 12:16:39 nixos drkonqi-coredump-launcher[21084]: Unable to find file for pid 39978 expected at "kcrash-metadata/.flatpak-wrapped.b1371cffe65943da8c19c98a91794d4d.39978.ini"
Dec 17 12:16:39 nixos drkonqi-coredump-launcher[21086]: Unable to find file for pid 42654 expected at "kcrash-metadata/.flatpak-wrapped.b1371cffe65943da8c19c98a91794d4d.42654.ini"
Dec 17 12:19:12 nixos dbus-daemon[3214]: [session uid=1000 pid=3214] Activating via systemd: service name='org.freedesktop.Flatpak' unit='flatpak-session-helper.service' requested by ':1.108' (uid=1000 pid=23449 comm="flatpak run io.freetubeapp.FreeTube" label="kernel")
Dec 17 12:19:12 nixos systemd[3169]: Starting flatpak session helper...
Dec 17 12:19:12 nixos systemd[3169]: Started flatpak session helper.
Dec 17 12:19:12 nixos systemd[3169]: Started app-flatpak-io.freetubeapp.FreeTube-23449.scope.
Dec 17 12:19:13 nixos kernel: .flatpak-wrappe[23449]: segfault at 0 ip 00000000004b86a3 sp 00007ffeac05eab0 error 6 in .flatpak-wrapped[417000+e9000] likely on CPU 14 (core 7, socket 0)
Dec 17 12:19:13 nixos systemd-coredump[23469]: Process 23449 (.flatpak-wrappe) of user 1000 terminated abnormally with signal 11/SEGV, processing...
Dec 17 12:19:13 nixos systemd-coredump[23470]: Process 23449 (.flatpak-wrappe) of user 1000 dumped core.
                                               #0  0x00000000004b86a3 get_nix_closure (.flatpak-wrapped + 0xb86a3)
                                               #1  0x00000000004b8651 get_nix_closure (.flatpak-wrapped + 0xb8651)
                                               #2  0x00000000004b8651 get_nix_closure (.flatpak-wrapped + 0xb8651)
                                               #3  0x00000000004b8651 get_nix_closure (.flatpak-wrapped + 0xb8651)
                                               #4  0x00000000004b8651 get_nix_closure (.flatpak-wrapped + 0xb8651)
                                               #5  0x00000000004b872d add_nix_store_symlink_targets (.flatpak-wrapped + 0xb872d)
                                               #6  0x00000000004c317f flatpak_run_app (.flatpak-wrapped + 0xc317f)
                                               #7  0x000000000042d39e flatpak_builtin_run (.flatpak-wrapped + 0x2d39e)
                                               #8  0x000000000041b72a main (.flatpak-wrapped + 0x1b72a)
                                               #11 0x000000000041c545 _start (.flatpak-wrapped + 0x1c545)
░░ Subject: Process 23449 (.flatpak-wrappe) dumped core
░░ Process 23449 (.flatpak-wrappe) crashed and dumped core.
Dec 17 12:19:13 nixos drkonqi-coredump-processor[23471]: "/nix/store/2qk3ywzivihsh12xv11lz0jv9b3b14ib-flatpak-1.14.10/bin/.flatpak-wrapped" 23449 "/var/lib/systemd/coredump/core.\\x2eflatpak-wrappe.1000.40f2fa6e42e0455c8d70cd23e6b6168f.23449.1734463153000000.zst"
Dec 17 12:19:13 nixos drkonqi-coredump-launcher[23482]: Unable to find file for pid 23449 expected at "kcrash-metadata/.flatpak-wrapped.40f2fa6e42e0455c8d70cd23e6b6168f.23449.ini"
```
2.   Installation via flatpak (`htop` in test) works fine in both cases.
```
flatpak install htop
Looking for matches…
Remotes found with refs similar to ‘htop’:

   1) ‘flathub’ (system)
   2) ‘flathub’ (user)

Which do you want to use (0 to abort)? [0-2]: 1
Found ref ‘app/org.dupot.beatmatchtopass/x86_64/stable’ in remote ‘flathub’ (system).
Use this ref? [Y/n]: Y

org.dupot.beatmatchtopass permissions:
    ipc pulseaudio x11 dri



        ID                                  Branch          Op          Remote           Download
 1. [✓] org.dupot.beatmatchtopass           stable          i           flathub          17.4 MB / 17.4 MB

Installation complete.
```
and
```
flatpak install --user htop
Looking for matches…
Found ref ‘app/org.dupot.beatmatchtopass/x86_64/stable’ in remote ‘flathub’ (user).
Use this ref? [Y/n]: Y

org.dupot.beatmatchtopass permissions:
    ipc pulseaudio x11 dri



        ID                                  Branch          Op          Remote           Download
 1. [✓] org.dupot.beatmatchtopass           stable          i           flathub          17.4 MB / 17.4 MB

Installation complete.

```
3.  Here's the output I'm getting from `flatpak list --runtime`
```
flatpak list --runtime
Name                                               Application ID                                     Version                               Branch                  Installation
Freedesktop Platform                               org.freedesktop.Platform                           freedesktop-sdk-23.08.27              23.08                   system
Freedesktop Platform                               org.freedesktop.Platform                           freedesktop-sdk-24.08.9               24.08                   system
i386                                               org.freedesktop.Platform.Compat.i386                                                     24.08                   system
Mesa                                               org.freedesktop.Platform.GL.default                24.3.1                                23.08                   system
Mesa (Extra)                                       org.freedesktop.Platform.GL.default                24.3.1                                23.08-extra             system
Mesa                                               org.freedesktop.Platform.GL.default                24.3.1                                24.08                   system
Mesa (Extra)                                       org.freedesktop.Platform.GL.default                24.3.1                                24.08extra              system
Mesa                                               org.freedesktop.Platform.GL32.default              24.3.1                                24.08                   system
Mesa (Extra)                                       org.freedesktop.Platform.GL32.default              24.3.1                                24.08extra              system
FFmpeg extension with extra codecs                 org.freedesktop.Platform.ffmpeg-full                                                     23.08                   system
openh264                                           org.freedesktop.Platform.openh264                  2.1.0                                 2.2.0                   system
openh264                                           org.freedesktop.Platform.openh264                  2.4.1                                 2.4.1                   system
Freedesktop SDK                                    org.freedesktop.Sdk                                freedesktop-sdk-23.08.27              23.08                   system
GNOME Application Platform version 47              org.gnome.Platform                                                                       47                      system
Adwaita theme                                      org.kde.KStyle.Adwaita                                                                   5.15-23.08              system
KDE Application Platform                           org.kde.Platform                                                                         5.15-23.08              system

```
4. Here's my system details. I'm using flakes and I'm on the Nix unstable branch. I have a `AMD Radeon RX 6800 XT` discrete GPU installed and believe I'm just using the opensource mesa drivers.
```
Operating System: NixOS 25.05
KDE Plasma Version: 6.2.4
KDE Frameworks Version: 6.8.0
Qt Version: 6.8.0
Kernel Version: 6.6.64 (64-bit)
Graphics Platform: Wayland
Processors: 16 × AMD Ryzen 7 2700 Eight-Core Processor
Memory: 31.3 GiB of RAM
Graphics Processor: AMD Radeon RX 6800 XT
Manufacturer: Micro-Star International Co., Ltd
Product Name: MS-7B86
System Version: 1.0
```
5. Yes, I have another laptop that's also running NixOS and can run FreeTube from flatpak. However, that latop is on the stable branch (seems like the flatpak version between `24.11` and `unstable` are both on `1.14.10`).

---
Please let me know if  you want me to try more things on my end.

Thanks for your time.
