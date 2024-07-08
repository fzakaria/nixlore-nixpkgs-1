From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: fix broken darwin build
Date: Mon, 08 Jul 2024 20:14:05 +0000
Message-ID: <325615.c2215178880@nixpkgs.nixlore.dev>
In-Reply-To: <325615@nixpkgs.nixlore.dev>
References: <325615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325615#issuecomment-2215178880
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hmm, not sure what went wrong that all packages didn't build for you; my results posted just above.

Transient errors when pulling a lot of new dependencies. Just running build over and over lol

> Could you post the build log for the failure you're seeing on `rocksdb` please? 🙏

The failure I saw on rocksdb was related to patching from what I could see. I think it makes sense to hide the patch behind a flag only when enableLiburing is true if that cmake file isn't available when false.

rocksdb-6.23.3
```bash
> Running phase: unpackPhase
       > unpacking source archive /nix/store/8cc1vy88103bvr0655z8ci4hmydp2rmg-source
       > calling 'unpackCmd' function hook '_defaultUnpack' /nix/store/8cc1vy88103bvr0655z8ci4hmydp2rmg-source
       > source root is source
       > calling 'postUnpack' function hook '_updateSourceDateEpochFromSourceRoot'
       > Running phase: patchPhase
       > applying patch /nix/store/scbkvjff77qsldmsx6p4b8fwkggs4xkz-fix-findliburing.patch
       > can't find file to patch at input line 18
       > Perhaps you used the wrong -p or --strip option?
       > The text leading up to this was:
       > --------------------------
       > |From 23432b7958ecea64b49ba680767ea5dc696768c9 Mon Sep 17 00:00:00 2001
       > |From: Benjamin Lee <benjamin@computer.surgery>
       > |Date: Sun, 26 May 2024 17:17:01 -0700
       > |Subject: [PATCH] fix findliburing
       > |
       > |`find_package(... NAMES lib*)` is basically always wrong. The previous
       > |code was just hardcoding the static library path to work around the fact
       > |that this doesn't work. This breaks the build when only dynamic liburing
       > |builds are available.
       > |---
       > | cmake/modules/Finduring.cmake | 2 +-
       > | 1 file changed, 1 insertion(+), 1 deletion(-)
       > |
       > |diff --git a/cmake/modules/Finduring.cmake b/cmake/modules/Finduring.cmake
       > |index 8cb14cb27..87f2df474 100644
       > |--- a/cmake/modules/Finduring.cmake
       > |+++ b/cmake/modules/Finduring.cmake
       > --------------------------
       > File to patch:
       > Skip this patch? [y]
       > Skipping patch.
       > 1 out of 1 hunk ignored
       For full logs, run 'nix log /nix/store/3shkgdijp46rpz8hpfifg49vhgs0pwa3-rocksdb-6.23.3.drv'
```
rocksdb-haskell-1.0.1
```bash
[6 of 6] Compiling Database.RocksDB ( src/Database/RocksDB.hs, dist/build/Database/RocksDB.p_o )
       > Preprocessing test suite 'rocksdb-tests' for rocksdb-haskell-1.0.1..
       > Building test suite 'rocksdb-tests' for rocksdb-haskell-1.0.1..
       > [1 of 1] Compiling Main             ( tests/tests.hs, dist/build/rocksdb-tests/rocksdb-tests-tmp/Main.o )
       > [2 of 2] Linking dist/build/rocksdb-tests/rocksdb-tests
       > Undefined symbols for architecture arm64:
       >   "_rocksdb_filterpolicy_create", referenced from:
       >       _Lc3m2_info in libHSrocksdb-haskell-1.0.1-AbcJKFUcIoyFWwKkg842vv.a(C.o)
       >       _LcbMX_info in libHSrocksdb-haskell-1.0.1-AbcJKFUcIoyFWwKkg842vv.a(Internal.o)
       > ld: symbol(s) not found for architecture arm64
       > clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
       > ghc-9.6.5: `cc' failed in phase `Linker'. (Exit code: 1)
```
