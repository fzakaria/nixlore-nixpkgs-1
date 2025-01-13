From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: chicken-posix-extras from ugarit
Date: Mon, 13 Jan 2025 02:16:59 +0000
Message-ID: <373347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373347
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps to reproduce

Steps to reproduce the behavior:

1. build *ugarit* (depends on chicken-posix-extras)

## Build log

Build Log
```
error: builder for '/nix/store/sqazfyxzbm7js921m63zpg5lppbbq7j4-chicken-posix-extras-0.1.6.drv' failed with exit code 1;
       last 25 log lines:
       >       |                                                        ^
       > posix-extras.c:833:8: note: in expansion of macro 'C_major'
       >   833 | av2[1]=C_major(t2);
       >       |        ^~~~~~~
       > posix-extras.c: In function 'f_724':
       > posix-extras.c:44:41: error: implicit declaration of function 'minor' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
       >    44 | #define C_minor(d) C_fix((unsigned int) minor(C_num_to_unsigned_long(d)))
       >       |                                         ^~~~~
       > /nix/store/x421qn2s409qsl084j8n73khnsa60g8m-chicken-4.13.0/include/chicken/chicken.h:1043:56: note: in definition of macro 'C_fix'
       >  1043 | #define C_fix(n)                   ((C_word)((C_uword)(n) << C_FIXNUM_SHIFT) | C_FIXNUM_BIT)
       >       |                                                        ^
       > posix-extras.c:1614:8: note: in expansion of macro 'C_minor'
       >  1614 | av2[1]=C_minor(t2);
       >       |        ^~~~~~~
       >
       > Error: shell command terminated with non-zero exit status 256: 'gcc' 'posix-extras.c' -o 'posix-extras.o' -c  -fno-strict-aliasing -fwrapv -DHAVE_CHICKEN_CONFIG_H -DC_ENABLE_PTABLES -Os -fomit-frame-pointer -fPIC -DPIC -DC_SHARED -I/nix/store/x421qn2s409qsl084j8n73khnsa60g8m-chicken-4.13.0/include/chicken
       >
       > Error: shell command failed with nonzero exit status 256:
       >
       >   '/nix/store/x421qn2s409qsl084j8n73khnsa60g8m-chicken-4.13.0/bin/csc' -feature compiling-extension -setup-mode    -s -O2 -d1 -inline -local posix-extras.scm -J
       >
       >
       > Error: shell command terminated with nonzero exit code
       > 17920
       > "'/nix/store/x421qn2s409qsl084j8n73khnsa60g8m-chicken-4.13.0/bin/csi' -bnq -setu...
```
## Additional context

nixpkgs master

## Metadata

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373347
