From: "Joshua Trees" <me@jtrees.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fuzzel: support building with librsvg backend
Date: Sun, 17 Nov 2024 02:12:22 +0000
Message-ID: <356621.patch.b5c19b4cb003@nixpkgs.nixlore.dev>
In-Reply-To: <356621@nixpkgs.nixlore.dev>
References: <356621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356621/commits/b5c19b4cb003f63674669203db7254ec5f480e56
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fuzzel/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fu/fuzzel/package.nix b/pkgs/by-name/fu/fuzzel/package.nix
index 96c363f6cf92..1944c91ba064 100644
--- a/pkgs/by-name/fu/fuzzel/package.nix
+++ b/pkgs/by-name/fu/fuzzel/package.nix
@@ -13,14 +13,16 @@
 , tllist
 , fcft
 , enableCairo ? true
-, svgSupport ? true
 , pngSupport ? true
-# Optional dependencies
+, svgSupport ? true
+, svgBackend ? "nanosvg" # alternative: "librsvg"
+  # Optional dependencies
 , cairo
 , libpng
+, librsvg
 }:
 
-assert svgSupport -> enableCairo;
+assert (svgSupport && svgBackend == "nanosvg") -> enableCairo;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fuzzel";
@@ -54,14 +56,15 @@ stdenv.mkDerivation (finalAttrs: {
     tllist
     fcft
   ] ++ lib.optional enableCairo cairo
-    ++ lib.optional pngSupport libpng;
+  ++ lib.optional pngSupport libpng
+  ++ lib.optional (svgSupport && svgBackend == "librsvg") librsvg;
 
   mesonBuildType = "release";
 
   mesonFlags = [
-    "-Denable-cairo=${if enableCairo then "enabled" else "disabled"}"
-    "-Dpng-backend=${if pngSupport then "libpng" else "none"}"
-    "-Dsvg-backend=${if svgSupport then "nanosvg" else "none"}"
+    (lib.mesonEnable "enable-cairo" enableCairo)
+    (lib.mesonOption "png-backend" (if pngSupport then "libpng" else "none"))
+    (lib.mesonOption "svg-backend" (if svgSupport then svgBackend else "none"))
   ];
 
   meta = with lib; {
