From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] po4a: format
Date: Wed, 20 Nov 2024 22:20:54 +0000
Message-ID: <357685.patch.e61cded72151@nixpkgs.nixlore.dev>
In-Reply-To: <357685@nixpkgs.nixlore.dev>
References: <357685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357685/commits/e61cded72151db65d0d067884b011259d6e91b7a
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/perl-modules/Po4a/default.nix | 76 ++++++++++---------
 1 file changed, 39 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/perl-modules/Po4a/default.nix b/pkgs/development/perl-modules/Po4a/default.nix
index dee562e6820c..1fae36dfcb77 100644
--- a/pkgs/development/perl-modules/Po4a/default.nix
+++ b/pkgs/development/perl-modules/Po4a/default.nix
@@ -1,27 +1,28 @@
-{ stdenv
-, lib
-, fetchurl
-, docbook_xsl
-, docbook_xsl_ns
-, gettext
-, libxslt
-, glibcLocales
-, docbook_xml_dtd_45
-, docbook_sgml_dtd_41
-, opensp
-, bash
-, fetchpatch
-, perl
-, buildPerlPackage
-, ModuleBuild
-, TextWrapI18N
-, LocaleGettext
-, SGMLSpm
-, UnicodeLineBreak
-, PodParser
-, YAMLTiny
-, SyntaxKeywordTry
-, writeShellScriptBin
+{
+  stdenv,
+  lib,
+  fetchurl,
+  docbook_xsl,
+  docbook_xsl_ns,
+  gettext,
+  libxslt,
+  glibcLocales,
+  docbook_xml_dtd_45,
+  docbook_sgml_dtd_41,
+  opensp,
+  bash,
+  fetchpatch,
+  perl,
+  buildPerlPackage,
+  ModuleBuild,
+  TextWrapI18N,
+  LocaleGettext,
+  SGMLSpm,
+  UnicodeLineBreak,
+  PodParser,
+  YAMLTiny,
+  SyntaxKeywordTry,
+  writeShellScriptBin,
 }:
 
 buildPerlPackage rec {
@@ -41,8 +42,7 @@ buildPerlPackage rec {
     # shellscript that suffices for the tests in t/fmt/tex/, i.e. it looks up
     # article.cls to an existing file, but doesn't find article-wrong.cls.
     let
-      kpsewhich-stub = writeShellScriptBin "kpsewhich"
-        ''[[ $1 = "article.cls" ]] && echo /dev/null'';
+      kpsewhich-stub = writeShellScriptBin "kpsewhich" ''[[ $1 = "article.cls" ]] && echo /dev/null'';
     in
     [
       gettext
@@ -62,19 +62,21 @@ buildPerlPackage rec {
       url = "https://github.com/mquinson/po4a/commit/28fe52651eb8096d97d6bd3a97b3168522ba5306.patch";
       hash = "sha256-QUXxkSzcnwRvU+2y2KoBXmtfE8qTZ2BV0StkJHqZehQ=";
     })
-    ];
+  ];
 
   # TODO: TermReadKey was temporarily removed from propagatedBuildInputs to unfreeze the build
-  propagatedBuildInputs = lib.optionals (!stdenv.hostPlatform.isMusl) [
-    TextWrapI18N
-  ] ++ [
-    LocaleGettext
-    SGMLSpm
-    UnicodeLineBreak
-    PodParser
-    YAMLTiny
-    SyntaxKeywordTry
-  ];
+  propagatedBuildInputs =
+    lib.optionals (!stdenv.hostPlatform.isMusl) [
+      TextWrapI18N
+    ]
+    ++ [
+      LocaleGettext
+      SGMLSpm
+      UnicodeLineBreak
+      PodParser
+      YAMLTiny
+      SyntaxKeywordTry
+    ];
 
   buildInputs = [ bash ];
 
