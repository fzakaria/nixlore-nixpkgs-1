From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lcalc: use libc++-compatible way of extending namespace std
Date: Fri, 03 Jan 2025 09:39:47 +0000
Message-ID: <370545.patch.02728a770190@nixpkgs.nixlore.dev>
In-Reply-To: <370545@nixpkgs.nixlore.dev>
References: <370545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370545/commits/02728a7701902878a1b171844321349e37546499
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lc/lcalc/libcxx-compat.patch | 30 +++++++++++++++++++++++
 pkgs/by-name/lc/lcalc/package.nix         |  8 ++----
 2 files changed, 32 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/lc/lcalc/libcxx-compat.patch

diff --git a/pkgs/by-name/lc/lcalc/libcxx-compat.patch b/pkgs/by-name/lc/lcalc/libcxx-compat.patch
new file mode 100644
index 000000000000..882dc2549475
--- /dev/null
+++ b/pkgs/by-name/lc/lcalc/libcxx-compat.patch
@@ -0,0 +1,30 @@
+diff --git a/src/libLfunction/Lcomplex.h b/src/libLfunction/Lcomplex.h
+index 363bbf4..ffecd70 100644
+--- a/src/libLfunction/Lcomplex.h
++++ b/src/libLfunction/Lcomplex.h
+@@ -56,8 +56,11 @@
+ #include <cmath>
+ #include <sstream>
+ 
+-namespace std
+-{
++#ifdef _LIBCPP_VERSION
++_LIBCPP_BEGIN_NAMESPACE_STD
++#else
++namespace std {
++#endif
+   // Forward declarations
+   template<typename _Tp> class complex;
+   template<> class complex<float>;
+@@ -1193,6 +1196,10 @@ namespace std
+   inline
+   complex<long double>::complex(const complex<double>& __z)
+   : _M_value(_ComplexT(__z._M_value)) { }
+-} // namespace std
++#ifdef _LIBCPP_VERSION
++_LIBCPP_END_NAMESPACE_STD
++#else
++}
++#endif
+ 
+ #endif	/* _CPP_COMPLEX */
diff --git a/pkgs/by-name/lc/lcalc/package.nix b/pkgs/by-name/lc/lcalc/package.nix
index 22f326219a47..f8fbf97b7483 100644
--- a/pkgs/by-name/lc/lcalc/package.nix
+++ b/pkgs/by-name/lc/lcalc/package.nix
@@ -19,13 +19,9 @@ stdenv.mkDerivation rec {
     hash = "sha256-RxWZ7T0I9zV7jUVnL6jV/PxEoU32KY7Q1UsOL5Lonuc=";
   };
 
-  # workaround for vendored GCC 3.5 <complex>
+  # workaround for vendored GCC <complex> on libc++
   # https://gitlab.com/sagemath/lcalc/-/issues/16
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-D_GLIBCXX_COMPLEX"
-    "-D_LIBCPP_COMPLEX"
-    "-D_LIBCPP___FWD_COMPLEX_H"
-  ];
+  patches = [ ./libcxx-compat.patch ];
 
   nativeBuildInputs = [
     autoreconfHook
