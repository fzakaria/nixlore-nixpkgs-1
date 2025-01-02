From: "misumisumi" <misumisumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chntpw: patch to build with gcc14
Date: Thu, 02 Jan 2025 08:03:36 +0000
Message-ID: <370154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370154
X-GitHub-Login: misumisumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

chntpw fails to build on gcc14 as follows.
There is a patch available for this on ubuntu that fixes it.
```
gcc -c -DUSEOPENSSL -g -I. -Wall libsam.c
libsam.c: In function 'sam_put_grp_members_sid':
libsam.c:514:28: error: passing argument 1 of 'hexdump' from incompatible pointer type [-Wincompatible-pointer-types]
  514 |      if (gverbose) hexdump(&c->data, 0, c->len, 1);
      |                            ^~~~~~~~
      |                            |
      |                            int *
In file included from libsam.c:47:
ntreg.h:394:20: note: expected 'char *' but argument is of type 'int *'
  394 | void hexdump(char *hbuf, int start, int stop, int ascii);
      |              ~~~~~~^~~~
libsam.c:531:56: warning: format '%x' expects argument of type 'unsigned int', but argument 4 has type 'void *' [-Wformat=]
  531 |       if (gverbose) printf("  copying : %d len %x, at %x\n",i,sarray[i].len, sidptr);
      |                                                       ~^                     ~~~~~~
      |                                                        |                     |
      |                                                        unsigned int          void *
      |                                                       %p
libsam.c:542:27: error: passing argument 1 of 'hexdump' from incompatible pointer type [-Wincompatible-pointer-types]
  542 |     if (gverbose) hexdump(&c->data, 0, c->len, 1);
      |                           ^~~~~~~~
      |                           |
      |                           int *
ntreg.h:394:20: note: expected 'char *' but argument is of type 'int *'
  394 | void hexdump(char *hbuf, int start, int stop, int ascii);
      |              ~~~~~~^~~~
make: *** [Makefile:55: libsam.o] Error 1
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] No release notes: Change is minor.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/370154
base-commit: 52d9f693941a15687549d05215450cefa4fc3a03
