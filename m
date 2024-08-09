From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.mingwW64.bash
Date: Fri, 09 Aug 2024 01:38:06 +0000
Message-ID: <333338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333338
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *pkgsCross.mingwW64.bash*

### Build log
```
 > sig.h:135:44: error: unknown type name 'sigset_t'; did you mean '_sigset_t'?
       >   135 | extern int unblock_trapped_signals PARAMS((sigset_t *));
       >       |                                            ^~~~~~~~
       > ./include/stdc.h:33:28: note: in definition of macro 'PARAMS'
       >    33 | #    define PARAMS(protos) protos
       >       |                            ^~~~~~
       > make: *** [Makefile:106: array.o] Error 1
       > make: *** [Makefile:106: assoc.o] Error 1
       > gcc  -g -DCROSS_COMPILING -o mkbuiltins.exe mkbuiltins.o
       > make[1]: Leaving directory '/build/bash-5.2/builtins'
       For full logs, run 'nix log /nix/store/bz50iiyxmzib1j5nhzj0bf5l3f12ydw3-bash-x86_64-w64-mingw32-5.2p26.drv'.
```
### Additional context

This is needed to cross compile glib for windows, which is needed to compile cosmic-files for windows.
Note that both glib and bash work fine with mingw outside of nix, see msys2 for example.
[See *here* for the patches msys2 uses](https://github.com/msys2/MSYS2-packages/blob/master/bash).

### Notify maintainers

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333338
