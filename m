From: "Petr Hodina" <petr.hodina@luxonis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pangolin: Use libtiff.out as buildInput, finalAttrs and cmakeBool
Date: Fri, 28 Mar 2025 12:14:13 +0000
Message-ID: <393990.patch.7b7f0508e83f@nixpkgs.nixlore.dev>
In-Reply-To: <393990@nixpkgs.nixlore.dev>
References: <393990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393990/commits/7b7f0508e83f07fd48d07796585cc7d16489f961
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pangolin/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/pangolin/default.nix b/pkgs/development/libraries/pangolin/default.nix
index c53c31e32c1e..bb9116110454 100644
--- a/pkgs/development/libraries/pangolin/default.nix
+++ b/pkgs/development/libraries/pangolin/default.nix
@@ -17,14 +17,14 @@
   Cocoa,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pangolin";
   version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "stevenlovegrove";
     repo = "Pangolin";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-B5YuNcJZHjR3dlVs66rySi68j29O3iMtlQvCjTUZBeY=";
   };
 
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
       ffmpeg
       libjpeg
       libpng
-      libtiff
+      libtiff.out
       eigen
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
   # The tests use cmake's findPackage to find the installed version of
   # pangolin, which isn't what we want (or available).
   doCheck = false;
-  cmakeFlags = [ "-DBUILD_TESTS=OFF" ];
+  cmakeFlags = [ (lib.cmakeBool "BUILD_TESTS" false) ];
 
   meta = {
     description = "Lightweight portable rapid development library for managing OpenGL display / interaction and abstracting video input";
@@ -72,4 +72,4 @@ stdenv.mkDerivation rec {
     maintainers = [ ];
     platforms = lib.platforms.all;
   };
-}
+})
