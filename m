From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] gz-utils: enable tests
Date: Fri, 25 Apr 2025 14:14:31 +0000
Message-ID: <401775.patch.827ee2a582a8@nixpkgs.nixlore.dev>
In-Reply-To: <401775@nixpkgs.nixlore.dev>
References: <401775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401775/commits/827ee2a582a862974353f91707c2a334a5326447
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gz-utils/package.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/by-name/gz/gz-utils/package.nix b/pkgs/by-name/gz/gz-utils/package.nix
index a0ea9a3818e6..1cea15d62385 100644
--- a/pkgs/by-name/gz/gz-utils/package.nix
+++ b/pkgs/by-name/gz/gz-utils/package.nix
@@ -10,6 +10,10 @@
   # buildInputs
   cli11,
   spdlog,
+
+  # checkInputs
+  python3,
+  gtest,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "gz-utils";
@@ -22,6 +26,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-fYzysdB608jfMb/EbqiGD4hXmPxcaVTUrt9Wx0dBlto=";
   };
 
+  # Remove vendored gtest, use nixpkgs' version instead.
+  postPatch = ''
+    rm -r test/gtest_vendor
+
+    substituteInPlace test/CMakeLists.txt --replace-fail \
+      "add_subdirectory(gtest_vendor)" "# add_subdirectory(gtest_vendor)"
+  '';
+
   nativeBuildInputs = [
     cmake
     gz-cmake
@@ -39,6 +51,13 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "GZ_UTILS_VENDOR_CLI11" false)
   ];
 
+  checkInputs = [
+    python3
+    gtest
+  ];
+
+  doCheck = true;
+
   meta = {
     description = "General purpose utility classes and functions for the Gazebo libraries";
     homepage = "https://gazebosim.org/home";
