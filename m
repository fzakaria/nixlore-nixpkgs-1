From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlite: 3.48.0 -> 3.50.1
Date: Mon, 05 May 2025 10:39:07 +0000
Message-ID: <398702.c2850588849@nixpkgs.nixlore.dev>
In-Reply-To: <398702@nixpkgs.nixlore.dev>
References: <398702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398702#issuecomment-2850588849
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.sqlite.org/forum/forumpost/a76325c3185b351e7d33468294cdbe928f040836d62d252f58ee73f7c54a49ad says `3.49.2` will fix `--enable-static`.

Meanwhile you might want to fix cross-compilation builds like:

```
$ nix build github:NixOS/nixpkgs/pull/398702/head#pkgsCross.riscv64.sqlite
error: builder for '/nix/store/n59x73pmbvcmbxf1si811jf48rjc5qhj-sqlite-riscv64-unknown-linux-gnu-3.49.1.drv' failed with exit code 1;
       last 14 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/3inhnvnzbsxxcgnrqhsmzwgjx7hnbzml-sqlite-autoconf-3490100.tar.gz
       > source root is sqlite-autoconf-3490100
       > setting SOURCE_DATE_EPOCH to timestamp 1739887791 of file "sqlite-autoconf-3490100/tea/win/targets.vc"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > patching script interpreter paths in configure
       > configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/sh"
       > patching script interpreter paths in ./configure
       > configure flags: --prefix=/nix/store/fh4x4201yz5v75z3fyfq7v7i627pqlmj-sqlite-riscv64-unknown-linux-gnu-3.49.1 --bindir=\$\(bin\)/bin --includedir=\$\(dev\)/include --libdir=\$\(out\)/lib --disable-readline --build=x86_64-unknown-linux-gnu --host=riscv64-unknown-linux-gnu
       > No installed jimsh or tclsh, building local bootstrap jimsh0
       > No working C compiler found. Tried cc and gcc.
       For full logs, run:
         nix log /nix/store/n59x73pmbvcmbxf1si811jf48rjc5qhj-sqlite-riscv64-unknown-linux-gnu-3.49.1.drv
```

This should be enough:

```diff
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -19,6 +19,7 @@
   interactive ? false,

   gitUpdater,
+  buildPackages,
 }:

 let
@@ -61,6 +57,10 @@ stdenv.mkDerivation rec {
   ];
   separateDebugInfo = stdenv.hostPlatform.isLinux;

+  depsBuildBuild = [
+    buildPackages.stdenv.cc
+  ];
+
   nativeBuildInputs = [
     updateAutotoolsGnuConfigScriptsHook
     unzip
```
