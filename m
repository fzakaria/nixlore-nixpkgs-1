From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xhtml1: adopt and fixup
Date: Thu, 26 Sep 2024 01:43:03 +0000
Message-ID: <344554.patch.d6f925d5e736@nixpkgs.nixlore.dev>
In-Reply-To: <344554@nixpkgs.nixlore.dev>
References: <344554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344554/commits/d6f925d5e7366f4a6f2137d47808bb9a9ab03ddf
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- finalAttrs
- use a versioned link
---
 pkgs/by-name/xh/xhtml1/package.nix | 55 +++++++++++++++++++++---------
 1 file changed, 38 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/xh/xhtml1/package.nix b/pkgs/by-name/xh/xhtml1/package.nix
index 9a81fbb6e1b4..ab1123b16cf6 100644
--- a/pkgs/by-name/xh/xhtml1/package.nix
+++ b/pkgs/by-name/xh/xhtml1/package.nix
@@ -1,33 +1,54 @@
-{ lib, stdenv, fetchurl, libxml2 }:
+{
+  lib,
+  fetchurl,
+  libxml2,
+  stdenv,
+}:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xhtml1";
-  version = "unstable-2002-08-01";
+  version = "20020801";
 
-  src = fetchurl {
-    url = "https://www.w3.org/TR/xhtml1/xhtml1.tgz";
-    sha256 = "0rr0d89i0z75qvjbm8il93bippx09hbmjwy0y2sj44n9np69x3hl";
-  };
+  src =
+    let
+      year = builtins.substring 0 4 finalAttrs.version;
+    in
+    fetchurl {
+      url = "https://www.w3.org/TR/${year}/REC-xhtml1-${finalAttrs.version}/xhtml1.tgz";
+      hash = "sha256-FI6ezLXJEiK18MBzWRdMoN8b10g0orrkxuV8EBNqIGc=";
+    };
 
   nativeBuildInputs = [ libxml2 ];
 
-  installPhase =
+  installPhase = lib.concatStringsSep "\n" [
+    ''
+      runHook preInstall
     ''
-      mkdir -p $out/xml/dtd/xhtml1
-      cp DTD/*.ent DTD/*.dtd $out/xml/dtd/xhtml1
 
-      # Generate an XML catalog.
-      cat=$out/xml/dtd/xhtml1/catalog.xml
-      xmlcatalog --noout --create $cat
+    ''
+      mkdir -p $out/xml/dtd/xhtml1/
+      cp DTD/*.ent DTD/*.dtd $out/xml/dtd/xhtml1/
+    ''
+    # Generate XML catalog
+    ''
+      catalog=$out/xml/dtd/xhtml1/catalog.xml
+      xmlcatalog --noout --create $catalog
       grep PUBLIC DTD/*.soc | while read x; do
-          eval a=($x)
-          xmlcatalog --noout --add public "''${a[1]}" "''${a[2]}" $cat
+        eval a=($x)
+        xmlcatalog --noout --add public "''${a[1]}" "''${a[2]}" $catalog
       done
-    ''; # */
+    ''
+
+    ''
+      runHook postInstall
+    ''
+  ];
 
   meta = {
     homepage = "https://www.w3.org/TR/xhtml1/";
     description = "DTDs for XHTML 1.0, the Extensible HyperText Markup Language";
+    license = lib.licenses.free; # https://www.w3.org/Consortium/Legal/copyright-software-19980720
+    maintainers = with lib.maintainers; [ AndersonTorres ];
     platforms = lib.platforms.unix;
   };
-}
+})
