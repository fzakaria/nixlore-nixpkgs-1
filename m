From: "Chad Crawford" <chad@cacrawford.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] setup-hooks: add fix-darwin-duplicate-lc-rpaths
Date: Sat, 12 Apr 2025 14:19:25 +0000
Message-ID: <398156.patch.6db84d1cc562@nixpkgs.nixlore.dev>
In-Reply-To: <398156@nixpkgs.nixlore.dev>
References: <398156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398156/commits/6db84d1cc5627708d255de638407208c1df061e4
X-GitHub-Login: chadac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* resolves: issue with some libraries in Sequoia 15.4 where the
  link-loader fails to evaluate dylibs containing duplicate LC_RPATH
  instructions
* add hook so that this fixes an issue with libgccjit
---
 .../applications/editors/emacs/make-emacs.nix | 17 ++++++-----
 .../fix-darwin-dylib-duplicate-lc-rpath.sh    | 29 +++++++++++++++++++
 .../compilers/gcc/common/dependencies.nix     |  6 +++-
 pkgs/development/compilers/gcc/default.nix    |  2 ++
 pkgs/top-level/all-packages.nix               |  6 ++++
 5 files changed, 52 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/build-support/setup-hooks/fix-darwin-dylib-duplicate-lc-rpath.sh

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index b8156c5b3bcc..e3ee8002053c 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -194,18 +194,18 @@ mkDerivation (finalAttrs: {
               builtins.map (x: ''"-B${x}"'') (
                 [
                   # Paths necessary so the JIT compiler finds its libraries:
-                  "${lib.getLib libgccjit}/lib"
+                  # "${lib.getLib libgccjit}"
                 ]
-                ++ libGccJitLibraryPaths
+                # libGccJitLibraryPaths
                 ++ [
                   # Executable paths necessary for compilation (ld, as):
-                  "${lib.getBin stdenv.cc.cc}/bin"
-                  "${lib.getBin stdenv.cc.bintools}/bin"
-                  "${lib.getBin stdenv.cc.bintools.bintools}/bin"
+                  # "${lib.getBin stdenv.cc.cc}/bin"
+                  # "${lib.getBin stdenv.cc.bintools}/bin"
+                  # "${lib.getBin stdenv.cc.bintools.bintools}/bin"
                 ]
                 ++ lib.optionals stdenv.hostPlatform.isDarwin [
                   # The linker needs to know where to find libSystem on Darwin.
-                  "${apple-sdk.sdkroot}/usr/lib"
+                  # "${apple-sdk.sdkroot}/usr/lib"
                 ]
               )
             )
@@ -369,6 +369,7 @@ mkDerivation (finalAttrs: {
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       sigtool
+      apple-sdk
     ]
     ++ lib.optionals withNS [
       librsvg
@@ -458,7 +459,9 @@ mkDerivation (finalAttrs: {
   env =
     lib.optionalAttrs withNativeCompilation {
       NATIVE_FULL_AOT = "1";
-      LIBRARY_PATH = lib.concatStringsSep ":" libGccJitLibraryPaths;
+      # dummy variable for now
+      LIBRARY_PATH = "";
+      # LIBRARY_PATH = lib.concatStringsSep ":" libGccJitLibraryPaths;
     }
     // lib.optionalAttrs (variant == "macport") {
       # Fixes intermittent segfaults when compiled with LLVM >= 7.0.
diff --git a/pkgs/build-support/setup-hooks/fix-darwin-dylib-duplicate-lc-rpath.sh b/pkgs/build-support/setup-hooks/fix-darwin-dylib-duplicate-lc-rpath.sh
new file mode 100644
index 000000000000..5a3f3f5815c5
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/fix-darwin-dylib-duplicate-lc-rpath.sh
@@ -0,0 +1,29 @@
+# maxOS Sequoia 15.4 updated their link-loader to refuse to evaluate
+# dylibs that include duplciate LC_RPATH instructions. Some libraries
+# haven't properly fixed this yet, and some internal NixOS builds seem
+# to cause this type of issue to occur. This hook simply cleans up any
+# duplicates detected inside dylib files.
+
+fixupOutputHooks+=('fixDarwinDuplicateRpathsIn $prefix')
+
+removeDarwinDuplicateRpaths() {
+    dylib_path=$1
+    duplicates=$(@targetPrefix@otool -l "$dylib_path" | awk '/cmd LC_RPATH/{getline; getline; paths[$2]+=1} END { for (p in paths) if (paths[p]>1) print p }')
+    if [ -n "$duplicates" ]; then
+        echo "$dylib_path: removing duplicates"
+        echo "$duplicates"
+        while IFS= read -r dup; do
+            @targetPrefix@install_name_tool $dylib_path -delete_rpath "$dup"
+        done <<< "$duplicates"
+    fi
+}
+
+fixDarwinDuplicateRpathsIn() {
+    local dir="$1"
+    dirs=$(find $dir -name "*.dylib")
+    if [ -n "$dirs" ]; then
+        while IFS= read -r dylib_path; do
+            removeDarwinDuplicateRpaths $dylib_path
+        done <<< "$dirs"
+    fi
+}
diff --git a/pkgs/development/compilers/gcc/common/dependencies.nix b/pkgs/development/compilers/gcc/common/dependencies.nix
index 5356ac149022..65abfce8f0da 100644
--- a/pkgs/development/compilers/gcc/common/dependencies.nix
+++ b/pkgs/development/compilers/gcc/common/dependencies.nix
@@ -6,6 +6,7 @@
   targetPackages,
   texinfo,
   which,
+  fixDarwinDylibDuplicateLcRpaths,
   gettext,
   gnused,
   patchelf,
@@ -50,7 +51,10 @@ in
     ++ optionals langRust [ cargo ]
     # The builder relies on GNU sed (for instance, Darwin's `sed' fails with
     # "-i may not be used with stdin"), and `stdenvNative' doesn't provide it.
-    ++ optionals buildPlatform.isDarwin [ gnused ];
+    ++ optionals buildPlatform.isDarwin [
+      gnused
+      fixDarwinDylibDuplicateLcRpaths
+    ];
 
   # For building runtime libs
   # same for all gcc's
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index 9aaf11c12887..152bd2530242 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -54,6 +54,7 @@
   apple-sdk,
   cctools,
   darwin,
+  fixDarwinDylibDuplicateLcRpaths,
 }:
 
 let
@@ -150,6 +151,7 @@ let
       fetchpatch
       fetchurl
       flex
+      fixDarwinDylibDuplicateLcRpaths
       gettext
       gmp
       gnat-bootstrap
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d87089c5c08..464c7fa9ef50 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -914,6 +914,12 @@ with pkgs;
     meta.platforms = lib.platforms.darwin;
   } ../build-support/setup-hooks/fix-darwin-dylib-names.sh;
 
+  fixDarwinDylibDuplicateLcRpaths = makeSetupHook {
+    name = "fix-darwin-dylib-duplicate-lc-rpath-hook";
+    substitutions = { inherit (darwin.binutils) targetPrefix; };
+    meta.platforms = lib.platforms.darwin;
+  } ../build-support/setup-hooks/fix-darwin-dylib-duplicate-lc-rpath.sh;
+
   writeDarwinBundle = callPackage ../build-support/make-darwin-bundle/write-darwin-bundle.nix { };
 
   desktopToDarwinBundle = makeSetupHook {
