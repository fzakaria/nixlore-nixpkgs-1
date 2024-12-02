From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] darwin.ICU: use char16_t instead of uint16_t in the C++ API
Date: Mon, 02 Dec 2024 00:40:11 +0000
Message-ID: <360922.patch.56fc42191ee4@nixpkgs.nixlore.dev>
In-Reply-To: <360922@nixpkgs.nixlore.dev>
References: <360922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360922/commits/56fc42191ee4b43c2adacf7b36cc7cc4c896857f
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This matches the default configuration of ICU upstream. Otherwise, some
packages (such as Boost) fail to build against darwin.ICU. This should
be safe ABI-wise because (according to the comments), char16_t and
uint16_t have the same memory representation. The reason why Apple did
not make the change is due to a build failure in one of their
proprietary frameworks when using char16_t.
---
 .../apple-source-releases/ICU/package.nix     |  4 ++
 .../patches/define-uchar-as-char16_t.patch    | 53 +++++++++++++++++++
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/ICU/patches/define-uchar-as-char16_t.patch

diff --git a/pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix b/pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix
index 937f5a5a14ca..1e38c3a28459 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix
@@ -24,6 +24,10 @@ let
     sourceRoot = "source/icu/icu4c/source";
 
     patches = [
+      # Apple defaults to `uint16_t` for compatibility with building one of their private frameworks,
+      # but nixpkgs needs `char16_t` for compatibility with packages that expect upstream ICU with `char16_t`.
+      # According to `unicode/umachine.h`, these types are bit-compatible but distinct in C++.
+      ./patches/define-uchar-as-char16_t.patch
       # Skip MessageFormatTest test, which is known to crash sometimes and should be suppressed if it does.
       ./patches/suppress-icu-check-crash.patch
     ];
diff --git a/pkgs/os-specific/darwin/apple-source-releases/ICU/patches/define-uchar-as-char16_t.patch b/pkgs/os-specific/darwin/apple-source-releases/ICU/patches/define-uchar-as-char16_t.patch
new file mode 100644
index 000000000000..65437d4cb5f2
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/ICU/patches/define-uchar-as-char16_t.patch
@@ -0,0 +1,53 @@
+diff --git a/icu/icu4c/source/common/unicode/umachine.h b/icu/icu4c/source/common/unicode/umachine.h
+index 9483031569..e451ad7c02 100644
+--- a/common/unicode/umachine.h
++++ b/common/unicode/umachine.h
+@@ -387,39 +387,6 @@
+  * @stable ICU 4.4
+  */
+ 
+-#if APPLE_ICU_CHANGES
+-// rdar://121241618 (StarlightE: VideosUI-883.40.54#24 has failed to build in install; cannot initialize a variable of type 'const UChar *' (aka 'const char16_t)
+-#if 0
+- // #if 1 is normal (Apple uses 0 to force us to still use uint16_t). UChar defaults to char16_t in C++.
+- // For configuration testing of UChar=uint16_t temporarily change this to #if 0.
+- // The intltest Makefile #defines UCHAR_TYPE=char16_t,
+- // so we only #define it to uint16_t if it is undefined so far.
+-#elif !defined(UCHAR_TYPE)
+-#   define UCHAR_TYPE uint16_t
+-#endif
+-
+-#if defined(U_COMBINED_IMPLEMENTATION) || defined(U_COMMON_IMPLEMENTATION) || \
+-        defined(U_I18N_IMPLEMENTATION) || defined(U_IO_IMPLEMENTATION) || \
+-        defined (U_TOOLUTIL_IMPLEMENTATION)
+-    // Inside the ICU library code, never configurable.
+-    typedef char16_t UChar;
+-#elif defined(T_CTEST_IMPLEMENTATION)
+-    // internally to ctestfw, we want to use char16_t in C++ and uint_16 in C
+-    #if U_CPLUSPLUS_VERSION != 0
+-        typedef char16_t UChar;  // C++
+-    #else
+-        typedef uint16_t UChar;  // C
+-    #endif
+-#elif defined(UCHAR_TYPE)
+-    typedef UCHAR_TYPE UChar;
+-#elif U_CPLUSPLUS_VERSION != 0
+-    typedef char16_t UChar;  // C++
+-#else
+-    typedef uint16_t UChar;  // C
+-#endif
+-
+-#else
+-
+ #if 1
+     // #if 1 is normal. UChar defaults to char16_t in C++.
+     // For configuration testing of UChar=uint16_t temporarily change this to #if 0.
+@@ -441,8 +408,6 @@
+     typedef uint16_t UChar;  // C
+ #endif
+ 
+-#endif // APPLE_ICU_CHANGES
+-
+ /**
+  * \var OldUChar
+  * Default ICU 58 definition of UChar.
