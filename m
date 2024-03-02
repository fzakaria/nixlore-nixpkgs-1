From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjpeg: add some key reverse-dependencies to passthru.tests
Date: Sat, 02 Mar 2024 22:28:56 +0000
Message-ID: <292898.patch.efe36d57537e@nixpkgs.nixlore.dev>
In-Reply-To: <292898@nixpkgs.nixlore.dev>
References: <292898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292898/commits/efe36d57537e76e47cfdf1ce43411f66978ed785
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/openjpeg/default.nix            | 25 ++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openjpeg/default.nix b/pkgs/development/libraries/openjpeg/default.nix
index d528e2fc0302..69c03a9e19b0 100644
--- a/pkgs/development/libraries/openjpeg/default.nix
+++ b/pkgs/development/libraries/openjpeg/default.nix
@@ -3,7 +3,18 @@
 , jpipLibSupport ? false # JPIP library & executables
 , jpipServerSupport ? false, curl, fcgi # JPIP Server
 , jdk
+
+# for passthru.tests
+, ffmpeg
+, gdal
+, gdcm
+, ghostscript
+, imagemagick
+, leptonica
+, mupdf
 , poppler
+, python3
+, vips
 }:
 
 let
@@ -67,7 +78,19 @@ stdenv.mkDerivation rec {
   passthru = {
     incDir = "openjpeg-${lib.versions.majorMinor version}";
     tests = {
-      inherit poppler;
+      ffmpeg = ffmpeg.override { withOpenjpeg = true; };
+      imagemagick = imagemagick.override { openjpegSupport = true; };
+      pillow = python3.pkgs.pillow;
+
+      inherit
+        gdal
+        gdcm
+        ghostscript
+        leptonica
+        mupdf
+        poppler
+        vips
+      ;
     };
   };
 
