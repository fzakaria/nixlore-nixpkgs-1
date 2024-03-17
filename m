From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/72] llvmPackages: actually use previously-added patches
Date: Sun, 17 Mar 2024 07:48:48 +0000
Message-ID: <296581.patch.129148256145@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/12914825614504a6d8b48b0fad71c8e7c92ba1f5
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patches were only applied on versions they were actually tested on,
but likely apply and fix the same issues on more versions.
---
 .../development/compilers/llvm/12/default.nix |  6 ++++++
 .../llvm/16/compiler-rt/freebsd-i386.patch    | 21 -------------------
 .../development/compilers/llvm/16/default.nix |  8 +++++++
 .../development/compilers/llvm/17/default.nix |  6 ++++++
 .../common/compiler-rt/freebsd-i386.patch     | 21 +++++++++++++++++++
 5 files changed, 41 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/development/compilers/llvm/16/compiler-rt/freebsd-i386.patch
 create mode 100644 pkgs/development/compilers/llvm/common/compiler-rt/freebsd-i386.patch

diff --git a/pkgs/development/compilers/llvm/12/default.nix b/pkgs/development/compilers/llvm/12/default.nix
index 82a9d63ab330..405c144403ac 100644
--- a/pkgs/development/compilers/llvm/12/default.nix
+++ b/pkgs/development/compilers/llvm/12/default.nix
@@ -305,6 +305,9 @@ let
         ../common/compiler-rt/armv6-mcr-dmb.patch
         ../common/compiler-rt/armv6-sync-ops-no-thumb.patch
         ../common/compiler-rt/armv6-no-ldrexd-strexd.patch
+      ] ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+        # the code this removes is tuned for an extremely old version of FreeBSD we don't support
+        ../common/compiler-rt/freebsd-i386.patch
       ];
       inherit llvm_meta;
       stdenv = if stdenv.hostPlatform.useLLVM or false
@@ -327,6 +330,9 @@ let
         ../common/compiler-rt/armv6-mcr-dmb.patch
         ../common/compiler-rt/armv6-sync-ops-no-thumb.patch
         ../common/compiler-rt/armv6-no-ldrexd-strexd.patch
+      ] ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+        # the code this removes is tuned for an extremely old version of FreeBSD we don't support
+        ../common/compiler-rt/freebsd-i386.patch
       ];
       inherit llvm_meta;
       stdenv = if stdenv.hostPlatform.useLLVM or false
diff --git a/pkgs/development/compilers/llvm/16/compiler-rt/freebsd-i386.patch b/pkgs/development/compilers/llvm/16/compiler-rt/freebsd-i386.patch
deleted file mode 100644
index 0a221750552a..000000000000
--- a/pkgs/development/compilers/llvm/16/compiler-rt/freebsd-i386.patch
+++ /dev/null
@@ -1,21 +0,0 @@
---- a/lib/builtins/fp_lib.h	1969-12-31 16:00:01.000000000 -0800
-+++ b/lib/builtins/fp_lib.h	2023-12-21 23:39:36.066927293 -0800
-@@ -26,18 +26,6 @@
- #include <stdbool.h>
- #include <stdint.h>
- 
--// x86_64 FreeBSD prior v9.3 define fixed-width types incorrectly in
--// 32-bit mode.
--#if defined(__FreeBSD__) && defined(__i386__)
--#include <sys/param.h>
--#if __FreeBSD_version < 903000 // v9.3
--#define uint64_t unsigned long long
--#define int64_t long long
--#undef UINT64_C
--#define UINT64_C(c) (c##ULL)
--#endif
--#endif
--
- #if defined SINGLE_PRECISION
- 
- typedef uint16_t half_rep_t;
diff --git a/pkgs/development/compilers/llvm/16/default.nix b/pkgs/development/compilers/llvm/16/default.nix
index 79d5f8589044..d9c51d3157b9 100644
--- a/pkgs/development/compilers/llvm/16/default.nix
+++ b/pkgs/development/compilers/llvm/16/default.nix
@@ -373,6 +373,11 @@ in let
         ../common/compiler-rt/darwin-plistbuddy-workaround.patch
         # See: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r999829893
         # ../common/compiler-rt/armv7l-15.patch
+      ] ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+        # the code this removes is tuned for an extremely old version of FreeBSD we don't support
+        ../common/compiler-rt/freebsd-i386.patch
+        # this patch disable as optimized form of asan that doesn't work on FreeBSD
+        ./compiler-rt/asan-offset.patch
       ];
       inherit llvm_meta;
       stdenv = if stdenv.hostPlatform.useLLVM or false || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic)
@@ -393,6 +398,9 @@ in let
         ../common/compiler-rt/darwin-plistbuddy-workaround.patch
         # See: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r999829893
         # ../common/compiler-rt/armv7l-15.patch
+      ] ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+        # the code this removes is tuned for an extremely old version of FreeBSD we don't support
+        ../common/compiler-rt/freebsd-i386.patch
       ];
       inherit llvm_meta;
       stdenv = if stdenv.hostPlatform.useLLVM or false
diff --git a/pkgs/development/compilers/llvm/17/default.nix b/pkgs/development/compilers/llvm/17/default.nix
index b4039540badf..3e7c712f2e49 100644
--- a/pkgs/development/compilers/llvm/17/default.nix
+++ b/pkgs/development/compilers/llvm/17/default.nix
@@ -358,6 +358,9 @@ in let
         ../common/compiler-rt/darwin-plistbuddy-workaround.patch
         # See: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r999829893
         # ../common/compiler-rt/armv7l-15.patch
+      ] ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+        # the code this removes is tuned for an extremely old version of FreeBSD we don't support
+        ../common/compiler-rt/freebsd-i386.patch
       ];
       inherit llvm_meta;
       stdenv = if stdenv.hostPlatform.useLLVM or false || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic)
@@ -378,6 +381,9 @@ in let
         ../common/compiler-rt/darwin-plistbuddy-workaround.patch
         # See: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r999829893
         # ../common/compiler-rt/armv7l-15.patch
+      ] ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+        # the code this removes is tuned for an extremely old version of FreeBSD we don't support
+        ../common/compiler-rt/freebsd-i386.patch
       ];
       inherit llvm_meta;
       stdenv = if stdenv.hostPlatform.useLLVM or false
diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/freebsd-i386.patch b/pkgs/development/compilers/llvm/common/compiler-rt/freebsd-i386.patch
new file mode 100644
index 000000000000..0a221750552a
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/freebsd-i386.patch
@@ -0,0 +1,21 @@
+--- a/lib/builtins/fp_lib.h	1969-12-31 16:00:01.000000000 -0800
++++ b/lib/builtins/fp_lib.h	2023-12-21 23:39:36.066927293 -0800
+@@ -26,18 +26,6 @@
+ #include <stdbool.h>
+ #include <stdint.h>
+ 
+-// x86_64 FreeBSD prior v9.3 define fixed-width types incorrectly in
+-// 32-bit mode.
+-#if defined(__FreeBSD__) && defined(__i386__)
+-#include <sys/param.h>
+-#if __FreeBSD_version < 903000 // v9.3
+-#define uint64_t unsigned long long
+-#define int64_t long long
+-#undef UINT64_C
+-#define UINT64_C(c) (c##ULL)
+-#endif
+-#endif
+-
+ #if defined SINGLE_PRECISION
+ 
+ typedef uint16_t half_rep_t;
