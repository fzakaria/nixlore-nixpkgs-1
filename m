From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickbms: 0.11.0 -> 0.12.0
Date: Fri, 16 May 2025 23:20:58 +0000
Message-ID: <407758.patch.4e507a708cf6@nixpkgs.nixlore.dev>
In-Reply-To: <407758@nixpkgs.nixlore.dev>
References: <407758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407758/commits/4e507a708cf6618b4d7878383ffe68b78b356ad7
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

version bump, fix compilation, always compile as 32bit, adopt Arch
patches
---
 .../quickbms/0002-disable-openssl.patch       | 10 -----
 .../quickbms/0003-disable-openssl.patch       | 17 +++++++++
 .../archivers/quickbms/0004-no-atomics.patch  | 13 +++++++
 pkgs/tools/archivers/quickbms/default.nix     | 37 +++++++++++++------
 4 files changed, 55 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/tools/archivers/quickbms/0002-disable-openssl.patch
 create mode 100644 pkgs/tools/archivers/quickbms/0003-disable-openssl.patch
 create mode 100644 pkgs/tools/archivers/quickbms/0004-no-atomics.patch

diff --git a/pkgs/tools/archivers/quickbms/0002-disable-openssl.patch b/pkgs/tools/archivers/quickbms/0002-disable-openssl.patch
deleted file mode 100644
index 3d77f45e3f86..000000000000
--- a/pkgs/tools/archivers/quickbms/0002-disable-openssl.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- src/Makefile	2023-05-25 18:16:56.000296653 +0900
-+++ src/Makefile	2023-05-25 18:17:00.772272861 +0900
-@@ -23,7 +23,6 @@
- EXTRA_TARGETS  = libs/amiga/amiga.s libs/powzix/*.cpp
- CFLAGS += -msse2
- endif
--USE_OPENSSL	= 1
- endif
- 
- # -liconv and -fPIC are necessary on Android
diff --git a/pkgs/tools/archivers/quickbms/0003-disable-openssl.patch b/pkgs/tools/archivers/quickbms/0003-disable-openssl.patch
new file mode 100644
index 000000000000..52cf87f5b5ed
--- /dev/null
+++ b/pkgs/tools/archivers/quickbms/0003-disable-openssl.patch
@@ -0,0 +1,17 @@
+diff --git a/Makefile b/Makefile
+index 392e541..28b0e8e 100644
+--- a/Makefile
++++ b/Makefile
+@@ -19,12 +19,10 @@ CFLAGS	+= -Dunix
+ #CC		= gcc-6
+ #CXX		= g++-6
+ # necessary for my build, remove in case you don't have openssl
+-USE_OPENSSL	= 1
+ else
+ CLIBS	+= -static-libgcc
+ EXTRA_TARGETS	= libs/amiga/amiga.s libs/powzix/*.cpp
+ CFLAGS	+= -msse2
+-USE_OPENSSL	= 1
+ endif
+ 
+ # -liconv and -fPIC are necessary on Android
diff --git a/pkgs/tools/archivers/quickbms/0004-no-atomics.patch b/pkgs/tools/archivers/quickbms/0004-no-atomics.patch
new file mode 100644
index 000000000000..f2439d08e313
--- /dev/null
+++ b/pkgs/tools/archivers/quickbms/0004-no-atomics.patch
@@ -0,0 +1,13 @@
+diff --git a/extra/stdatomic.h b/extra/stdatomic.h
+index 6af810f..737ee44 100644
+--- a/extra/stdatomic.h
++++ b/extra/stdatomic.h
+@@ -67,7 +67,7 @@
+ #endif
+
+ #if !defined(__CLANG_ATOMICS) && !defined(__GNUC_ATOMICS)
+-#if __has_feature(c_atomic)
++#if __has_feature(nonexistent_feature)
+ #define	__CLANG_ATOMICS
+ #elif __GNUC_PREREQ__(4, 7)
+ #define	__GNUC_ATOMICS
diff --git a/pkgs/tools/archivers/quickbms/default.nix b/pkgs/tools/archivers/quickbms/default.nix
index 15e2a2e4d91e..f9d30938f699 100644
--- a/pkgs/tools/archivers/quickbms/default.nix
+++ b/pkgs/tools/archivers/quickbms/default.nix
@@ -1,39 +1,52 @@
 {
-  stdenv,
+  pkgsi686Linux,
   lib,
   fetchzip,
   fetchpatch,
   bzip2,
   lzo,
-  openssl_1_1,
+  openssl,
   opensslSupport ? false,
   zlib,
 }:
 
-stdenv.mkDerivation rec {
-  version = "0.11.0";
+pkgsi686Linux.stdenv.mkDerivation rec {
+
+  #TODO: assert that GCC is used, other compilers are not supported
+
+  version = "0.12.0";
   pname = "quickbms";
 
   src = fetchzip {
     url = "https://aluigi.altervista.org/papers/quickbms-src-${version}.zip";
-    hash = "sha256-uQKTE36pLO8uhrX794utqaDGUeyqRz6zLCQFA7DYkNc=";
+    hash = "sha256-thD4wYjiYuwCzjuXmhVfMEhhlSHHOLa5yl0uDhF6aMA=";
   };
 
   patches = [
-    # Fix errors on x86_64 and _rotl definition
+    # Fix errors on x86_64 and OpenSSL compatibility
     (fetchpatch {
-      name = "0001-fix-compile.patch";
-      url = "https://aur.archlinux.org/cgit/aur.git/plain/fix-compile.patch?h=quickbms&id=a2e3e4638295d7cfe39513bfef9447fb23154a6b";
-      hash = "sha256-49fT/L4BNzMYnq1SXhFMgSDLybLkz6KSbgKmUpZZu08=";
-      stripLen = 1;
+      name = "0001-fix-openssl-v21-padding-deprecation.patch";
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/0001-Fix-OpenSSL-V21-padding-deprecation.patch?h=quickbms";
+      hash = "sha256-QFuReSEJ6XsQbGc3DW40ZRXVe/xv8cr1IAXts9P3yY4=";
     })
-  ] ++ lib.optional (!opensslSupport) ./0002-disable-openssl.patch;
+    (fetchpatch {
+      name = "0002-fix-compile-x86.patch";
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/0002-fix-compile-x86.patch?h=quickbms";
+      hash = "sha256-LaLs64M0lPTOuvhWX5tC2qt/4MxwDvR7X0hnpL1xbF0=";
+    })
+    ./0004-no-atomics.patch
+  ] ++ lib.optional (!opensslSupport) ./0003-disable-openssl.patch;
 
   buildInputs = [
     bzip2
     lzo
     zlib
-  ] ++ lib.optional (opensslSupport) openssl_1_1;
+  ] ++ lib.optional (opensslSupport) openssl;
+
+  env.NIX_CFLAGS_COMPILE = builtins.toString [
+    "-Wno-error=implicit-function-declaration" # upstream code is a bit sloppy
+    "-Wno-error=incompatible-pointer-types" # three instances in upstream code (intentional?)
+  ];
 
   makeFlags = [ "PREFIX=$(out)" ];
 
