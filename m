From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netpbm: unbreak on darwin
Date: Thu, 20 Mar 2025 14:53:12 +0000
Message-ID: <391581.patch.c17f0d331e91@nixpkgs.nixlore.dev>
In-Reply-To: <391581@nixpkgs.nixlore.dev>
References: <391581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391581/commits/c17f0d331e91cfed9c9b4e19b600a286400c09e2
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/netpbm/default.nix | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/graphics/netpbm/default.nix b/pkgs/tools/graphics/netpbm/default.nix
index d769f914ee5f..148c1b607961 100644
--- a/pkgs/tools/graphics/netpbm/default.nix
+++ b/pkgs/tools/graphics/netpbm/default.nix
@@ -6,6 +6,7 @@
   libjpeg,
   libpng,
   jbigkit,
+  enableJBigKit ? !stdenv.isDarwin,
   flex,
   zlib,
   perl,
@@ -41,15 +42,17 @@ stdenv.mkDerivation {
     makeWrapper
   ];
 
-  buildInputs = [
-    zlib
-    perl
-    libpng
-    libjpeg
-    libxml2
-    libtiff
-    jbigkit
-  ] ++ lib.optional enableX11 libX11;
+  buildInputs =
+    [
+      zlib
+      perl
+      libpng
+      libjpeg
+      libxml2
+      libtiff
+    ]
+    ++ lib.optional enableJBigKit jbigkit
+    ++ lib.optional enableX11 libX11;
 
   strictDeps = true;
 
@@ -86,7 +89,11 @@ stdenv.mkDerivation {
       echo "TIFFLIB_NEEDS_JPEG = N" >> config.mk
       echo "TIFFLIB_NEEDS_Z = N" >> config.mk
       echo "JPEGLIB = libjpeg.so" >> config.mk
+    ''
+    + lib.optionalString enableJBigKit ''
       echo "JBIGLIB = libjbig.a" >> config.mk
+    ''
+    + ''
       # Insecure
       echo "JASPERLIB = NONE" >> config.mk
 
