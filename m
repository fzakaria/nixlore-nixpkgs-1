From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] freebsd: improve overridability of entire package set
Date: Sun, 25 Aug 2024 21:13:26 +0000
Message-ID: <337340.patch.c565ccd3264f@nixpkgs.nixlore.dev>
In-Reply-To: <337340@nixpkgs.nixlore.dev>
References: <337340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337340/commits/c565ccd3264ff3ca59d7d43515af0f8415f729bf
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove duplicated patches directory attribute
- make several version number checks >= or <= instead of ==
- add kernel derivation parameters to adjust build config
---
 pkgs/os-specific/bsd/freebsd/package-set.nix  |  1 -
 .../bsd/freebsd/pkgs/compat/package.nix       |  4 +-
 pkgs/os-specific/bsd/freebsd/pkgs/csu.nix     |  2 +-
 .../bsd/freebsd/pkgs/libc/package.nix         |  2 +-
 .../bsd/freebsd/pkgs/libncurses.nix           |  4 +-
 .../bsd/freebsd/pkgs/mkDerivation.nix         |  4 +-
 pkgs/os-specific/bsd/freebsd/pkgs/rc.nix      |  1 +
 .../bsd/freebsd/pkgs/sys/package.nix          | 43 ++++++++++++-------
 8 files changed, 37 insertions(+), 24 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/package-set.nix b/pkgs/os-specific/bsd/freebsd/package-set.nix
index b222bc362f40..657334370e51 100644
--- a/pkgs/os-specific/bsd/freebsd/package-set.nix
+++ b/pkgs/os-specific/bsd/freebsd/package-set.nix
@@ -18,7 +18,6 @@ lib.packagesFromDirectoryRecursive {
 }
 // {
   inherit sourceData patchesRoot versionData;
-  patches = ./patches + "/${self.versionData.revision}";
 
   # Keep the crawled portion of Nixpkgs finite.
   buildFreebsd = lib.dontRecurseIntoAttrs buildFreebsd // {
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix
index 920c1effdc78..941e0537aef8 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix
@@ -41,7 +41,7 @@ mkDerivation {
 
       "sys/rpc/types.h"
     ]
