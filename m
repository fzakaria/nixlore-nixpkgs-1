From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] darwin.ICU: enable the C++ API by default
Date: Mon, 02 Dec 2024 00:40:12 +0000
Message-ID: <360922.patch.49936d621859@nixpkgs.nixlore.dev>
In-Reply-To: <360922@nixpkgs.nixlore.dev>
References: <360922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360922/commits/49936d62185923e0a0c5752bd64c325139638b49
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ICU C++ API is not ABI stable. Since ICU is normally shipped as a
system library, Apple has disabled it by default. This breaks using ICU
as the default implementation on Darwin in nixpkgs because packages
expect to use the C++ API without having to opt into it.

This change enables the C++ API by default based on the assumption that
the packages using it in nixpkgs are built from source, and any binaries
that would link against `libicucore.B.dylib` won’t be using the C++ API
and should not suffer from ABI problems, and if they did use the C++
API, they would have ABI problems regardless because the symbols are
still present in the ICU dylibs.
---
 .../apple-source-releases/ICU/package.nix     |  2 +
 .../patches/enable-cxx-api-by-default.patch   | 54 +++++++++++++++++++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/ICU/patches/enable-cxx-api-by-default.patch

diff --git a/pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix b/pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix
index 1e38c3a28459..0cb5a3c2b2e2 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix
@@ -28,6 +28,8 @@ let
       # but nixpkgs needs `char16_t` for compatibility with packages that expect upstream ICU with `char16_t`.
       # According to `unicode/umachine.h`, these types are bit-compatible but distinct in C++.
       ./patches/define-uchar-as-char16_t.patch
+      # Enable the C++ API by default to match the upstream ICU packaging in nixpkgs
+      ./patches/enable-cxx-api-by-default.patch
       # Skip MessageFormatTest test, which is known to crash sometimes and should be suppressed if it does.
       ./patches/suppress-icu-check-crash.patch
     ];
diff --git a/pkgs/os-specific/darwin/apple-source-releases/ICU/patches/enable-cxx-api-by-default.patch b/pkgs/os-specific/darwin/apple-source-releases/ICU/patches/enable-cxx-api-by-default.patch
new file mode 100644
index 000000000000..3b324aeca4ec
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/ICU/patches/enable-cxx-api-by-default.patch
@@ -0,0 +1,54 @@
+diff --git a/icu/icu4c/source/common/unicode/utypes.h b/icu/icu4c/source/common/unicode/utypes.h
+index a3e0ec911c..e361c658ef 100644
+--- a/common/unicode/utypes.h
++++ b/common/unicode/utypes.h
+@@ -66,20 +66,6 @@
+  * \def U_SHOW_CPLUSPLUS_API
+  * @internal
+  */
+-#if APPLE_ICU_CHANGES
+-// rdar://60884991 #58 Replace installsrc patching with changes directly in header files
+-// Apple modifies the default to be 0, not 1
+-#ifdef __cplusplus
+-#   ifndef U_SHOW_CPLUSPLUS_API
+-#       define U_SHOW_CPLUSPLUS_API 0
+-#   endif
+-#else
+-#   undef U_SHOW_CPLUSPLUS_API
+-#   define U_SHOW_CPLUSPLUS_API 0
+-#endif
+-
+-#else
+-
+ #ifdef __cplusplus
+ #   ifndef U_SHOW_CPLUSPLUS_API
+ #       define U_SHOW_CPLUSPLUS_API 1
+@@ -89,28 +75,6 @@
+ #   define U_SHOW_CPLUSPLUS_API 0
+ #endif
+ 
+-#endif // APPLE_ICU_CHANGES
+-
+-
+-#if APPLE_ICU_CHANGES
+-// rdar://30624081 64b8ed9b89.. Add #if U_SHOW_CPLUSPLUS_API..#endif around C++ interfaces that don’t have it
+-// rdar://24075048 0f5f76d43c.. update ICU for AAS to use VS2015, remove old ICU 4.0 shims, fix build issues
+-/* 
+- * Apple-specific warning if U_SHOW_CPLUSPLUS_API set and the compile
+- * is not for a build of ICU itself (ICU_DATA_DIR is always defined
+- * for ICU builds, and is unlikely to be defined for client builds).
+- * Windows VSC compliler does not like #warning, skip for it.
+- */
+-#if U_SHOW_CPLUSPLUS_API
+-#ifndef ICU_DATA_DIR
+-#if U_PLATFORM!=U_PF_WINDOWS
+-#warning Do not set U_SHOW_CPLUSPLUS_API for code that ships with the OS, it is only for local tools.
+-#warning ICU C++ functionality may not be used by any OS client, it is not binary compatible across updates.
+-#endif
+-#endif
+-#endif
+-#endif // APPLE_ICU_CHANGES
+-
+ /** @{ API visibility control */
+ 
+ /**
