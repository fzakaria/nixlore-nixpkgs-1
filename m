From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gdc: support x86_64-darwin
Date: Thu, 19 Oct 2023 02:39:06 +0000
Message-ID: <261947.patch.d78769520db7@nixpkgs.nixlore.dev>
In-Reply-To: <261947@nixpkgs.nixlore.dev>
References: <261947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261947/commits/d78769520db72f2b6955a810861d027c99be8ae8
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc/common/configure-flags.nix  |  3 +++
 .../compilers/gcc/patches/default.nix         |  3 +++
 .../gdc-cctools-as-detection-configure.patch  | 20 ++++++++++++++++
 pkgs/top-level/all-packages.nix               | 23 +++++++++++++++++++
 4 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/compilers/gcc/patches/gdc-cctools-as-detection-configure.patch

diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index cbe38f1127f3..53233ff386d5 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -243,6 +243,9 @@ let
     ]
     ++ lib.optionals (langD) [
       "--with-target-system-zlib=yes"
+      # libphobos is only enabled by default on a handful of tested platforms.
+      # it is required to bootstrap gdc>=12
+      "--enable-libphobos"
     ]
     # On mips64-unknown-linux-gnu libsanitizer defines collide with
     # glibc's definitions and fail the build. It was fixed in gcc-13+.
diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
index dcf9cffc3800..ac6cb242aa0d 100644
--- a/pkgs/development/compilers/gcc/patches/default.nix
+++ b/pkgs/development/compilers/gcc/patches/default.nix
@@ -126,6 +126,9 @@ in
 # Fix detection of bootstrap compiler Ada support (cctools as) on Nix Darwin
 ++ optional (atLeast12 && stdenv.isDarwin && langAda) ./ada-cctools-as-detection-configure.patch
 
+# Fix detection of bootstrap compiler GDC support (cctools as) on Nix Darwin
+++ optional (atLeast12 && stdenv.isDarwin && langD) ./gdc-cctools-as-detection-configure.patch
+
 # Use absolute path in GNAT dylib install names on Darwin
 ++ optional (atLeast12 && stdenv.isDarwin && langAda) ./gnat-darwin-dylib-install-name.patch
 
diff --git a/pkgs/development/compilers/gcc/patches/gdc-cctools-as-detection-configure.patch b/pkgs/development/compilers/gcc/patches/gdc-cctools-as-detection-configure.patch
new file mode 100644
index 000000000000..dcc593b2c810
--- /dev/null
+++ b/pkgs/development/compilers/gcc/patches/gdc-cctools-as-detection-configure.patch
@@ -0,0 +1,20 @@
+As originally implemented, the error message check
+described in the configure script
+breaks detection of Ada compiler support on x86_64-darwin,
+because the assembler in the version of cctools currently used
+unconditionally emits a deprecation message to stdout,
+with no way to disable it.
+diff --git a/configure b/configure
+index 117a7ef23..a98af1b85 100755
+--- a/configure
++++ b/configure
+@@ -5692,8 +5692,7 @@ module conftest; int main() { return 0; }
+ EOF
+ acx_cv_d_compiler_works=no
+ if test "x$GDC" != xno; then
+-  errors=`(${GDC} -c conftest.d) 2>&1 || echo failure`
+-  if test x"$errors" = x && test -f conftest.$ac_objext; then
++  if ${GDC} -c conftest.d && test -f conftest.$ac_objext; then
+     acx_cv_d_compiler_works=yes
+   fi
+   rm -f conftest.*
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb897b93380e..77264301d120 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16255,6 +16255,9 @@ with pkgs;
     langD = true;
     profiledCompiler = false;
     gdc = null; # gdc>=12 requires gdc to bootstrap
+  } // {
+    # GDC doesn't support aarch64-darwin yet
+    meta.broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
   });
 
   gdc12 = wrapCC (gcc12.cc.override {
@@ -16264,6 +16267,16 @@ with pkgs;
     langD = true;
     profiledCompiler = false;
     gdc = gdc11; # gdc>=12 requires gdc to bootstrap
+    stdenv =
+      if stdenv.hostPlatform == stdenv.targetPlatform
+         && stdenv.buildPlatform == stdenv.hostPlatform
+         && stdenv.buildPlatform.isDarwin
+         && stdenv.buildPlatform.isx86_64
+      then overrideCC stdenv gdc11
+      else stdenv;
+  } // {
+    # GDC doesn't support aarch64-darwin yet
+    meta.broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
   });
 
   gdc13 = wrapCC (gcc13.cc.override {
@@ -16273,6 +16286,16 @@ with pkgs;
     langD = true;
     profiledCompiler = false;
     gdc = gdc11; # gdc>=12 requires gdc to bootstrap
+    stdenv =
+      if stdenv.hostPlatform == stdenv.targetPlatform
+         && stdenv.buildPlatform == stdenv.hostPlatform
+         && stdenv.buildPlatform.isDarwin
+         && stdenv.buildPlatform.isx86_64
+      then overrideCC stdenv gdc11
+      else stdenv;
+  } // {
+    # GDC doesn't support aarch64-darwin yet
+    meta.broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
   });
 
   gforth = callPackage ../development/compilers/gforth { };
