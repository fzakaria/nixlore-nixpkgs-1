From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpsoffice: pin on freetype 2.13.0 to avoid bold font issue
Date: Fri, 12 Jan 2024 17:11:40 +0000
Message-ID: <280541.patch.9b24eada6330@nixpkgs.nixlore.dev>
In-Reply-To: <280541@nixpkgs.nixlore.dev>
References: <280541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280541/commits/9b24eada63306b1440b2cac7fcda2fa0b0bf95c1
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix: https://github.com/NixOS/nixpkgs/issues/279314
---
 pkgs/applications/office/wpsoffice/default.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/office/wpsoffice/default.nix b/pkgs/applications/office/wpsoffice/default.nix
index d336b9cd5ba5..de5f55ed2a60 100644
--- a/pkgs/applications/office/wpsoffice/default.nix
+++ b/pkgs/applications/office/wpsoffice/default.nix
@@ -16,9 +16,22 @@
 , xorg
 , cups
 , pango
+, freetype
 , useChineseVersion ? false
 }:
-
+let
+  # Bold font rendered abnormally when use freetype > 2.13.0
+  # Pin on 2.13.0 until upstream fixes this issue
+  # https://github.com/NixOS/nixpkgs/issues/279314
+  freetype-wps = freetype.overrideAttrs (old: {
+    pname = "freetype-wps";
+    version = "2.13.0";
+    src = fetchurl {
+      url = "mirror://savannah/freetype/freetype-2.13.0.tar.xz";
+      hash = "sha256-XuI6vQR2NsJLLUPGYl3K/GZmHRrKZN7J4NBd8pWSYkw=";
+    };
+  });
+in
 stdenv.mkDerivation rec {
   pname = "wpsoffice";
   version = "11.1.0.11711";
@@ -89,6 +102,7 @@ stdenv.mkDerivation rec {
   '';
 
   preFixup = ''
+    ln -s ${freetype-wps}/lib/libfreetype.so.* $out/opt/kingsoft/wps-office/office6/
     # The following libraries need libtiff.so.5, but nixpkgs provides libtiff.so.6
     patchelf --replace-needed libtiff.so.5 libtiff.so $out/opt/kingsoft/wps-office/office6/{libpdfmain.so,libqpdfpaint.so,qt/plugins/imageformats/libqtiff.so,addons/pdfbatchcompression/libpdfbatchcompressionapp.so}
     # dlopen dependency
