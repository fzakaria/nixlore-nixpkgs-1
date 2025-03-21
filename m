From: "stove" <stove@rivosinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cc-wrapper: add support for llvm flang
Date: Fri, 21 Mar 2025 20:33:28 +0000
Message-ID: <391942.patch.22daf679eb4f@nixpkgs.nixlore.dev>
In-Reply-To: <391942@nixpkgs.nixlore.dev>
References: <391942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391942/commits/22daf679eb4f1ac70837bb1f3513547889c7d902
X-GitHub-Login: picostove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

flang mostly looks like clang, but supports only a subset of flags
and has a different flag to invoke the compiler (-fc1).
---
 pkgs/build-support/cc-wrapper/cc-wrapper.sh |  2 +-
 pkgs/build-support/cc-wrapper/default.nix   | 19 ++++++++++++-------
 2 files changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index a6120931381e..0726eb4bfd52 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -44,7 +44,7 @@ while (( "$n" < "$nParams" )); do
 
     case "$p" in
         -[cSEM] | -MM) dontLink=1 ;;
-        -cc1) cc1=1 ;;
+        -cc1 | -fc1) cc1=1 ;;
         -nostdinc) cInclude=0 cxxInclude=0 ;;
         -nostdinc++) cxxInclude=0 ;;
         -nostdlib) cxxLibrary=0 ;;
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index eadcd5bf0bcc..a0efd9760d39 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -444,10 +444,15 @@ stdenvNoCC.mkDerivation {
     ''
 
     + optionalString cc.langFortran or false ''
-      wrap ${targetPrefix}gfortran $wrapper $ccPath/${targetPrefix}gfortran
-      ln -sv ${targetPrefix}gfortran $out/bin/${targetPrefix}g77
-      ln -sv ${targetPrefix}gfortran $out/bin/${targetPrefix}f77
-      export named_fc=${targetPrefix}gfortran
+      if [ -e $ccPath/${targetPrefix}gfortran ]; then
+        wrap ${targetPrefix}gfortran $wrapper $ccPath/${targetPrefix}gfortran
+        ln -sv ${targetPrefix}gfortran $out/bin/${targetPrefix}g77
+        ln -sv ${targetPrefix}gfortran $out/bin/${targetPrefix}f77
+        export named_fc=${targetPrefix}gfortran
+      elif [ -e $ccPath/flang ]; then
+        wrap ${targetPrefix}flang $wrapper $ccPath/flang
+        export named_fc=${targetPrefix}flang
+      fi
     ''
 
     + optionalString cc.langJava or false ''
@@ -556,7 +561,7 @@ stdenvNoCC.mkDerivation {
       touch "$out/nix-support/libc-ldflags"
     '' + optionalString (!isArocc) ''
       echo "-B${libc_lib}${libc.libdir or "/lib/"}" >> $out/nix-support/libc-crt1-cflags
-    '' + optionalString (!(cc.langD or false)) ''
+    '' + optionalString (!(cc.langD or false) && !(cc.langFortran or false)) ''
       echo "-${if isArocc then "I" else "idirafter"} ${libc_dev}${libc.incdir or "/include"}" >> $out/nix-support/libc-cflags
     '' + optionalString (isGNU && (!(cc.langD or false))) ''
       for dir in "${cc}"/lib/gcc/*/*/include-fixed; do
@@ -592,7 +597,7 @@ stdenvNoCC.mkDerivation {
     # already knows how to find its own libstdc++, and adding
     # additional -isystem flags will confuse gfortran (see
     # https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1500550903)
-    + optionalString (libcxx == null && isClang && (useGccForLibs && gccForLibs.langCC or false)) ''
+    + optionalString (libcxx == null && isClang && (cc.langCC or false) && (useGccForLibs && gccForLibs.langCC or false)) ''
       for dir in ${gccForLibs}/include/c++/*; do
         echo "-isystem $dir" >> $out/nix-support/libcxx-cxxflags
       done
@@ -646,7 +651,7 @@ stdenvNoCC.mkDerivation {
     # no `/usr/include`, there’s essentially no risk to dropping
     # the flag there. See discussion in NixOS/nixpkgs#191152.
     #
-    + optionalString ((cc.isClang or false) && !(cc.isROCm or false) && !targetPlatform.isDarwin) ''
+    + optionalString ((cc.isClang or false) && !(cc.isROCm or false) && !targetPlatform.isDarwin && ((cc.langC or false) || (cc.langCC or false))) ''
       echo " -nostdlibinc" >> $out/nix-support/cc-cflags
     ''
 
