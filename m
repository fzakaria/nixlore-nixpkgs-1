From: "emaryn" <197520219+emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] xtensor: 0.25.0 -> 0.26.0
Date: Thu, 05 Jun 2025 18:53:19 +0000
Message-ID: <414307.patch.01ef7f25bd9d@nixpkgs.nixlore.dev>
In-Reply-To: <414307@nixpkgs.nixlore.dev>
References: <414307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414307/commits/01ef7f25bd9d531292e9d06a0fb89d184b801034
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...001-Fix-clang-build-errors-on-darwin.patch | 66 -------------------
 pkgs/by-name/xt/xtensor/package.nix           | 11 ++--
 2 files changed, 4 insertions(+), 73 deletions(-)
 delete mode 100644 pkgs/by-name/xt/xtensor/0001-Fix-clang-build-errors-on-darwin.patch

diff --git a/pkgs/by-name/xt/xtensor/0001-Fix-clang-build-errors-on-darwin.patch b/pkgs/by-name/xt/xtensor/0001-Fix-clang-build-errors-on-darwin.patch
deleted file mode 100644
index 3636d2bd1431..000000000000
--- a/pkgs/by-name/xt/xtensor/0001-Fix-clang-build-errors-on-darwin.patch
+++ /dev/null
@@ -1,66 +0,0 @@
-From 475bedb15252a3732683f3a62c45cc3f1abbab5c Mon Sep 17 00:00:00 2001
-From: Mykola Vankovych <mykola.vankovych@biodataanalysis.de>
-Date: Tue, 14 Jan 2025 16:48:47 +0100
-Subject: [PATCH] Added fixes for building with clang 19 (more strict template
- matching rules)
-
----
- include/xtensor/xexpression_traits.hpp | 7 +++----
- include/xtensor/xstorage.hpp           | 4 ++--
- include/xtensor/xutils.hpp             | 3 ++-
- 3 files changed, 7 insertions(+), 7 deletions(-)
-
-diff --git a/include/xtensor/xexpression_traits.hpp b/include/xtensor/xexpression_traits.hpp
-index 205de67a5..2f84ae234 100644
---- a/include/xtensor/xexpression_traits.hpp
-+++ b/include/xtensor/xexpression_traits.hpp
-@@ -103,16 +103,15 @@ namespace xt
-             using type = xarray<T, L>;
-         };
- 
--#if defined(__GNUC__) && (__GNUC__ > 6)
--#if __cplusplus == 201703L
-+// Workaround for rebind_container problems when C++17 feature is enabled
-+#ifdef __cpp_template_template_args
-         template <template <class, std::size_t, class, bool> class S, class X, std::size_t N, class A, bool Init>
-         struct xtype_for_shape<S<X, N, A, Init>>
-         {
-             template <class T, layout_type L>
-             using type = xarray<T, L>;
-         };
--#endif  // __cplusplus == 201703L
--#endif  // __GNUC__ && (__GNUC__ > 6)
-+#endif  // __cpp_template_template_args
- 
-         template <template <class, std::size_t> class S, class X, std::size_t N>
-         struct xtype_for_shape<S<X, N>>
-diff --git a/include/xtensor/xstorage.hpp b/include/xtensor/xstorage.hpp
-index ac179a852..fec8e10f3 100644
---- a/include/xtensor/xstorage.hpp
-+++ b/include/xtensor/xstorage.hpp
-@@ -1637,8 +1637,8 @@ namespace xt
-         return !(lhs < rhs);
-     }
- 
--// Workaround for rebind_container problems on GCC 8 with C++17 enabled
--#if defined(__GNUC__) && __GNUC__ > 6 && !defined(__clang__) && __cplusplus >= 201703L
-+// Workaround for rebind_container problems when C++17 feature is enabled
-+#ifdef __cpp_template_template_args
-     template <class X, class T, std::size_t N>
-     struct rebind_container<X, aligned_array<T, N>>
-     {
-diff --git a/include/xtensor/xutils.hpp b/include/xtensor/xutils.hpp
-index 9844b0ba7..b8c818efd 100644
---- a/include/xtensor/xutils.hpp
-+++ b/include/xtensor/xutils.hpp
-@@ -1023,7 +1023,8 @@ namespace xt
-         using type = C<X, allocator>;
-     };
- 
--#if defined(__GNUC__) && __GNUC__ > 6 && !defined(__clang__) && __cplusplus >= 201703L
-+// Workaround for rebind_container problems when C++17 feature is enabled
-+#ifdef __cpp_template_template_args
-     template <class X, class T, std::size_t N>
-     struct rebind_container<X, std::array<T, N>>
-     {
-
diff --git a/pkgs/by-name/xt/xtensor/package.nix b/pkgs/by-name/xt/xtensor/package.nix
index 9daa6659a6f8..3a47f4ce30f2 100644
--- a/pkgs/by-name/xt/xtensor/package.nix
+++ b/pkgs/by-name/xt/xtensor/package.nix
@@ -13,18 +13,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xtensor";
-  version = "0.25.0";
+  version = "0.26.0";
 
   src = fetchFromGitHub {
     owner = "xtensor-stack";
     repo = "xtensor";
-    rev = finalAttrs.version;
-    hash = "sha256-hVfdtYcJ6mzqj0AUu6QF9aVKQGYKd45RngY6UN3yOH4=";
+    tag = finalAttrs.version;
+    hash = "sha256-gAGLb5NPT4jiIpXONqY+kalxKCFKFXlNqbM79x1lTKE=";
   };
 
-  # See https://github.com/xtensor-stack/xtensor/pull/2821
-  patches = lib.optionals stdenv.cc.isClang [ ./0001-Fix-clang-build-errors-on-darwin.patch ];
-
   nativeBuildInputs = [
     cmake
   ];
@@ -42,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "XTENSOR_CHECK_DIMENSION" enableBoundChecks)
   ];
 
-  doCheck = true;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   nativeCheckInputs = [
     doctest
   ];
