From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] s2geometry: 0.9.0 -> 0.11.1
Date: Sun, 27 Oct 2024 03:48:24 +0000
Message-ID: <351558.patch.43fd10564f19@nixpkgs.nixlore.dev>
In-Reply-To: <351558@nixpkgs.nixlore.dev>
References: <351558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351558/commits/43fd10564f190d9416c59dc400e2e6ad17f6c058
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/s2geometry/compare/v0.9.0...v0.11.1

Changelog: https://github.com/google/s2geometry/releases/tag/v0.10.0
           https://github.com/google/s2geometry/releases/tag/v0.11.0
           https://github.com/google/s2geometry/releases/tag/v0.11.1
---
 pkgs/by-name/s2/s2geometry/package.nix | 52 ++++++++++++++++----------
 1 file changed, 33 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/s2/s2geometry/package.nix b/pkgs/by-name/s2/s2geometry/package.nix
index a8893b698a48..6fe6f47eb065 100644
--- a/pkgs/by-name/s2/s2geometry/package.nix
+++ b/pkgs/by-name/s2/s2geometry/package.nix
@@ -1,38 +1,52 @@
-{ stdenv, lib, fetchFromGitHub, fetchpatch, cmake, pkg-config, openssl, gtest }:
+{
+  abseil-cpp,
+  cmake,
+  fetchFromGitHub,
+  stdenv,
+  lib,
+  pkg-config,
+  openssl,
+}:
 
-stdenv.mkDerivation rec {
+let
+  cxxStandard = "17";
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "s2geometry";
-  version = "0.9.0";
+  version = "0.11.1";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "s2geometry";
-    rev = "v${version}";
-    sha256 = "1mx61bnn2f6bd281qlhn667q6yfg1pxzd2js88l5wpkqlfzzhfaz";
+    rev = "refs/tags/v${finalAttrs.version}";
+    sha256 = "sha256-VjgGcGgQlKmjUq+JU0JpyhOZ9pqwPcBUFEPGV9XoHc0=";
   };
 
-  patches = [
-    # Fix build https://github.com/google/s2geometry/issues/165
-    (fetchpatch {
-      url = "https://github.com/google/s2geometry/commit/a4dddf40647c68cd0104eafc31e9c8fb247a6308.patch";
-      sha256 = "0fp3w4bg7pgf5vv4vacp9g06rbqzhxc2fg6i5appp93q6phiinvi";
-    })
+  nativeBuildInputs = [
+    cmake
+    pkg-config
   ];
 
-  nativeBuildInputs = [ cmake pkg-config ];
-  buildInputs = [ openssl gtest ];
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD" cxxStandard)
+    # incompatible with our version of gtest
+    (lib.cmakeBool "BUILD_TESTS" false)
+  ];
+
+  buildInputs = [
+    openssl
+  ];
 
-  # Default of C++11 is too low for gtest.
-  # In newer versions of s2geometry this can be done with cmakeFlags.
-  postPatch = ''
-    substituteInPlace CMakeLists.txt --replace "CMAKE_CXX_STANDARD 11" "CMAKE_CXX_STANDARD 14"
-  '';
+  propagatedBuildInputs = [
+    (abseil-cpp.override { inherit cxxStandard; })
+  ];
 
   meta = with lib; {
+    changelog = "https://github.com/google/s2geometry/releases/tag/${lib.removePrefix "refs/tags/" finalAttrs.src.rev}";
     description = "Computational geometry and spatial indexing on the sphere";
     homepage = "http://s2geometry.io/";
     license = licenses.asl20;
     maintainers = [ maintainers.Thra11 ];
     platforms = platforms.linux;
   };
-}
+})
