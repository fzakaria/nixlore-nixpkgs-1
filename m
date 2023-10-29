From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] sage: fixes for LLVM stdenv
Date: Sun, 29 Oct 2023 08:33:43 +0000
Message-ID: <264126.patch.2a20f493109b@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126/commits/2a20f493109b5058f62c9383886fed1435a8d5cb
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also backport a fix that silences `xcode-select: not found` warnings
---
 .../math/sage/patches/silence-linker.patch    | 27 +++++++++++++++++++
 .../science/math/sage/sage-env.nix            |  4 ++-
 .../science/math/sage/sage-src.nix            | 18 +++++++++++++
 3 files changed, 48 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/science/math/sage/patches/silence-linker.patch

diff --git a/pkgs/applications/science/math/sage/patches/silence-linker.patch b/pkgs/applications/science/math/sage/patches/silence-linker.patch
new file mode 100644
index 000000000000..f11f6cc6d0e3
--- /dev/null
+++ b/pkgs/applications/science/math/sage/patches/silence-linker.patch
@@ -0,0 +1,27 @@
+From 06d3bb5d8ef007bbcd71ee157fd97cd69557383b Mon Sep 17 00:00:00 2001
+From: George Huebner <george@feyor.sh>
+Date: Sat, 20 Jul 2024 18:46:04 -0500
+Subject: [PATCH] sage.cython: silence linker
+
+(Nix+LLVM specific issue) "ld: warning: directory not found" causes
+any cython doctest to fail and is annoying, so I told ld to shut up.
+---
+ src/sage/misc/cython.py | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/sage/misc/cython.py b/src/sage/misc/cython.py
+index 545e1227b0..c5f4b69221 100644
+--- a/src/sage/misc/cython.py
++++ b/src/sage/misc/cython.py
+@@ -339,7 +339,7 @@ def cython(filename, verbose=0, compile_message=False,
+     Cython.Compiler.Options.pre_import = "sage.all" if sage_namespace else None
+ 
+     extra_compile_args = ['-w']  # no warnings
+-    extra_link_args = []
++    extra_link_args = ['-w']
+ 
+     ext = Extension(name,
+                     sources=[pyxfile],
+-- 
+2.44.1
+
diff --git a/pkgs/applications/science/math/sage/sage-env.nix b/pkgs/applications/science/math/sage/sage-env.nix
index e886f6645468..1503d3a89957 100644
--- a/pkgs/applications/science/math/sage/sage-env.nix
+++ b/pkgs/applications/science/math/sage/sage-env.nix
@@ -10,6 +10,7 @@
 , coreutils
 , gnused
 , gnugrep
+, gawk
 , binutils
 , pythonEnv
 , python3
@@ -70,6 +71,7 @@ let
     coreutils
     gnused
     gnugrep
+    gawk
     binutils.bintools
     pkg-config
     pari
@@ -186,7 +188,7 @@ writeTextFile rec {
     export SAGE_EXTCODE='${sagelib.src}/src/sage/ext_data'
 
   # for find_library
-    export DYLD_LIBRARY_PATH="${lib.makeLibraryPath [stdenv.cc.libc singular giac]}''${DYLD_LIBRARY_PATH:+:}$DYLD_LIBRARY_PATH"
+    export DYLD_LIBRARY_PATH="${lib.makeLibraryPath [stdenv.cc.libc singular giac gap]}''${DYLD_LIBRARY_PATH:+:}$DYLD_LIBRARY_PATH"
   '';
 } // { # equivalent of `passthru`, which `writeTextFile` doesn't support
   lib = sagelib;
diff --git a/pkgs/applications/science/math/sage/sage-src.nix b/pkgs/applications/science/math/sage/sage-src.nix
index b21bb07e6a64..0af3b75dacbc 100644
--- a/pkgs/applications/science/math/sage/sage-src.nix
+++ b/pkgs/applications/science/math/sage/sage-src.nix
@@ -1,4 +1,5 @@
 { stdenv
+, lib
 , fetchFromGitHub
 , fetchpatch
 , fetchurl
@@ -40,6 +41,10 @@ stdenv.mkDerivation rec {
     # we can now set the cache dir to be within the .sage directory. This is
     # not strictly necessary, but keeps us from littering in the user's HOME.
     ./patches/sympow-cache.patch
+  ] ++ lib.optionals (stdenv.cc.isClang) [
+    # https://github.com/NixOS/nixpkgs/pull/264126
+    # Dead links in python sysconfig cause LLVM linker warnings, leading to cython doctest failures.
+    ./patches/silence-linker.patch
   ];
 
   # Since sage unfortunately does not release bugfix releases, packagers must
@@ -64,6 +69,13 @@ stdenv.mkDerivation rec {
     # compile libs/gap/element.pyx with -O1
     # a more conservative version of https://github.com/sagemath/sage/pull/37951
     ./patches/gap-element-crash.patch
+
+    # https://github.com/sagemath/sage/pull/37886, landed in 10.4.beta7
+    (fetchpatch {
+      name = "remove-xcode.patch";
+      url = "https://github.com/sagemath/sage/commit/8e72038b4ab24fb63c06b28f6eb43097b9ab24d6.patch";
+      sha256 = "sha256-hufDJFUBa/Trn1xsVNvzb2c1wE9iyhqewj3RMjVtENA=";
+    })
   ];
 
   # Patches needed because of package updates. We could just pin the versions of
@@ -73,6 +85,12 @@ stdenv.mkDerivation rec {
   # should come from or be proposed to upstream. This list will probably never
   # be empty since dependencies update all the time.
   packageUpgradePatches = [
+    # https://github.com/sagemath/sage/pull/37646, landed in 10.4.beta1
+    (fetchpatch {
+      name = "cpp-17.patch";
+      url = "https://github.com/sagemath/sage/commit/9b0a40d6cd17706db31d5ff8cdd78910409ba1c8.patch";
+      sha256 = "sha256-2pJ9eH+o9O76Tsmklc/frzDOFkvPjvs2JQWCSqA+tMs=";
+    })
     # https://github.com/sagemath/sage/pull/37763, landed in 10.4.beta2
     (fetchpatch {
       name = "scipy-fault-tolerance.patch";
