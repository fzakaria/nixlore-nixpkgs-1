From: "MidAutumnMoon" <me@418.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libavif: properly enable libsharpyuv support
Date: Wed, 08 Jan 2025 14:43:34 +0000
Message-ID: <372154.patch.45c19f2b0674@nixpkgs.nixlore.dev>
In-Reply-To: <372154@nixpkgs.nixlore.dev>
References: <372154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372154/commits/45c19f2b0674fb1345336cdde36fc71c7c1fb523
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise `avifenc --sharpyuv --yuv 420` will fail to convert YUV.
---
 pkgs/by-name/li/libavif/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libavif/package.nix b/pkgs/by-name/li/libavif/package.nix
index 00273ae753f1..dccc2db404d9 100644
--- a/pkgs/by-name/li/libavif/package.nix
+++ b/pkgs/by-name/li/libavif/package.nix
@@ -8,6 +8,7 @@
   zlib,
   libpng,
   libjpeg,
+  libwebp,
   dav1d,
   libyuv,
   gdk-pixbuf,
@@ -39,6 +40,7 @@ stdenv.mkDerivation rec {
     "-DAVIF_CODEC_AOM_DECODE=OFF"
     "-DAVIF_BUILD_APPS=ON"
     "-DAVIF_BUILD_GDK_PIXBUF=ON"
+    "-DAVIF_LIBSHARPYUV=SYSTEM"
   ];
 
   nativeBuildInputs = [
@@ -53,6 +55,7 @@ stdenv.mkDerivation rec {
     zlib
     libpng
     libjpeg
+    libwebp
   ];
 
   propagatedBuildInputs = [
