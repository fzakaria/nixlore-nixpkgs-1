From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lcalc: fix consumers clang-19 build
Date: Fri, 03 Jan 2025 09:50:13 +0000
Message-ID: <370547.patch.198570cefe72@nixpkgs.nixlore.dev>
In-Reply-To: <370547@nixpkgs.nixlore.dev>
References: <370547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370547/commits/198570cefe727f311b838c3bc1e5cb87b02cf2f1
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/6e95ad3b2b49d5da92feb3c310286a650c349dd6
fixed the standalone lcalc build by preventing stl <complex> from
getting parsed consumers would still break.  This change moves the
vendored <complex> into it's own namespace which fixes the build for
consumers.

https://gitlab.com/sagemath/lcalc/-/issues/16
---
 pkgs/by-name/lc/lcalc/complex-fixes.diff | 73 ++++++++++++++++++++++++
 pkgs/by-name/lc/lcalc/package.nix        | 10 ++--
 2 files changed, 77 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/lc/lcalc/complex-fixes.diff

diff --git a/pkgs/by-name/lc/lcalc/complex-fixes.diff b/pkgs/by-name/lc/lcalc/complex-fixes.diff
new file mode 100644
index 000000000000..747d97854e03
--- /dev/null
+++ b/pkgs/by-name/lc/lcalc/complex-fixes.diff
@@ -0,0 +1,73 @@
+diff --git a/src/libLfunction/Lcommon.h b/src/libLfunction/Lcommon.h
+index 873778c..d361b91 100644
+--- a/src/libLfunction/Lcommon.h
++++ b/src/libLfunction/Lcommon.h
+@@ -6,7 +6,7 @@
+ #define precise(T) typename precise<T>::precise_type
+ template<class T> struct precise { typedef T precise_type; };
+ template<> struct precise<double> { typedef Double precise_type; };
+-template<> struct precise<complex<double> > { typedef Complex precise_type; };
++template<> struct precise<lcalc::complex<double> > { typedef Complex precise_type; };
+ template<> struct precise<long long> { typedef long long precise_type; };
+ typedef long long Long;
+ 
+diff --git a/src/libLfunction/Lcomplex.h b/src/libLfunction/Lcomplex.h
+index 363bbf4..6e38186 100644
+--- a/src/libLfunction/Lcomplex.h
++++ b/src/libLfunction/Lcomplex.h
+@@ -40,10 +40,8 @@
+  *  in your programs, rather than any of the "st[dl]_*.h" implementation files.
+  */
+ 
+-#ifndef _CPP_COMPLEX
+-#define _CPP_COMPLEX	1
+-
+-#pragma GCC system_header
++#ifndef Lcomplex_H
++#define Lcomplex_H
+ 
+ //no longer include:
+ //#include <bits/cpp_type_traits.h>  only thing used was is_floating... 
+@@ -56,8 +54,19 @@
+ #include <cmath>
+ #include <sstream>
+ 
+-namespace std
++namespace lcalc
+ {
++  using std::abs;
++  using std::atan2;
++  using std::cos;
++  using std::cosh;
++  using std::sin;
++  using std::sinh;
++  using std::sqrt;
++  using std::exp;
++  using std::log;
++  using std::max;
++
+   // Forward declarations
+   template<typename _Tp> class complex;
+   template<> class complex<float>;
+@@ -1193,6 +1202,6 @@ namespace std
+   inline
+   complex<long double>::complex(const complex<double>& __z)
+   : _M_value(_ComplexT(__z._M_value)) { }
+-} // namespace std
++} // namespace lc
+ 
+-#endif	/* _CPP_COMPLEX */
++#endif
+diff --git a/src/libLfunction/Lglobals.h b/src/libLfunction/Lglobals.h
+index 8c6300b..21ba62c 100644
+--- a/src/libLfunction/Lglobals.h
++++ b/src/libLfunction/Lglobals.h
+@@ -53,7 +53,7 @@ using namespace std;
+ 
+ 
+ #include "Lcomplex.h"     //for complex numbers
+-typedef complex<Double> Complex;
++typedef lcalc::complex<Double> Complex;
+ 
+ #include "Lcommon.h"
+ 
diff --git a/pkgs/by-name/lc/lcalc/package.nix b/pkgs/by-name/lc/lcalc/package.nix
index 22f326219a47..37d39095b72b 100644
--- a/pkgs/by-name/lc/lcalc/package.nix
+++ b/pkgs/by-name/lc/lcalc/package.nix
@@ -19,12 +19,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-RxWZ7T0I9zV7jUVnL6jV/PxEoU32KY7Q1UsOL5Lonuc=";
   };
 
-  # workaround for vendored GCC 3.5 <complex>
-  # https://gitlab.com/sagemath/lcalc/-/issues/16
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-D_GLIBCXX_COMPLEX"
-    "-D_LIBCPP_COMPLEX"
-    "-D_LIBCPP___FWD_COMPLEX_H"
+  patches = [
+    # workaround for vendored GCC 3.5 <complex>
+    # https://gitlab.com/sagemath/lcalc/-/issues/16
+    ./complex-fixes.diff
   ];
 
   nativeBuildInputs = [