-    ++ lib.optionals (versionData.major == 14) [
+    ++ lib.optionals (versionData.major >= 14) [
       "sys/sys/bitcount.h"
       "sys/sys/linker_set.h"
       "sys/sys/module.h"
@@ -60,7 +60,7 @@ mkDerivation {
       "include/elf.h"
       "sys/sys/ctf.h"
     ]
-    ++ lib.optionals (versionData.major == 14) [
+    ++ lib.optionals (versionData.major >= 14) [
       "include/bitstring.h"
       "sys/sys/bitstring.h"
       "sys/sys/nv_namespace.h"
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/csu.nix b/pkgs/os-specific/bsd/freebsd/pkgs/csu.nix
index 5d4bad19ad1d..d17a73a8d469 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/csu.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/csu.nix
@@ -18,7 +18,7 @@ mkDerivation {
   extraPaths = [
     "lib/Makefile.inc"
     "lib/libc/include/libc_private.h"
-  ] ++ lib.optionals (versionData.major == 14) [ "sys/sys/param.h" ];
+  ] ++ lib.optionals (versionData.major >= 14) [ "sys/sys/param.h" ];
   nativeBuildInputs = [
     bsdSetupHook
     freebsdSetupHook
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libc/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libc/package.nix
index 7ff10d065785..67e8cea64942 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libc/package.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libc/package.nix
@@ -44,7 +44,7 @@ mkDerivation {
       "contrib/libc-vis"
     ]
     ++ lib.optionals (versionData.major == 13) [ "contrib/tzcode/stdtime" ]
-    ++ lib.optionals (versionData.major == 14) [ "contrib/tzcode" ]
+    ++ lib.optionals (versionData.major >= 14) [ "contrib/tzcode" ]
     ++ [
 
       # libthr
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libncurses.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libncurses.nix
index 2dd1ee2fe57d..7bcac14a1d67 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libncurses.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libncurses.nix
@@ -13,10 +13,10 @@ mkDerivation {
     "lib/Makefile.inc"
   ];
   MK_TESTS = "no";
-  preBuild = lib.optionalString (versionData.major == 14) ''
+  preBuild = lib.optionalString (versionData.major >= 14) ''
     make -C ../tinfo $makeFlags curses.h ncurses_dll.h ncurses_def.h
   '';
-  buildInputs = lib.optionals (versionData.major == 14) [ libncurses-tinfo ];
+  buildInputs = lib.optionals (versionData.major >= 14) [ libncurses-tinfo ];
 
   # some packages depend on libncursesw.so.8
   postInstall = ''
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
index e4823e905f8e..be02ea4df96d 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
@@ -7,7 +7,7 @@
   buildPackages,
   stdenvNoLibcxx ? overrideCC stdenv buildPackages.llvmPackages.clangNoLibcxx,
   versionData,
-  patches,
+  patchesRoot,
   compatIfNeeded,
   freebsd-lib,
   filterSource,
@@ -118,7 +118,7 @@ lib.makeOverridable (
     // {
       patches =
         (lib.optionals (attrs.autoPickPatches or true) (
-          freebsd-lib.filterPatches patches (
+          freebsd-lib.filterPatches patchesRoot (
             attrs.extraPaths or [ ] ++ (lib.optional (attrs ? path) attrs.path)
           )
         ))
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/rc.nix b/pkgs/os-specific/bsd/freebsd/pkgs/rc.nix
index 352d0e238de5..9e4932ef7206 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/rc.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/rc.nix
@@ -74,6 +74,7 @@ mkDerivation {
       + lib.concatMapStringsSep "\n" (fname: ''
         sed -E -i -e "s|${fname}|${lib.last (lib.splitString "/" fname)}|g" \
           ${scriptPaths}'') bins
+      + "\n"
     );
 
   skipIncludesPhase = true;
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/sys/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/sys/package.nix
index 62a78dcded91..7436ace0863d 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/sys/package.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/sys/package.nix
@@ -1,13 +1,15 @@
 {
   lib,
   mkDerivation,
+  writeText,
   stdenv,
   buildPackages,
   freebsd-lib,
-  patches,
+  patchesRoot,
   filterSource,
   applyPatches,
   baseConfig ? "GENERIC",
+  extraConfig ? null,
   extraFlags ? { },
   bsdSetupHook,
   mandoc,
@@ -24,6 +26,13 @@
   kldxref,
 }:
 let
+  baseConfigFile =
+    if (extraConfig == null) then
+      null
+    else if (lib.isDerivation extraConfig) || (lib.isPath extraConfig) then
+      extraConfig
+    else
+      writeText "extraConfig" extraConfig;
   hostArchBsd = freebsd-lib.mkBsdArch stdenv;
   filteredSource = filterSource {
     pname = "sys";
@@ -32,23 +41,27 @@ let
   };
   patchedSource = applyPatches {
     src = filteredSource;
-    patches = freebsd-lib.filterPatches patches [
+    patches = freebsd-lib.filterPatches patchesRoot [
       "sys"
       "include"
     ];
-    postPatch = ''
-      for f in sys/conf/kmod.mk sys/contrib/dev/acpica/acpica_prep.sh; do
-        substituteInPlace "$f" --replace-warn 'xargs -J' 'xargs-j '
-      done
-
-      for f in sys/conf/*.mk; do
-        substituteInPlace "$f" --replace-quiet 'KERN_DEBUGDIR}''${' 'KERN_DEBUGDIR_'
-      done
-
-      sed -i sys/${hostArchBsd}/conf/${baseConfig} \
-        -e 's/WITH_CTF=1/WITH_CTF=0/' \
-        -e '/KDTRACE/d'
-    '';
+    postPatch =
+      ''
+        for f in sys/conf/kmod.mk sys/contrib/dev/acpica/acpica_prep.sh; do
+          substituteInPlace "$f" --replace-warn 'xargs -J' 'xargs-j '
+        done
+
+        for f in sys/conf/*.mk; do
+          substituteInPlace "$f" --replace-quiet 'KERN_DEBUGDIR}''${' 'KERN_DEBUGDIR_'
+        done
+
+        sed -i sys/${hostArchBsd}/conf/${baseConfig} \
+          -e 's/WITH_CTF=1/WITH_CTF=0/' \
+          -e '/KDTRACE/d'
+      ''
+      + lib.optionalString (baseConfigFile != null) ''
+        cat ${baseConfigFile} >>sys/${hostArchBsd}/conf/${baseConfig}
+      '';
   };
 
   # Kernel modules need this for kern.opts.mk
