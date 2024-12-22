From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libyafaray: switch to openexr_3
Date: Sun, 22 Dec 2024 16:57:10 +0000
Message-ID: <367406.patch.016061732b57@nixpkgs.nixlore.dev>
In-Reply-To: <367406@nixpkgs.nixlore.dev>
References: <367406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367406/commits/016061732b57bc0ff098020e4debbc2b0b9ae6de
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libyafaray/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/li/libyafaray/package.nix b/pkgs/by-name/li/libyafaray/package.nix
index 3f6ba6312623..69d2aaad0466 100644
--- a/pkgs/by-name/li/libyafaray/package.nix
+++ b/pkgs/by-name/li/libyafaray/package.nix
@@ -2,7 +2,6 @@
   cmake,
   fetchFromGitHub,
   freetype,
-  ilmbase,
   lib,
   libjpeg,
   libtiff,
@@ -33,10 +32,6 @@ stdenv.mkDerivation {
       include/geometry/poly_double.h include/noise/noise_generator.h # gcc12
   '';
 
-  preConfigure = ''
-    NIX_CFLAGS_COMPILE+=" -isystem ${ilmbase.dev}/include/OpenEXR"
-  '';
-
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -44,7 +39,6 @@ stdenv.mkDerivation {
 
   buildInputs = [
     freetype
-    ilmbase
     libjpeg
     libtiff
     libxml2
