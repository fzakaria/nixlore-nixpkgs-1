From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libwebp: format
Date: Sun, 18 Aug 2024 23:34:45 +0000
Message-ID: <335702.patch.a9a9833f0178@nixpkgs.nixlore.dev>
In-Reply-To: <335702@nixpkgs.nixlore.dev>
References: <335702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335702/commits/a9a9833f0178b9f799de6fab9e3b236a25496296
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/libwebp/default.nix | 90 ++++++++++++-------
 1 file changed, 59 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/libraries/libwebp/default.nix b/pkgs/development/libraries/libwebp/default.nix
index f788a7f59b9c..cf2285c7368f 100644
--- a/pkgs/development/libraries/libwebp/default.nix
+++ b/pkgs/development/libraries/libwebp/default.nix
@@ -1,27 +1,39 @@
-{ lib, stdenv, fetchFromGitHub, autoreconfHook, libtool
-, threadingSupport ? true # multi-threading
-, openglSupport ? false, libglut, libGL, libGLU # OpenGL (required for vwebp)
-, pngSupport ? true, libpng # PNG image format
-, jpegSupport ? true, libjpeg # JPEG image format
-, tiffSupport ? true, libtiff # TIFF image format
-, gifSupport ? true, giflib # GIF image format
-, alignedSupport ? false # Force aligned memory operations
-, swap16bitcspSupport ? false # Byte swap for 16bit color spaces
-, experimentalSupport ? false # Experimental code
-, libwebpmuxSupport ? true # Build libwebpmux
-, libwebpdemuxSupport ? true # Build libwebpdemux
-, libwebpdecoderSupport ? true # Build libwebpdecoder
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  libtool,
+  threadingSupport ? true, # multi-threading
+  openglSupport ? false,
+  libglut,
+  libGL,
+  libGLU, # OpenGL (required for vwebp)
+  pngSupport ? true,
+  libpng, # PNG image format
+  jpegSupport ? true,
+  libjpeg, # JPEG image format
+  tiffSupport ? true,
+  libtiff, # TIFF image format
+  gifSupport ? true,
+  giflib, # GIF image format
+  alignedSupport ? false, # Force aligned memory operations
+  swap16bitcspSupport ? false, # Byte swap for 16bit color spaces
+  experimentalSupport ? false, # Experimental code
+  libwebpmuxSupport ? true, # Build libwebpmux
+  libwebpdemuxSupport ? true, # Build libwebpdemux
+  libwebpdecoderSupport ? true, # Build libwebpdecoder
 
-# for passthru.tests
-, gd
-, graphicsmagick
-, haskellPackages
-, imagemagick
-, imlib2
-, libjxl
-, opencv
-, python3
-, vips
+  # for passthru.tests
+  gd,
+  graphicsmagick,
+  haskellPackages,
+  imagemagick,
+  imlib2,
+  libjxl,
+  opencv,
+  python3,
+  vips,
 }:
 
 stdenv.mkDerivation rec {
@@ -29,10 +41,10 @@ stdenv.mkDerivation rec {
   version = "1.4.0";
 
   src = fetchFromGitHub {
-    owner  = "webmproject";
-    repo   = pname;
-    rev    = "v${version}";
-    hash   = "sha256-OR/VzKNn3mnwjf+G+RkEGAaaKrhVlAu1e2oTRwdsPj8=";
+    owner = "webmproject";
+    repo = "libwebp";
+    rev = "v${version}";
+    hash = "sha256-OR/VzKNn3mnwjf+G+RkEGAaaKrhVlAu1e2oTRwdsPj8=";
   };
 
   configureFlags = [
@@ -50,9 +62,17 @@ stdenv.mkDerivation rec {
     (lib.enableFeature libwebpdecoderSupport "libwebpdecoder")
   ];
 
-  nativeBuildInputs = [ autoreconfHook libtool ];
-  buildInputs = [ ]
-    ++ lib.optionals openglSupport [ libglut libGL libGLU ]
+  nativeBuildInputs = [
+    autoreconfHook
+    libtool
+  ];
+  buildInputs =
+    [ ]
+    ++ lib.optionals openglSupport [
+      libglut
+      libGL
+      libGLU
+    ]
     ++ lib.optionals pngSupport [ libpng ]
     ++ lib.optionals jpegSupport [ libjpeg ]
     ++ lib.optionals tiffSupport [ libtiff ]
@@ -61,7 +81,15 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   passthru.tests = {
-    inherit gd graphicsmagick imagemagick imlib2 libjxl opencv vips;
+    inherit
+      gd
+      graphicsmagick
+      imagemagick
+      imlib2
+      libjxl
+      opencv
+      vips
+      ;
     inherit (python3.pkgs) pillow imread;
     haskell-webp = haskellPackages.webp;
   };
