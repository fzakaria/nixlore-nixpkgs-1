From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/72] freebsd/by-name: cleanup - remove ... from package arguments
Date: Sun, 17 Mar 2024 07:48:14 +0000
Message-ID: <296581.patch.c4c830967bda@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/c4c830967bda7f16e529f754fbdd155589b57918
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/by-name/bin.nix               | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/bmakeMinimal.nix      | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/cp.nix                | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/csu.nix               | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/gencat.nix            | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/include.nix           | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/install.nix           | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/ldd.nix               | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/libc.nix              | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/libcapsicum.nix       | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/libcasper.nix         | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/libdevstat.nix        | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/libedit.nix           | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/libelf.nix            | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/libjail.nix           | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/libkvm.nix            | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/libmd.nix             | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/libncurses-tinfo.nix  | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/libnetbsd.nix         | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/libnv.nix             | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/libutil.nix           | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/libxo.nix             | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/localedef.nix         | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/locales.nix           | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/lorder.nix            | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/mkDerivation.nix      | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/mkcsmapper.nix        | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/mkesdb.nix            | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/mtree.nix             | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/rpcgen.nix            | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/tsort.nix             | 2 +-
 pkgs/os-specific/bsd/freebsd/by-name/xinstallBootstrap.nix | 2 +-
 32 files changed, 32 insertions(+), 32 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/by-name/bin.nix b/pkgs/os-specific/bsd/freebsd/by-name/bin.nix
