From: "linsui" <linsui@inbox.lv>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/30] po4a: 0.62 -> 0.71
Date: Fri, 03 May 2024 07:52:48 +0000
Message-ID: <308738.patch.eedad4f06d6f@nixpkgs.nixlore.dev>
In-Reply-To: <308738@nixpkgs.nixlore.dev>
References: <308738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308738/commits/eedad4f06d6f5ea989bd4fa1da7aa90d1bd6190b
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/perl-modules/Po4a/default.nix | 26 +++++++------------
 1 file changed, 9 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/perl-modules/Po4a/default.nix b/pkgs/development/perl-modules/Po4a/default.nix
index e73874749705..0994d662f8b4 100644
--- a/pkgs/development/perl-modules/Po4a/default.nix
+++ b/pkgs/development/perl-modules/Po4a/default.nix
@@ -6,7 +6,7 @@
 , gettext
 , libxslt
 , glibcLocales
-, docbook_xml_dtd_412
+, docbook_xml_dtd_45
 , docbook_sgml_dtd_41
 , opensp
 , bash
@@ -19,28 +19,19 @@
 , UnicodeLineBreak
 , PodParser
 , YAMLTiny
-, fetchpatch
+, SyntaxKeywordTry
 , writeShellScriptBin
 }:
 
 buildPerlPackage rec {
   pname = "po4a";
-  version = "0.62";
+  version = "0.71";
 
   src = fetchurl {
     url = "https://github.com/mquinson/po4a/releases/download/v${version}/po4a-${version}.tar.gz";
-    sha256 = "0eb510a66f59de68cf7a205342036cc9fc08b39334b91f1456421a5f3359e68b";
+    hash = "sha256-xXJAHknMEXV8bTBgkW/ftagzJR7R1K65ibZnBLzyg/k=";
   };
 
-  patches = [
-    (fetchpatch {
-      # make devdoc output reproducible
-      # https://github.com/mquinson/po4a/pull/387
-      url = "https://github.com/mquinson/po4a/commit/df7433b58f6570558d44b6aac885c2a8f7862e51.patch";
-      sha256 = "9MVkYiItR2P3PBCUc4OhEOUHQuLqTWUYtYlZ3L8miC8=";
-    })
-  ];
-
   strictDeps = true;
 
   nativeBuildInputs =
@@ -58,7 +49,7 @@ buildPerlPackage rec {
       docbook_xsl
       docbook_xsl_ns
       ModuleBuild
-      docbook_xml_dtd_412
+      docbook_xml_dtd_45
       docbook_sgml_dtd_41
       opensp
       kpsewhich-stub
@@ -74,12 +65,13 @@ buildPerlPackage rec {
     UnicodeLineBreak
     PodParser
     YAMLTiny
+    SyntaxKeywordTry
   ];
 
   buildInputs = [ bash ];
 
   LC_ALL = "en_US.UTF-8";
-  SGML_CATALOG_FILES = "${docbook_xml_dtd_412}/xml/dtd/docbook/catalog.xml";
+  SGML_CATALOG_FILES = "${docbook_xml_dtd_45}/xml/dtd/docbook/catalog.xml";
 
   preConfigure = ''
     touch Makefile.PL
@@ -101,7 +93,7 @@ buildPerlPackage rec {
   doCheck = (!stdenv.hostPlatform.isMusl) && (!stdenv.hostPlatform.isDarwin);
 
   checkPhase = ''
-    export SGML_CATALOG_FILES=${docbook_sgml_dtd_41}/sgml/dtd/docbook-4.1/docbook.cat
+    export SGML_CATALOG_FILES=${docbook_sgml_dtd_41}/sgml/dtd/docbook-4.5/catalog.xml
     ./Build test
   '';
 
@@ -115,6 +107,6 @@ buildPerlPackage rec {
   meta = {
     description = "Tools for helping translation of documentation";
     homepage = "https://po4a.org";
-    license = with lib.licenses; [ gpl2Only ];
+    license = with lib.licenses; [ gpl2Plus ];
   };
 }
