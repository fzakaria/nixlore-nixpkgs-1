From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.requests for < Python3.12 on Darwin (ModuleNotFoundError: No module named '_ctypes')
Date: Sun, 16 Mar 2025 17:20:55 +0000
Message-ID: <390348.c2727550754@nixpkgs.nixlore.dev>
In-Reply-To: <390348@nixpkgs.nixlore.dev>
References: <390348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390348#issuecomment-2727550754
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure when building python:

```
clang -Wsign-compare -Wunreachable-code -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/ma585pmsp3iwdiwazgig20kj1nsb37ss-libxcrypt-4.4.38/include -fno-semantic-interposition -flto -std=c11 -Wextra -Wno-unused-parameter -Wno-missing-field-initializers -Wstrict-prototypes -Werror=implicit-function-declarat
ion -fvisibility=hidden -fno-semantic-interposition -I./Include/internal -I_ctypes/darwin -I/nix/store/0bpf12qridbmw2h8cdw82rqh9p1mfm6i-libffi-39-dev/include -I./Include -I. -I/nix/store/c1glyynad4rsdib6690zxhhb6jwmcl1z-bzip2-1.0.8-dev/include -I/nix/store/g7134ihxfgc1pi7ygs63ck2l3sms0mrv-expat-2.6.
4-dev/include -I/nix/store/0bpf12qridbmw2h8cdw82rqh9p1mfm6i-libffi-39-dev/include -I/nix/store/ma585pmsp3iwdiwazgig20kj1nsb37ss-libxcrypt-4.4.38/include -I/nix/store/m2kwjq423w2hsbkbmj2y2080k99ks5fk-mpdecimal-4.0.0-dev/include -I/nix/store/r55vh3zhcsr94jvqxf1vfk8cf4r161q4-ncurses-6.5-dev/include -I/
nix/store/p5kl6l6yx56m1p3ngnrahb3s6sq2qqmj-openssl-3.4.1-dev/include -I/nix/store/7659jmimxp2zcbg0g513hk8g0zpxwaha-sqlite-3.48.0-dev/include -I/nix/store/148yzmvyi2i9n182p7d20x14x1lmry03-xz-5.6.4-dev/include -I/nix/store/r1nhxwfzgyipxz74mkv153hmmy8f7hvg-zlib-1.3.1-dev/include -I/nix/store/mrnbn0z23c
sii8myzvknp0ci2a1z65i4-tzdata-2025a-dev/include -I/nix/store/zw8vp9w213ci8ggnj6faqbixrjaf5w1s-gdbm-1.24-dev/include -I/nix/store/69x34bsdvnrsw2p4sqyknqr00nn41sjz-readline-8.2p13-dev/include -I/private/tmp/nix-shell.Ik1vjx/tmp.CpIDpkp7fC/Python-3.11.11/Include -I/private/tmp/nix-shell.Ik1vjx/tmp.CpID
pkp7fC/Python-3.11.11 -c /private/tmp/nix-shell.Ik1vjx/tmp.CpIDpkp7fC/Python-3.11.11/Modules/_ctypes/callbacks.c -o build/temp.macosx-11.3-arm64-3.11/private/tmp/nix-shell.Ik1vjx/tmp.CpIDpkp7fC/Python-3.11.11/Modules/_ctypes/callbacks.o -DUSING_MALLOC_CLOSURE_DOT_C=1 -DMACOSX -DHAVE_FFI_PREP_CIF_VAR
=1 -DHAVE_FFI_PREP_CLOSURE_LOC=1 -DHAVE_FFI_CLOSURE_ALLOC=1
ld: warning: directory not found for option '-L/nix/store/k6dpbrxznfk6yq3xk7i6lhfpvfxg9lvj-tzdata-2025a/lib'
ld: warning: directory not found for option '-L/nix/store/k6dpbrxznfk6yq3xk7i6lhfpvfxg9lvj-tzdata-2025a/lib'
ld: warning: directory not found for option '-L/nix/store/k6dpbrxznfk6yq3xk7i6lhfpvfxg9lvj-tzdata-2025a/lib'
clang -bundle -undefined dynamic_lookup -L/nix/store/5988q68ifr0plfhb5xm2vakhkhjvj6jd-bzip2-1.0.8/lib -L/nix/store/zx5lwbqh7bkkr8kyg1sia5bx8v3419mi-expat-2.6.4/lib -L/nix/store/b8cvkxggxhzmy9vwabswn189cvbz05b7-libffi-39/lib -L/nix/store/ma585pmsp3iwdiwazgig20kj1nsb37ss-libxcrypt-4.4.38/lib -L/nix/st
ore/3gnsdhgdwkl49dx8xd4bw3fzayswirxs-mpdecimal-4.0.0/lib -L/nix/store/011j6gxha0k91jqfqzv36zl4hlb0gp2l-ncurses-6.5/lib -L/nix/store/632hkjxqm9877a1l1fvbjw00hp5z9srw-openssl-3.4.1/lib -L/nix/store/7wm2il6yjbnnj9x3wmqnvkwg9p0fqh8p-sqlite-3.48.0/lib -L/nix/store/5lmmpz34b432kp6qssk11cmnxch93syj-xz-5.6.
4/lib -L/nix/store/rssgki46hkwsk62j4id06dr2byc44nvf-zlib-1.3.1/lib -L/nix/store/k6dpbrxznfk6yq3xk7i6lhfpvfxg9lvj-tzdata-2025a/lib -L/nix/store/ijc51vj231rf5psd2k75rjlci5bj7af8-gdbm-1.24-lib/lib -L/nix/store/fbnwbv2jnxy1nfwvs1fk1iq3d15nv4dm-readline-8.2p13/lib -L/nix/store/5988q68ifr0plfhb5xm2vakhkhj
vj6jd-bzip2-1.0.8/lib -L/nix/store/zx5lwbqh7bkkr8kyg1sia5bx8v3419mi-expat-2.6.4/lib -L/nix/store/b8cvkxggxhzmy9vwabswn189cvbz05b7-libffi-39/lib -L/nix/store/ma585pmsp3iwdiwazgig20kj1nsb37ss-libxcrypt-4.4.38/lib -L/nix/store/3gnsdhgdwkl49dx8xd4bw3fzayswirxs-mpdecimal-4.0.0/lib -L/nix/store/011j6gxha0
k91jqfqzv36zl4hlb0gp2l-ncurses-6.5/lib -L/nix/store/632hkjxqm9877a1l1fvbjw00hp5z9srw-openssl-3.4.1/lib -L/nix/store/7wm2il6yjbnnj9x3wmqnvkwg9p0fqh8p-sqlite-3.48.0/lib -L/nix/store/5lmmpz34b432kp6qssk11cmnxch93syj-xz-5.6.4/lib -L/nix/store/rssgki46hkwsk62j4id06dr2byc44nvf-zlib-1.3.1/lib -L/nix/store/
k6dpbrxznfk6yq3xk7i6lhfpvfxg9lvj-tzdata-2025a/lib -L/nix/store/ijc51vj231rf5psd2k75rjlci5bj7af8-gdbm-1.24-lib/lib -L/nix/store/fbnwbv2jnxy1nfwvs1fk1iq3d15nv4dm-readline-8.2p13/lib -flto -Wl,-export_dynamic -g -L/nix/store/5988q68ifr0plfhb5xm2vakhkhjvj6jd-bzip2-1.0.8/lib -L/nix/store/zx5lwbqh7bkkr8ky
g1sia5bx8v3419mi-expat-2.6.4/lib -L/nix/store/b8cvkxggxhzmy9vwabswn189cvbz05b7-libffi-39/lib -L/nix/store/ma585pmsp3iwdiwazgig20kj1nsb37ss-libxcrypt-4.4.38/lib -L/nix/store/3gnsdhgdwkl49dx8xd4bw3fzayswirxs-mpdecimal-4.0.0/lib -L/nix/store/011j6gxha0k91jqfqzv36zl4hlb0gp2l-ncurses-6.5/lib -L/nix/store
/632hkjxqm9877a1l1fvbjw00hp5z9srw-openssl-3.4.1/lib -L/nix/store/7wm2il6yjbnnj9x3wmqnvkwg9p0fqh8p-sqlite-3.48.0/lib -L/nix/store/5lmmpz34b432kp6qssk11cmnxch93syj-xz-5.6.4/lib -L/nix/store/rssgki46hkwsk62j4id06dr2byc44nvf-zlib-1.3.1/lib -L/nix/store/k6dpbrxznfk6yq3xk7i6lhfpvfxg9lvj-tzdata-2025a/lib -
L/nix/store/ijc51vj231rf5psd2k75rjlci5bj7af8-gdbm-1.24-lib/lib -L/nix/store/fbnwbv2jnxy1nfwvs1fk1iq3d15nv4dm-readline-8.2p13/lib -Wsign-compare -Wunreachable-code -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/ma585pmsp3iwdiwazgig20kj1nsb37ss-libxcrypt-4.4.38/include -I/nix/store/c1glyynad4rsdib6690zxhh
b6jwmcl1z-bzip2-1.0.8-dev/include -I/nix/store/g7134ihxfgc1pi7ygs63ck2l3sms0mrv-expat-2.6.4-dev/include -I/nix/store/0bpf12qridbmw2h8cdw82rqh9p1mfm6i-libffi-39-dev/include -I/nix/store/ma585pmsp3iwdiwazgig20kj1nsb37ss-libxcrypt-4.4.38/include -I/nix/store/m2kwjq423w2hsbkbmj2y2080k99ks5fk-mpdecimal-4
.0.0-dev/include -I/nix/store/r55vh3zhcsr94jvqxf1vfk8cf4r161q4-ncurses-6.5-dev/include -I/nix/store/p5kl6l6yx56m1p3ngnrahb3s6sq2qqmj-openssl-3.4.1-dev/include -I/nix/store/7659jmimxp2zcbg0g513hk8g0zpxwaha-sqlite-3.48.0-dev/include -I/nix/store/148yzmvyi2i9n182p7d20x14x1lmry03-xz-5.6.4-dev/include -I
/nix/store/r1nhxwfzgyipxz74mkv153hmmy8f7hvg-zlib-1.3.1-dev/include -I/nix/store/mrnbn0z23csii8myzvknp0ci2a1z65i4-tzdata-2025a-dev/include -I/nix/store/zw8vp9w213ci8ggnj6faqbixrjaf5w1s-gdbm-1.24-dev/include -I/nix/store/69x34bsdvnrsw2p4sqyknqr00nn41sjz-readline-8.2p13-dev/include build/temp.macosx-11
.3-arm64-3.11/private/tmp/nix-shell.Ik1vjx/tmp.CpIDpkp7fC/Python-3.11.11/Modules/_sqlite/blob.o build/temp.macosx-11.3-arm64-3.11/private/tmp/nix-shell.Ik1vjx/tmp.CpIDpkp7fC/Python-3.11.11/Modules/_sqlite/connection.o build/temp.macosx-11.3-arm64-3.11/private/tmp/nix-shell.Ik1vjx/tmp.CpIDpkp7fC/Pyth
on-3.11.11/Modules/_sqlite/cursor.o build/temp.macosx-11.3-arm64-3.11/private/tmp/nix-shell.Ik1vjx/tmp.CpIDpkp7fC/Python-3.11.11/Modules/_sqlite/microprotocols.o build/temp.macosx-11.3-arm64-3.11/private/tmp/nix-shell.Ik1vjx/tmp.CpIDpkp7fC/Python-3.11.11/Modules/_sqlite/module.o build/temp.macosx-11
.3-arm64-3.11/private/tmp/nix-shell.Ik1vjx/tmp.CpIDpkp7fC/Python-3.11.11/Modules/_sqlite/prepare_protocol.o build/temp.macosx-11.3-arm64-3.11/private/tmp/nix-shell.Ik1vjx/tmp.CpIDpkp7fC/Python-3.11.11/Modules/_sqlite/row.o build/temp.macosx-11.3-arm64-3.11/private/tmp/nix-shell.Ik1vjx/tmp.CpIDpkp7fC
/Python-3.11.11/Modules/_sqlite/statement.o build/temp.macosx-11.3-arm64-3.11/private/tmp/nix-shell.Ik1vjx/tmp.CpIDpkp7fC/Python-3.11.11/Modules/_sqlite/util.o -L. -L/Users/ihrachys/src/nixpkgs/outputs/out/lib -L/nix/store/5988q68ifr0plfhb5xm2vakhkhjvj6jd-bzip2-1.0.8/lib -L/nix/store/zx5lwbqh7bkkr8k
yg1sia5bx8v3419mi-expat-2.6.4/lib -L/nix/store/b8cvkxggxhzmy9vwabswn189cvbz05b7-libffi-39/lib -L/nix/store/ma585pmsp3iwdiwazgig20kj1nsb37ss-libxcrypt-4.4.38/lib -L/nix/store/3gnsdhgdwkl49dx8xd4bw3fzayswirxs-mpdecimal-4.0.0/lib -L/nix/store/011j6gxha0k91jqfqzv36zl4hlb0gp2l-ncurses-6.5/lib -L/nix/stor
e/632hkjxqm9877a1l1fvbjw00hp5z9srw-openssl-3.4.1/lib -L/nix/store/7wm2il6yjbnnj9x3wmqnvkwg9p0fqh8p-sqlite-3.48.0/lib -L/nix/store/5lmmpz34b432kp6qssk11cmnxch93syj-xz-5.6.4/lib -L/nix/store/rssgki46hkwsk62j4id06dr2byc44nvf-zlib-1.3.1/lib -L/nix/store/ijc51vj231rf5psd2k75rjlci5bj7af8-gdbm-1.24-lib/lib
 -L/nix/store/fbnwbv2jnxy1nfwvs1fk1iq3d15nv4dm-readline-8.2p13/lib -lsqlite3 -o build/lib.macosx-11.3-arm64-3.11/_sqlite3.cpython-311-darwin.so
clang: warning: argument unused during compilation: '-fno-semantic-interposition' [-Wunused-command-line-argument]
clang: warning: argument unused during compilation: '-fno-semantic-interposition' [-Wunused-command-line-argument]
/private/tmp/nix-shell.Ik1vjx/tmp.CpIDpkp7fC/Python-3.11.11/Modules/_ctypes/callbacks.c:438:18: error: call to undeclared function 'ffi_prep_closure'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  438 |         result = ffi_prep_closure(p->pcl_write, &p->cif, closure_fcn, p);
      |                  ^
1 error generated.
ld: warning: directory not found for option '-L/nix/store/k6dpbrxznfk6yq3xk7i6lhfpvfxg9lvj-tzdata-2025a/lib'
ld: warning: directory not found for option '-L/nix/store/k6dpbrxznfk6yq3xk7i6lhfpvfxg9lvj-tzdata-2025a/lib'
ld: warning: directory not found for option '-L/nix/store/k6dpbrxznfk6yq3xk7i6lhfpvfxg9lvj-tzdata-2025a/lib'

The necessary bits to build these optional modules were not found:
_tkinter                                                       
To find the necessary bits, look in setup.py in detect_modules() for the module's name.


Failed to build these modules:
_ctypes                                                        
```

(the build still succeeds)
