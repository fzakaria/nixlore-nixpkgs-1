From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vectorscan: fix building with clang on linux
Date: Sat, 30 Nov 2024 00:14:41 +0000
Message-ID: <359857.c2508747892@nixpkgs.nixlore.dev>
In-Reply-To: <359857@nixpkgs.nixlore.dev>
References: <359857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359857#issuecomment-2508747892
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding of the loader is very limited, but here is what I found out so far.

When the library libhs.so is loaded dynamicly, a few functions are called.

The dispatcher calls `check_sve2` which calls `getauxval`.
The function `getaux` is from libc and needs to be resolved, but it crashes during resolving.

To better debug it locally, I created a small helper, that uses dlopen(3) to load the `libhs.so` library.
Which I ran in a debugger:
```
pwndbg> bt
#0  0x00000000005fdc80 in ?? ()
#1  0x0000fffff7b2f7b4 in check_sve2 () from shady-result/lib/libhs.so
#2  0x0000fffff7b2f764 in resolve_Crc32c_ComputeBuf () from shady-result/lib/libhs.so
#3  0x0000fffff7fcacf4 in _dl_relocate_object () from /nix/store/w0gi2q79avgm6fr2mikgjl6z781rq0h7-glibc-2.40-36/lib/ld-linux-aarch64.so.1
#4  0x0000fffff7fc8cf4 in dl_open_worker_begin () from /nix/store/w0gi2q79avgm6fr2mikgjl6z781rq0h7-glibc-2.40-36/lib/ld-linux-aarch64.so.1
#5  0x0000fffff7fbf27c in _dl_catch_exception () from /nix/store/w0gi2q79avgm6fr2mikgjl6z781rq0h7-glibc-2.40-36/lib/ld-linux-aarch64.so.1
#6  0x0000fffff7fc8294 in dl_open_worker () from /nix/store/w0gi2q79avgm6fr2mikgjl6z781rq0h7-glibc-2.40-36/lib/ld-linux-aarch64.so.1
#7  0x0000fffff7fbf27c in _dl_catch_exception () from /nix/store/w0gi2q79avgm6fr2mikgjl6z781rq0h7-glibc-2.40-36/lib/ld-linux-aarch64.so.1
#8  0x0000fffff7fc86cc in _dl_open () from /nix/store/w0gi2q79avgm6fr2mikgjl6z781rq0h7-glibc-2.40-36/lib/ld-linux-aarch64.so.1
#9  0x0000fffff7e63cd4 in dlopen_doit () from /nix/store/w0gi2q79avgm6fr2mikgjl6z781rq0h7-glibc-2.40-36/lib/libc.so.6
#10 0x0000fffff7fbf27c in _dl_catch_exception () from /nix/store/w0gi2q79avgm6fr2mikgjl6z781rq0h7-glibc-2.40-36/lib/ld-linux-aarch64.so.1
#11 0x0000fffff7fbf3ac in _dl_catch_error () from /nix/store/w0gi2q79avgm6fr2mikgjl6z781rq0h7-glibc-2.40-36/lib/ld-linux-aarch64.so.1
#12 0x0000fffff7e63648 in _dlerror_run () from /nix/store/w0gi2q79avgm6fr2mikgjl6z781rq0h7-glibc-2.40-36/lib/libc.so.6
#13 0x0000fffff7e63de0 in dlopen@GLIBC_2.17 () from /nix/store/w0gi2q79avgm6fr2mikgjl6z781rq0h7-glibc-2.40-36/lib/libc.so.6
#14 0x0000000000400a24 in doit ()
#15 0x0000000000400898 in main ()
#16 0x0000fffff7e06294 in __libc_start_call_main () from /nix/store/w0gi2q79avgm6fr2mikgjl6z781rq0h7-glibc-2.40-36/lib/libc.so.6
#17 0x0000fffff7e06368 in __libc_start_main_impl () from /nix/store/w0gi2q79avgm6fr2mikgjl6z781rq0h7-glibc-2.40-36/lib/libc.so.6
#18 0x0000000000400930 in _start ()
pwndbg> x/7i check_sve2
   0xfffff7b2f7a4 <check_sve2>: stp     x29, x30, [sp, #-16]!
   0xfffff7b2f7a8 <check_sve2+4>:       mov     x29, sp
   0xfffff7b2f7ac <check_sve2+8>:       mov     w0, #0x1a                       // #26
   0xfffff7b2f7b0 <check_sve2+12>:      bl      0xfffff7dae180 <getauxval@plt>
   0xfffff7b2f7b4 <check_sve2+16>:      ubfx    w0, w0, #1, #1
   0xfffff7b2f7b8 <check_sve2+20>:      ldp     x29, x30, [sp], #16
   0xfffff7b2f7bc <check_sve2+24>:      ret
pwndbg> x/4i 0xfffff7dae180
   0xfffff7dae180 <getauxval@plt>:      adrp    x16, 0xfffff7dc5000 <memcmp@got.plt>
   0xfffff7dae184 <getauxval@plt+4>:    ldr     x17, [x16, #360]
   0xfffff7dae188 <getauxval@plt+8>:    add     x16, x16, #0x168
   0xfffff7dae18c <getauxval@plt+12>:   br      x17
pwndbg> hexdump 0xfffff7dc5000 0x200
+0000 0xfffff7dc5000  80 dc 5f 00 00 00 00 00  80 dc 5f 00 00 00 00 00  │.._.....│.._.....│
... ↓            skipped 21 identical lines (336 bytes)
+0160 0xfffff7dc5160  80 dc 5f 00 00 00 00 00  80 dc 5f 00 00 00 00 00  │.._.....│.._.....│
+0170 0xfffff7dc5170  80 dc 5f 00 00 00 00 00  00 00 00 00 00 00 00 00  │.._.....│........│
+0180 0xfffff7dc5180  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  │........│........│
... ↓            skipped 6 identical lines (96 bytes)
+01f0 0xfffff7dc51f0  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  │........│........│
pwndbg>
```
This looks to me like entries in the table at `0xfffff7dc5000` were not relocated(?).
As if some things are not marked position independent.
Or, there is an issue with ordering, where filling the table did not happen before we access it.

When I load the the .so into rizin, `0x00000000005fdc80` corresponds to the beginning of `.plt` section.
```
[0x005fdc80]> pdf
┌ section..plt();
│           0x005fdc80      stp   x16, x30, [sp, -0x10]!               ; [14] -r-x section size 1312 named .plt
│           0x005fdc84      adrp  x16, 0x614000
│           0x005fdc88      ldr   x17, [x16, 0xef0]                    ; [0xef0:4]=280
│           0x005fdc8c      add   x16, x16, 0xef0
└           0x005fdc90      br    x17
[0x005fdc80]> iS.
paddr      size    vaddr      vsize   align perm name    type     flags         
--------------------------------------------------------------------------------
0x005edc80 0x520   0x005fdc80 0x520   0x0   -r-x .plt    PROGBITS alloc,execute
0x005f5288 0x4ff20 ---------- 0x4ff20 0x0   ---- .symtab SYMTAB   
[0x005fdc80]> iSS.
paddr      size     vaddr      vsize    align   perm name  
-----------------------------------------------------------
0x000b0280 0x53df20 0x000c0280 0x53df20 0x10000 -r-x LOAD1
[0x005fdc80]>
```
Another observation: The .so built with LLVM does not have `__getauxval`, while the GNU built one has `getauxval` and `__getauxval`. (source: I ran `nm ... | grep auxval` on it)
