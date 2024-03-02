From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] giflib: add some key reverse-dependencies to passthru.tests
Date: Sat, 02 Mar 2024 22:02:00 +0000
Message-ID: <292893.patch.0c562a223ac6@nixpkgs.nixlore.dev>
In-Reply-To: <292893@nixpkgs.nixlore.dev>
References: <292893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292893/commits/0c562a223ac6fb0df6792171fe8eb21749552f74
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/giflib/default.nix | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/development/libraries/giflib/default.nix b/pkgs/development/libraries/giflib/default.nix
index 8c8a587ed548..696082f65190 100644
--- a/pkgs/development/libraries/giflib/default.nix
+++ b/pkgs/development/libraries/giflib/default.nix
@@ -3,6 +3,17 @@
 , fetchurl
 , fetchpatch
 , fixDarwinDylibNames
+
+# for passthru.tests
+, SDL2_image
+, SDL_image
+, gdal
+, imlib2
+, leptonica
+, libjxl
+, libwebp
+, openimageio
+, openjdk
 , pkgsStatic
 }:
 
@@ -58,6 +69,17 @@ stdenv.mkDerivation rec {
 
   passthru.tests = {
     static = pkgsStatic.giflib;
+    libwebp = libwebp.override { gifSupport = true; };
+    inherit
+      SDL2_image
+      SDL_image
+      gdal
+      imlib2
+      leptonica
+      libjxl
+      openimageio
+      openjdk
+    ;
   };
 
   meta = {
