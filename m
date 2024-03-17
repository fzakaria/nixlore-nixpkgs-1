From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/72] freebsd: fix additional merge conflicts
Date: Sun, 17 Mar 2024 07:48:37 +0000
Message-ID: <296581.patch.1eff7defbd5e@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/1eff7defbd5e5ce348e84da6cfb024797597e7b1
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bash: fix freebsd build
---
 pkgs/os-specific/bsd/freebsd/pkgs/bin.nix              | 4 ++--
 pkgs/os-specific/bsd/freebsd/pkgs/libncurses-tinfo.nix | 3 +--
 pkgs/os-specific/bsd/freebsd/pkgs/libncurses.nix       | 6 +++---
 pkgs/os-specific/bsd/freebsd/pkgs/localedef.nix        | 4 +---
 pkgs/os-specific/bsd/freebsd/pkgs/locales.nix          | 6 ++----
 pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix     | 8 ++++----
 pkgs/tools/misc/coreutils/default.nix                  | 5 ++++-
 7 files changed, 17 insertions(+), 19 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/bin.nix b/pkgs/os-specific/bsd/freebsd/pkgs/bin.nix
index cf8f687efc88..df5d95a0d9d0 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/bin.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/bin.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, pkgsBuildBuild, libjail, libmd, libnetbsd, libcapsicum, libcasper, libelf, libxo, libncurses-tinfo, libedit, lib, stdenv, bsdSetupHook, freebsdSetupHook, bmakeMinimal, install, tsort, lorder, mandoc, groff, yacc, gencat }:
+{ mkDerivation, pkgsBuildBuild, libjail, libmd, libnetbsd, libcapsicum, libcasper, libelf, libxo, libncurses-tinfo, libedit, lib, stdenv, bsdSetupHook, freebsdSetupHook, makeMinimal, install, tsort, lorder, mandoc, groff, yacc, gencat }:
 mkDerivation {
   pname = "bins";
   path = "bin";
@@ -6,7 +6,7 @@ mkDerivation {
   buildInputs = [libjail libmd libnetbsd libcapsicum libcasper libelf libxo libncurses-tinfo libedit];
   nativeBuildInputs = [
     bsdSetupHook freebsdSetupHook
-    bmakeMinimal
+    makeMinimal
     install tsort lorder mandoc groff
 
     yacc
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libncurses-tinfo.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libncurses-tinfo.nix
index 16b8ab9b16e1..3e9942e24491 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libncurses-tinfo.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libncurses-tinfo.nix
@@ -1,8 +1,7 @@
-{ mkDerivation, pkgsBuildBuild, patchesRoot }:
+{ mkDerivation, pkgsBuildBuild }:
 mkDerivation {
   path = "lib/ncurses/tinfo";
   extraPaths = ["lib/ncurses" "contrib/ncurses" "lib/Makefile.inc"];
-  patches = /${patchesRoot}/tinfo-host-cc.patch;
   CC_HOST = "${pkgsBuildBuild.stdenv.cc}/bin/cc";
   MK_TESTS = "no";
   preBuild = ''
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libncurses.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libncurses.nix
index cb0d4bdfc66e..a587b7f23f77 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libncurses.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libncurses.nix
@@ -1,12 +1,12 @@
-{ lib, hostVersion, mkDerivation, libncurses-tinfo, ...}:
+{ lib, versionInfo, mkDerivation, libncurses-tinfo, ...}:
 mkDerivation {
   path = "lib/ncurses/ncurses";
   extraPaths = ["lib/ncurses" "contrib/ncurses" "lib/Makefile.inc"];
   MK_TESTS = "no";
-  preBuild = lib.optionalString (hostVersion != "13.2") ''
+  preBuild = lib.optionalString (versionInfo.major == 14) ''
     make -C ../tinfo $makeFlags curses.h ncurses_dll.h ncurses_def.h
   '';
-  buildInputs = lib.optionals (hostVersion != "13.2") [libncurses-tinfo];
+  buildInputs = lib.optionals (versionInfo.major == 14) [libncurses-tinfo];
 
   # some packages depend on libncursesw.so.8
   postInstall = ''
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/localedef.nix b/pkgs/os-specific/bsd/freebsd/pkgs/localedef.nix
index 053ee943f8a4..f8263528c549 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/localedef.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/localedef.nix
@@ -1,4 +1,4 @@
-{ patchesRoot, mkDerivation, lib, stdenv, compat, bsdSetupHook, byacc, freebsdSetupHook, makeMinimal, install }:
+{ mkDerivation, lib, stdenv, compat, bsdSetupHook, byacc, freebsdSetupHook, makeMinimal, install }:
 mkDerivation ({
   path = "usr.bin/localedef";
 
@@ -23,8 +23,6 @@ mkDerivation ({
     export NIX_LDFLAGS="$NIX_LDFLAGS -L${compat}/lib"
   '';
 
-  patches = lib.optionals (!stdenv.hostPlatform.isFreeBSD) [ /${patchesRoot}/localedef.patch ];
-
   MK_TESTS = "no";
 } // lib.optionalAttrs (!stdenv.hostPlatform.isFreeBSD) {
   BOOTSTRAPPING = 1;
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/locales.nix b/pkgs/os-specific/bsd/freebsd/pkgs/locales.nix
index 2f6c32b2e54e..19e456c22150 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/locales.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/locales.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, lib, hostVersion, symlinkJoin, bsdSetupHook, freebsdSetupHook, bmakeMinimal, install, tsort, lorder, mandoc, groff, localedef,
+{ mkDerivation, lib, symlinkJoin, bsdSetupHook, freebsdSetupHook, makeMinimal, install, tsort, lorder, mandoc, groff, localedef,
 allLocales ? true, locales ? [ "en_US.UTF-8" ] }:
 let
   build = name: needsLocaledef: mkDerivation {
@@ -7,7 +7,7 @@ let
     extraPaths = lib.optional needsLocaledef "tools/tools/locale/etc/final-maps" ;
     nativeBuildInputs = [
       bsdSetupHook freebsdSetupHook
-      bmakeMinimal
+      makeMinimal
       install tsort lorder mandoc groff
     ] ++ lib.optional needsLocaledef localedef;
   };
@@ -26,7 +26,5 @@ let
 in
 symlinkJoin {
   name = "freebsd-locales";
-  version = hostVersion;
-
   paths = lib.mapAttrsToList build directories;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
index be195b3bc6fa..10823e6b37fe 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
@@ -128,15 +128,15 @@ lib.makeOverridable (
           splitPatch =
             patchFile:
             let
+              allLines' = lib.strings.splitString "\n" (builtins.readFile patchFile);
+              allLines = builtins.filter (line: !((lib.strings.hasPrefix "diff --git" line) || (lib.strings.hasPrefix "index " line))) allLines';
               foldFunc =
                 a: b:
-                if (lib.strings.hasPrefix "--- " b) then
+                if ((lib.strings.hasPrefix "--- " b) || (lib.strings.hasPrefix "diff --git " b)) then
                   (a ++ [ [ b ] ])
                 else
                   ((lib.lists.init a) ++ (lib.lists.singleton ((lib.lists.last a) ++ [ b ])));
-              partitionedPatches' = lib.lists.foldl foldFunc [ [ ] ] (
-                lib.strings.splitString "\n" (builtins.readFile patchFile)
-              );
+              partitionedPatches' = lib.lists.foldl foldFunc [ [ ] ] allLines;
               partitionedPatches =
                 if (builtins.length partitionedPatches' > 1) then
                   (lib.lists.drop 1 partitionedPatches')
diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
index 029d15459696..6bda6aac48c5 100644
--- a/pkgs/tools/misc/coreutils/default.nix
+++ b/pkgs/tools/misc/coreutils/default.nix
@@ -138,7 +138,10 @@ stdenv.mkDerivation rec {
     # the boot time is set to the epoch because the system has no RTC. We
     # explicitly enable it for cases where it can't be detected automatically,
     # such as when cross-compiling.
-    ++ optional stdenv.hostPlatform.isLinux "gl_cv_have_proc_uptime=yes";
+    ++ optional stdenv.hostPlatform.isLinux "gl_cv_have_proc_uptime=yes"
+    # this function exists in libc but is not provided by any header, leading
+    # to its detection at configure flag and failure at build time, I think
+    ++ optional stdenv.hostPlatform.isFreeBSD "ac_cv_func_random_r=no";
 
   # The tests are known broken on Cygwin
   # (http://article.gmane.org/gmane.comp.gnu.core-utils.bugs/19025),
