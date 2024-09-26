From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xhtml1: migrate to by-name
Date: Thu, 26 Sep 2024 01:43:02 +0000
Message-ID: <344554.patch.c7309ba56a0c@nixpkgs.nixlore.dev>
In-Reply-To: <344554@nixpkgs.nixlore.dev>
References: <344554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344554/commits/c7309ba56a0c21c94987443379920d6b7e0801f7
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xh/xhtml1/package.nix            | 33 +++++++++++++++++++
 .../schemas/xml-dtd/xhtml1/default.nix        | 33 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 33 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/xh/xhtml1/package.nix
 delete mode 100644 pkgs/data/sgml+xml/schemas/xml-dtd/xhtml1/default.nix

diff --git a/pkgs/by-name/xh/xhtml1/package.nix b/pkgs/by-name/xh/xhtml1/package.nix
new file mode 100644
index 000000000000..9a81fbb6e1b4
--- /dev/null
+++ b/pkgs/by-name/xh/xhtml1/package.nix
@@ -0,0 +1,33 @@
+{ lib, stdenv, fetchurl, libxml2 }:
+
+stdenv.mkDerivation {
+  pname = "xhtml1";
+  version = "unstable-2002-08-01";
+
+  src = fetchurl {
+    url = "https://www.w3.org/TR/xhtml1/xhtml1.tgz";
+    sha256 = "0rr0d89i0z75qvjbm8il93bippx09hbmjwy0y2sj44n9np69x3hl";
+  };
+
+  nativeBuildInputs = [ libxml2 ];
+
+  installPhase =
+    ''
+      mkdir -p $out/xml/dtd/xhtml1
+      cp DTD/*.ent DTD/*.dtd $out/xml/dtd/xhtml1
+
+      # Generate an XML catalog.
+      cat=$out/xml/dtd/xhtml1/catalog.xml
+      xmlcatalog --noout --create $cat
+      grep PUBLIC DTD/*.soc | while read x; do
+          eval a=($x)
+          xmlcatalog --noout --add public "''${a[1]}" "''${a[2]}" $cat
+      done
+    ''; # */
+
+  meta = {
+    homepage = "https://www.w3.org/TR/xhtml1/";
+    description = "DTDs for XHTML 1.0, the Extensible HyperText Markup Language";
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/xhtml1/default.nix b/pkgs/data/sgml+xml/schemas/xml-dtd/xhtml1/default.nix
deleted file mode 100644
index 9a81fbb6e1b4..000000000000
--- a/pkgs/data/sgml+xml/schemas/xml-dtd/xhtml1/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib, stdenv, fetchurl, libxml2 }:
-
-stdenv.mkDerivation {
-  pname = "xhtml1";
-  version = "unstable-2002-08-01";
-
-  src = fetchurl {
-    url = "https://www.w3.org/TR/xhtml1/xhtml1.tgz";
-    sha256 = "0rr0d89i0z75qvjbm8il93bippx09hbmjwy0y2sj44n9np69x3hl";
-  };
-
-  nativeBuildInputs = [ libxml2 ];
-
-  installPhase =
-    ''
-      mkdir -p $out/xml/dtd/xhtml1
-      cp DTD/*.ent DTD/*.dtd $out/xml/dtd/xhtml1
-
-      # Generate an XML catalog.
-      cat=$out/xml/dtd/xhtml1/catalog.xml
-      xmlcatalog --noout --create $cat
-      grep PUBLIC DTD/*.soc | while read x; do
-          eval a=($x)
-          xmlcatalog --noout --add public "''${a[1]}" "''${a[2]}" $cat
-      done
-    ''; # */
-
-  meta = {
-    homepage = "https://www.w3.org/TR/xhtml1/";
-    description = "DTDs for XHTML 1.0, the Extensible HyperText Markup Language";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6974b6433fe5..9bb662704514 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27843,8 +27843,6 @@ with pkgs;
 
   wqy_zenhei = callPackage ../data/fonts/wqy-zenhei { };
 
-  xhtml1 = callPackage ../data/sgml+xml/schemas/xml-dtd/xhtml1 { };
-
   xits-math = callPackage ../data/fonts/xits-math { };
 
   xkcd-font = callPackage ../data/fonts/xkcd-font { };
