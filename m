From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hwinfo on raspberry pi 4 (due to libx86emu-3.5)
Date: Sun, 05 Jan 2025 17:06:22 +0000
Message-ID: <371187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371187
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build hwinfo on a raspberry pi 4

## Build log

Build Log
```
building the system configuration...
error: builder for '/nix/store/cr4mh74d531pvad7fflb45w7qh0drcm4-libx86emu-3.5.drv' failed with exit code 2;
       last 25 log lines:
       >   619 |   return inw(addr);
       >       |          ^~~
       >       |          ins
       > mem.c: In function 'vm_i_dword':
       > mem.c:657:10: error: implicit declaration of function 'inl'; did you mean 'ins'? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
       >   657 |   return inl(addr);
       >       |          ^~~
       >       |          ins
       > mem.c: In function 'vm_o_byte':
       > mem.c:676:5: error: implicit declaration of function 'outb'; did you mean 'outs'? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
       >   676 |     outb(val, addr);
       >       |     ^~~~
       >       |     outs
       > mem.c: In function 'vm_o_word':
       > mem.c:711:3: error: implicit declaration of function 'outw'; did you mean 'outs'? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
       >   711 |   outw(val, addr);
       >       |   ^~~~
       >       |   outs
       > mem.c: In function 'vm_o_dword':
       > mem.c:748:3: error: implicit declaration of function 'outl'; did you mean 'outs'? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
       >   748 |   outl(val, addr);
       >       |   ^~~~
       >       |   outs
       > make: *** [Makefile:30: mem.o] Error 1
       > make: *** Waiting for unfinished jobs....
       For full logs, run 'nix log /nix/store/cr4mh74d531pvad7fflb45w7qh0drcm4-libx86emu-3.5.drv'.
error: 1 dependencies of derivation '/nix/store/als8d204d0x5yz21ir9sxs49b31jggdn-hwinfo-23.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f5xr1v3jgrgdbigc23lij47ki88p1m17-system-path.drv' failed to build
```
## Additional context

## Metadata

## Notify maintainers

@bobvanderlinden

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371187
