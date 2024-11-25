From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.taco: fix build
Date: Mon, 25 Nov 2024 09:26:30 +0000
Message-ID: <358929.patch.31efc3ee347f@nixpkgs.nixlore.dev>
In-Reply-To: <358929@nixpkgs.nixlore.dev>
References: <358929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358929/commits/31efc3ee347f57ff5363581dedb933d0020faf6d
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taco/package.nix | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ta/taco/package.nix b/pkgs/by-name/ta/taco/package.nix
index f78e535e80ec..e80d2b7e3b1b 100644
--- a/pkgs/by-name/ta/taco/package.nix
+++ b/pkgs/by-name/ta/taco/package.nix
@@ -1,11 +1,12 @@
 {
   stdenv,
   lib,
-  fetchgit,
+  fetchFromGitHub,
   cmake,
+  python3,
   llvmPackages,
   enablePython ? false,
-  python ? null,
+  python ? python3,
 }:
 
 let
@@ -13,21 +14,31 @@ let
     p: with p; [
       numpy
       scipy
+      distutils
     ]
   );
 
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "taco";
   version = "unstable-2022-08-02";
 
-  src = fetchgit {
-    url = "https://github.com/tensor-compiler/${pname}.git";
+  src = fetchFromGitHub {
+    owner = "tensor-compiler";
+    repo = "taco";
     rev = "2b8ece4c230a5f0f0a74bc6f48e28edfb6c1c95e";
     fetchSubmodules = true;
     hash = "sha256-PnBocyRLiLALuVS3Gkt/yJeslCMKyK4zdsBI8BFaTSg=";
   };
 
+  src-new-pybind11 = python.pkgs.pybind11.src;
+
+  postPatch = ''
+    rm -rf python_bindings/pybind11/*
+    cp -r ${finalAttrs.src-new-pybind11}/* python_bindings/pybind11
+    find python_bindings/pybind11 -exec chmod +w {} \;
+  '';
+
   # Remove test cases from cmake build as they violate modern C++ expectations
   patches = [ ./taco.patch ];
 
@@ -60,4 +71,4 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/tensor-compiler/taco";
     maintainers = [ lib.maintainers.sheepforce ];
   };
-}
+})
