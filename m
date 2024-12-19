From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.ucrtAarch64.zlib
Date: Thu, 19 Dec 2024 04:58:59 +0000
Message-ID: <366427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366427
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix build "nixpkgs#pkgsCross.ucrtAarch64.zlib"

## Build log

Build Log
```
       last 25 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/n22iqgfwr3jr08f9hl4140y3sqmrzf2z-zlib-1.3.1.tar.gz
       > source root is zlib-1.3.1
       > setting SOURCE_DATE_EPOCH to timestamp 1705948357 of file zlib-1.3.1/zutil.h
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: buildPhase
       > build flags: -j32 SHELL=/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash PREFIX=aarch64-w64-mingw32- -f win32/Makefile.gcc SHARED_MODE=1
       > aarch64-w64-mingw32-gcc  -O3 -Wall -c -o adler32.o adler32.c
       > aarch64-w64-mingw32-gcc  -O3 -Wall -c -o compress.o compress.c
       > aarch64-w64-mingw32-gcc  -O3 -Wall -c -o crc32.o crc32.c
       > aarch64-w64-mingw32-gcc  -O3 -Wall -c -o deflate.o deflate.c
       > /nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: aarch64-w64-mingw32-gcc: command not found
       > aarch64-w64-mingw32-gcc  -O3 -Wall -c -o gzclose.o gzclose.c
       > /nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: aarch64-w64-mingw32-gcc: command not found
       > make: *** [win32/Makefile.gcc:80: adler32.o] Error 127
       > make: *** Waiting for unfinished jobs....
       > make: *** [win32/Makefile.gcc:80: compress.o] Error 127
       > /nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: aarch64-w64-mingw32-gcc: command not found
       > /nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: aarch64-w64-mingw32-gcc: command not found
       > make: *** [win32/Makefile.gcc:80: crc32.o] Error 127
       > make: *** [win32/Makefile.gcc:80: deflate.o] Error 127
       > /nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: line 1: aarch64-w64-mingw32-gcc: command not found
       > make: *** [win32/Makefile.gcc:80: gzclose.o] Error 127
       For full logs, run 'nix log /nix/store/py1n91rixi20vgzrx89ykp47b3a3pzdy-zlib-aarch64-w64-mingw32-1.3.1.drv'.
```
## Additional context

The cause of the problem is relatively straightforward and obvious. Zlib currently only supports building on Window with Borland, GCC, and MSVC. The zlib build has the following conditional in it:
```
    ++ lib.optionals stdenv.hostPlatform.isMinGW [
      "-f"
      "win32/Makefile.gcc"
    ]
```
which calls the zlib build file for Windows. This has hard-coded into it that it leverages `CC = $(PREFIX)gcc`.

## Metadata

Tested at commit 1b5f3af7041f

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366427