index 8d7f93b392eb..689b4906ca20 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/bin.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/bin.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, pkgsBuildBuild, buildPackages, buildFreebsd, libjail, libmd, libnetbsd, libcapsicum, libcasper, libelf, libxo, libncurses-tinfo, libedit, libkvm, lib, stdenv, ...}:
+{ mkDerivation, pkgsBuildBuild, buildPackages, buildFreebsd, libjail, libmd, libnetbsd, libcapsicum, libcasper, libelf, libxo, libncurses-tinfo, libedit, libkvm, lib, stdenv }:
 mkDerivation {
   pname = "bins";
   path = "bin";
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/bmakeMinimal.nix b/pkgs/os-specific/bsd/freebsd/by-name/bmakeMinimal.nix
index b5821d941635..cd0916e881a4 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/bmakeMinimal.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/bmakeMinimal.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, mkDerivation, bsdSetupHook, freebsdSetupHook, patchesRoot, hostVersion, ... }:
+{ lib, stdenv, mkDerivation, bsdSetupHook, freebsdSetupHook, patchesRoot, hostVersion }:
 mkDerivation {
   path = "contrib/bmake";
   extraPaths = [ "share/mk" ]
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/cp.nix b/pkgs/os-specific/bsd/freebsd/by-name/cp.nix
index 5cac88219c51..59b25c87cd66 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/cp.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/cp.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, ...}:
+{ mkDerivation }:
 mkDerivation {
   path = "bin/cp";
 
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/csu.nix b/pkgs/os-specific/bsd/freebsd/by-name/csu.nix
index fd1c7e5aa096..a3bbd9a6ec20 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/csu.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/csu.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, buildPackages, buildFreebsd, include, lib, ... }:
+{ mkDerivation, buildPackages, buildFreebsd, include, lib }:
 mkDerivation {
   isStatic = true;
   path = "lib/csu";
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/gencat.nix b/pkgs/os-specific/bsd/freebsd/by-name/gencat.nix
index 4301a46f5304..7738109552d4 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/gencat.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/gencat.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, ...}:
+{ mkDerivation }:
 mkDerivation {
   path = "usr.bin/gencat";
 }
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/include.nix b/pkgs/os-specific/bsd/freebsd/by-name/include.nix
index 1785035139bf..6902ab65f180 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/include.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/include.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, buildPackages, buildFreebsd, lib, hostVersion, patchesRoot, ... }:
+{ mkDerivation, buildPackages, buildFreebsd, lib, hostVersion, patchesRoot }:
 mkDerivation {
   isStatic = true;
   inherit hostVersion;
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/install.nix b/pkgs/os-specific/bsd/freebsd/by-name/install.nix
index db321df9f53b..28b0448d3d1a 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/install.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/install.nix
@@ -1,4 +1,4 @@
-{ install-wrapper, mkDerivation, mtree, buildPackages, buildFreebsd, compatIfNeeded, lib, stdenv, libmd, libnetbsd, ... }:
+{ install-wrapper, mkDerivation, mtree, buildPackages, buildFreebsd, compatIfNeeded, lib, stdenv, libmd, libnetbsd }:
 let binstall = buildPackages.writeShellScript "binstall" (install-wrapper + ''
   @out@/bin/xinstall "''${args[@]}"
 ''); in mkDerivation {
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/ldd.nix b/pkgs/os-specific/bsd/freebsd/by-name/ldd.nix
index d86dbfa20f52..46038a8bacab 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/ldd.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/ldd.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, mkDerivation, libelf, ... }:
+{ lib, stdenv, mkDerivation, libelf }:
 mkDerivation ({
   path = "usr.bin/ldd";
   extraPaths = ["libexec/rtld-elf" "contrib/elftoolchain/libelf"];
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libc.nix b/pkgs/os-specific/bsd/freebsd/by-name/libc.nix
index 2b96632bbb35..13459de7531b 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/libc.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libc.nix
@@ -1,4 +1,4 @@
-{ stdenv, mkDerivation, csu, include, buildPackages, buildFreebsd, lib, hostVersion, patchesRoot, ... }:
+{ stdenv, mkDerivation, csu, include, buildPackages, buildFreebsd, lib, hostVersion, patchesRoot }:
 mkDerivation {
   isStatic = true;
   pname = "libc";
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libcapsicum.nix b/pkgs/os-specific/bsd/freebsd/by-name/libcapsicum.nix
index a1b7e5f76054..de0ec3a23981 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/libcapsicum.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libcapsicum.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, ...}:
+{ mkDerivation }:
 mkDerivation {
   path = "lib/libcapsicum";
 }
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libcasper.nix b/pkgs/os-specific/bsd/freebsd/by-name/libcasper.nix
index f6b085306229..edeb0fc0c729 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/libcasper.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libcasper.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, mkDerivation, libnv, ...}:
+{ lib, stdenv, mkDerivation, libnv }:
 mkDerivation {
   path = "lib/libcasper/libcasper";
   extraPaths = ["lib/Makefile.inc" "lib/libcasper"];
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libdevstat.nix b/pkgs/os-specific/bsd/freebsd/by-name/libdevstat.nix
index 0345e3252c50..ef4a953f14ed 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/libdevstat.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libdevstat.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, lib, stdenv, libkvm, ...}:
+{ mkDerivation, lib, stdenv, libkvm }:
 mkDerivation {
   path = "lib/libdevstat";
   extraPaths = [];
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libedit.nix b/pkgs/os-specific/bsd/freebsd/by-name/libedit.nix
index 6a92d4c5ce0d..2077fde9eef8 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/libedit.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libedit.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, libncurses-tinfo, lib, stdenv, ...}:
+{ mkDerivation, libncurses-tinfo, lib, stdenv }:
 mkDerivation {
   path = "lib/libedit";
   extraPaths = ["contrib/libedit"];
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libelf.nix b/pkgs/os-specific/bsd/freebsd/by-name/libelf.nix
index aa34b312c443..f4fd92009d8c 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/libelf.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libelf.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, lib, bsdSetupHook, freebsdSetupHook, stdenv, buildFreebsd, buildPackages, ...}:
+{ mkDerivation, lib, bsdSetupHook, freebsdSetupHook, stdenv, buildFreebsd, buildPackages }:
 mkDerivation {
   path = "lib/libelf";
   extraPaths = ["lib/libc" "contrib/elftoolchain" "sys/sys/elf32.h" "sys/sys/elf64.h" "sys/sys/elf_common.h"];
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libjail.nix b/pkgs/os-specific/bsd/freebsd/by-name/libjail.nix
index d9e4fdde7eba..3d60cf4d098c 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/libjail.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libjail.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, lib, stdenv, ...}:
+{ mkDerivation, lib, stdenv }:
 mkDerivation {
   path = "lib/libjail";
   MK_TESTS = "no";
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libkvm.nix b/pkgs/os-specific/bsd/freebsd/by-name/libkvm.nix
index 135a2fa3bfc5..92359ddf4706 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/libkvm.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libkvm.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, stdenv, lib, libelf, ...}:
+{ mkDerivation, stdenv, lib, libelf }:
 mkDerivation {
   path = "lib/libkvm";
   extraPaths = ["sys"];
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libmd.nix b/pkgs/os-specific/bsd/freebsd/by-name/libmd.nix
index 6c739ad304fd..8cd261151a42 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/libmd.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libmd.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, mkDerivation, freebsdSetupHook, bsdSetupHook, buildFreebsd, ...}:
+{ lib, stdenv, mkDerivation, freebsdSetupHook, bsdSetupHook, buildFreebsd }:
 mkDerivation {
   path = "lib/libmd";
   extraPaths = ["sys/sys/md5.h" "sys/crypto/sha2" "sys/crypto/skein"];
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libncurses-tinfo.nix b/pkgs/os-specific/bsd/freebsd/by-name/libncurses-tinfo.nix
index 27ee3b7f6ae8..07882454d189 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/libncurses-tinfo.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libncurses-tinfo.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, pkgsBuildBuild, patchesRoot, ...}:
+{ mkDerivation, pkgsBuildBuild, patchesRoot }:
 mkDerivation {
   path = "lib/ncurses/tinfo";
   extraPaths = ["lib/ncurses" "contrib/ncurses" "lib/Makefile.inc"];
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libnetbsd.nix b/pkgs/os-specific/bsd/freebsd/by-name/libnetbsd.nix
index 224c0e86df37..d2aa1385bbb6 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/libnetbsd.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libnetbsd.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, buildPackages, buildFreebsd, stdenv, lib, patchesRoot, ... }:
+{ mkDerivation, buildPackages, buildFreebsd, stdenv, lib, patchesRoot }:
 mkDerivation {
   path = "lib/libnetbsd";
   nativeBuildInputs = [
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libnv.nix b/pkgs/os-specific/bsd/freebsd/by-name/libnv.nix
index aa7644b1bd58..7c2929bee465 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/libnv.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libnv.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, stdenv, lib, compatIfNeeded, ...}:
+{ mkDerivation, stdenv, lib, compatIfNeeded }:
 mkDerivation {
   path = "lib/libnv";
   extraPaths = ["sys/contrib/libnv" "sys/sys"];
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libutil.nix b/pkgs/os-specific/bsd/freebsd/by-name/libutil.nix
index 232ba044a56d..c420d0daf852 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/libutil.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libutil.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, lib, stdenv, ...}:
+{ mkDerivation, lib, stdenv }:
 mkDerivation {
   path = "lib/libutil";
   extraPaths = ["lib/libc/gen"];
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libxo.nix b/pkgs/os-specific/bsd/freebsd/by-name/libxo.nix
index 7bf0f848de9b..749fffa75376 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/libxo.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libxo.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, ...}:
+{ mkDerivation }:
 mkDerivation {
   path = "lib/libxo";
   extraPaths = ["contrib/libxo"];
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/localedef.nix b/pkgs/os-specific/bsd/freebsd/by-name/localedef.nix
index 65666bac5258..86bdf51f92a6 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/localedef.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/localedef.nix
@@ -1,4 +1,4 @@
-{ patchesRoot, mkDerivation, buildPackages, buildFreebsd, lib, stdenv, compat, ... }:
+{ patchesRoot, mkDerivation, buildPackages, buildFreebsd, lib, stdenv, compat }:
 mkDerivation ({
   path = "usr.bin/localedef";
 
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/locales.nix b/pkgs/os-specific/bsd/freebsd/by-name/locales.nix
index d7d4323e1add..c06bc84cd5ce 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/locales.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/locales.nix
@@ -1,5 +1,5 @@
 { mkDerivation, lib, hostVersion, buildFreebsd, buildPackages, symlinkJoin,
-allLocales ? true, locales ? [ "en_US.UTF-8" ], ... }:
+allLocales ? true, locales ? [ "en_US.UTF-8" ] }:
 let
   build = name: needsLocaledef: mkDerivation {
     path = "share/${name}";
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/lorder.nix b/pkgs/os-specific/bsd/freebsd/by-name/lorder.nix
index 30724b493b21..145c3ca33ba9 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/lorder.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/lorder.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, freebsdSetupHook, buildPackages, buildFreebsd, ... }:
+{ mkDerivation, freebsdSetupHook, buildPackages, buildFreebsd }:
 mkDerivation {
   path = "usr.bin/lorder";
   noCC = true;
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/mkDerivation.nix b/pkgs/os-specific/bsd/freebsd/by-name/mkDerivation.nix
index ef3c83515053..bf3c6666d945 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/mkDerivation.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/mkDerivation.nix
@@ -1,4 +1,4 @@
-{ lib, crossLibcStdenv, stdenv, hostVersion, buildPackages, buildFreebsd, hostArchBsd, compatIfNeeded, filterSource, ... }:
+{ lib, crossLibcStdenv, stdenv, hostVersion, buildPackages, buildFreebsd, hostArchBsd, compatIfNeeded, filterSource }:
 lib.makeOverridable (attrs: let
   # the use of crossLibcStdenv in the isStatic case is kind of a misnomer but I think it works
   stdenv' = if (attrs.isStatic or false) then crossLibcStdenv else stdenv;
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/mkcsmapper.nix b/pkgs/os-specific/bsd/freebsd/by-name/mkcsmapper.nix
index fd182a6a10c2..6bae9268d68f 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/mkcsmapper.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/mkcsmapper.nix
@@ -1,4 +1,4 @@
-{ stdenv, mkDerivation, buildPackages, buildFreebsd, ... }:
+{ stdenv, mkDerivation, buildPackages, buildFreebsd }:
 mkDerivation {
   path = "usr.bin/mkcsmapper";
 
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/mkesdb.nix b/pkgs/os-specific/bsd/freebsd/by-name/mkesdb.nix
index 72227afccf9c..1ff808f06fc5 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/mkesdb.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/mkesdb.nix
@@ -1,4 +1,4 @@
-{ stdenv, mkDerivation, buildPackages, buildFreebsd, ... }:
+{ stdenv, mkDerivation, buildPackages, buildFreebsd }:
 mkDerivation {
   path = "usr.bin/mkesdb";
 
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/mtree.nix b/pkgs/os-specific/bsd/freebsd/by-name/mtree.nix
index bfbc7c43b0e0..3aa6a15bf889 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/mtree.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/mtree.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, patchesRoot, libnetbsd, libmd, compatIfNeeded, compatIsNeeded, lib, libutil, stdenv, ... }:
+{ mkDerivation, patchesRoot, libnetbsd, libmd, compatIfNeeded, compatIsNeeded, lib, libutil, stdenv }:
 mkDerivation {
   path = "contrib/mtree";
   extraPaths = [ "contrib/mknod" ];
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/rpcgen.nix b/pkgs/os-specific/bsd/freebsd/by-name/rpcgen.nix
index 1991cd58d662..58fa1744fed5 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/rpcgen.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/rpcgen.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, lib, stdenv, patchesRoot, ... }:
+{ mkDerivation, lib, stdenv, patchesRoot }:
 mkDerivation {
   path = "usr.bin/rpcgen";
   patches = lib.optionals (stdenv.hostPlatform.libc == "glibc") [
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/tsort.nix b/pkgs/os-specific/bsd/freebsd/by-name/tsort.nix
index cc1ae97e345d..ea7624b9e661 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/tsort.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/tsort.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, buildPackages, buildFreebsd, lib, hostVersion, ... }:
+{ mkDerivation, buildPackages, buildFreebsd, lib, hostVersion }:
 mkDerivation {
   path = "usr.bin/tsort";
   extraPaths = [];
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/xinstallBootstrap.nix b/pkgs/os-specific/bsd/freebsd/by-name/xinstallBootstrap.nix
index 07f02e849e59..2202e228f1eb 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/xinstallBootstrap.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/xinstallBootstrap.nix
@@ -1,4 +1,4 @@
-{ install-wrapper, mkDerivation, patchesRoot, buildPackages, buildFreebsd, compatIfNeeded, libmd, ... }:
+{ install-wrapper, mkDerivation, patchesRoot, buildPackages, buildFreebsd, compatIfNeeded, libmd }:
 let
   binstall = buildPackages.writeShellScript "binstall" (install-wrapper + ''@out@/bin/xinstall "''${args[@]}"'');
 in mkDerivation {
