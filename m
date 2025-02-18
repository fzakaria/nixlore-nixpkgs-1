From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Revert "darwin.ICU: enable the C++ API by default"
Date: Tue, 18 Feb 2025 17:02:30 +0000
Message-ID: <383155.patch.f3cb6dcdc085@nixpkgs.nixlore.dev>
In-Reply-To: <383155@nixpkgs.nixlore.dev>
References: <383155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383155/commits/f3cb6dcdc08533e796fa039561d2cdd56281a674
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts out commit 49936d62185923e0a0c5752bd64c325139638b49.
---
 .../apple-source-releases/ICU/package.nix     |  2 -
 .../patches/enable-cxx-api-by-default.patch   | 54 -------------------
 2 files changed, 56 deletions(-)
 delete mode 100644 pkgs/os-specific/darwin/apple-source-releases/ICU/patches/enable-cxx-api-by-default.patch

diff --git a/pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix b/pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix
index c2a326c99ba9..8b660a99b09b 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix
@@ -28,8 +28,6 @@ let
       # but nixpkgs needs `char16_t` for compatibility with packages that expect upstream ICU with `char16_t`.
       # According to `unicode/umachine.h`, these types are bit-compatible but distinct in C++.
       ./patches/define-uchar-as-char16_t.patch
-      # Enable the C++ API by default to match the upstream ICU packaging in nixpkgs
-      ./patches/enable-cxx-api-by-default.patch
       # Skip MessageFormatTest test, which is known to crash sometimes and should be suppressed if it does.
       ./patches/suppress-icu-check-crash.patch
     ];
diff --git a/pkgs/os-specific/darwin/apple-source-releases/ICU/patches/enable-cxx-api-by-default.patch b/pkgs/os-specific/darwin/apple-source-releases/ICU/patches/enable-cxx-api-by-default.patch
deleted file mode 100644
index 3b324aeca4ec..000000000000
--- a/pkgs/os-specific/darwin/apple-source-releases/ICU/patches/enable-cxx-api-by-default.patch
+++ /dev/null
@@ -1,54 +0,0 @@
-diff --git a/icu/icu4c/source/common/unicode/utypes.h b/icu/icu4c/source/common/unicode/utypes.h
-index a3e0ec911c..e361c658ef 100644
---- a/common/unicode/utypes.h
-+++ b/common/unicode/utypes.h
-@@ -66,20 +66,6 @@
-  * \def U_SHOW_CPLUSPLUS_API
-  * @internal
-  */
--#if APPLE_ICU_CHANGES
--// rdar://60884991 #58 Replace installsrc patching with changes directly in header files
--// Apple modifies the default to be 0, not 1
--#ifdef __cplusplus
--#   ifndef U_SHOW_CPLUSPLUS_API
--#       define U_SHOW_CPLUSPLUS_API 0
--#   endif
--#else
--#   undef U_SHOW_CPLUSPLUS_API
--#   define U_SHOW_CPLUSPLUS_API 0
--#endif
--
--#else
--
- #ifdef __cplusplus
- #   ifndef U_SHOW_CPLUSPLUS_API
- #       define U_SHOW_CPLUSPLUS_API 1
-@@ -89,28 +75,6 @@
- #   define U_SHOW_CPLUSPLUS_API 0
- #endif
- 
--#endif // APPLE_ICU_CHANGES
--
--
--#if APPLE_ICU_CHANGES
--// rdar://30624081 64b8ed9b89.. Add #if U_SHOW_CPLUSPLUS_API..#endif around C++ interfaces that don’t have it
--// rdar://24075048 0f5f76d43c.. update ICU for AAS to use VS2015, remove old ICU 4.0 shims, fix build issues
--/* 
-- * Apple-specific warning if U_SHOW_CPLUSPLUS_API set and the compile
-- * is not for a build of ICU itself (ICU_DATA_DIR is always defined
-- * for ICU builds, and is unlikely to be defined for client builds).
-- * Windows VSC compliler does not like #warning, skip for it.
-- */
--#if U_SHOW_CPLUSPLUS_API
--#ifndef ICU_DATA_DIR
--#if U_PLATFORM!=U_PF_WINDOWS
--#warning Do not set U_SHOW_CPLUSPLUS_API for code that ships with the OS, it is only for local tools.
--#warning ICU C++ functionality may not be used by any OS client, it is not binary compatible across updates.
--#endif
--#endif
--#endif
--#endif // APPLE_ICU_CHANGES
--
- /** @{ API visibility control */
- 
- /**
