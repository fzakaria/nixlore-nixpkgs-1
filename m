From: "Hoang Nguyen" <folliekazetani@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] chafa: enable support for avif, jxl and svg image formats
Date: Tue, 31 Dec 2024 11:27:13 +0000
Message-ID: <369630.patch.6630f7894f33@nixpkgs.nixlore.dev>
In-Reply-To: <369630@nixpkgs.nixlore.dev>
References: <369630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369630/commits/6630f7894f33f01ea34c9b1b172691ea8c531d4c
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/chafa/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/chafa/default.nix b/pkgs/tools/misc/chafa/default.nix
index 23954dc67596..57f41951e97f 100644
--- a/pkgs/tools/misc/chafa/default.nix
+++ b/pkgs/tools/misc/chafa/default.nix
@@ -7,12 +7,14 @@
   libtool,
   pkg-config,
   which,
+  libavif,
+  libjxl,
+  librsvg,
   libxslt,
   libxml2,
   docbook_xml_dtd_412,
   docbook_xsl,
   glib,
-  imagemagick,
   Foundation,
 }:
 
@@ -41,8 +43,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     glib
-    imagemagick
-  ] ++ lib.optional stdenv.hostPlatform.isDarwin Foundation;
+    libavif
+    libjxl
+    librsvg
+  ];
 
   patches = [ ./xmlcatalog_patch.patch ];
 
@@ -56,9 +60,6 @@ stdenv.mkDerivation rec {
     "--with-xml-catalog=${docbook_xml_dtd_412}/xml/dtd/docbook/catalog.xml"
   ];
 
-  # https://github.com/NixOS/nixpkgs/pull/240893#issuecomment-1635347507
-  NIX_LDFLAGS = [ "-lwebp" ];
-
   meta = with lib; {
     description = "Terminal graphics for the 21st century";
     homepage = "https://hpjansson.org/chafa/";
