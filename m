From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docbook-5: migrate to by-name
Date: Thu, 24 Oct 2024 21:42:13 +0000
Message-ID: <351036.patch.b4cc7f7da8d8@nixpkgs.nixlore.dev>
In-Reply-To: <351036@nixpkgs.nixlore.dev>
References: <351036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351036/commits/b4cc7f7da8d849b4e3690c5eddaac76b9c00e1df
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docbook-5/package.nix         | 36 +++++++++++++++++++
 .../sgml+xml/schemas/docbook-5.0/default.nix  | 36 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 37 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/do/docbook-5/package.nix
 delete mode 100644 pkgs/data/sgml+xml/schemas/docbook-5.0/default.nix

diff --git a/pkgs/by-name/do/docbook-5/package.nix b/pkgs/by-name/do/docbook-5/package.nix
new file mode 100644
index 000000000000..89439f0b8e08
--- /dev/null
+++ b/pkgs/by-name/do/docbook-5/package.nix
@@ -0,0 +1,36 @@
+{ lib, stdenv, fetchurl, unzip }:
+
+stdenv.mkDerivation rec {
+  pname = "docbook5";
+  version = "5.0.1";
+
+  src = fetchurl {
+    url = "http://www.docbook.org/xml/${version}/docbook-${version}.zip";
+    sha256 = "1iz3hq1lqgnshvlz4j9gvh4jy1ml74qf90vqf2ikbq0h4i2xzybs";
+  };
+
+  nativeBuildInputs = [ unzip ];
+
+  installPhase =
+    ''
+      dst=$out/share/xml/docbook-5.0
+      mkdir -p $dst
+      cp -prv * $dst/
+
+      substituteInPlace $dst/catalog.xml --replace 'uri="' "uri=\"$dst/"
+
+      rm -rf $dst/docs $dst/ChangeLog
+
+      # Backwards compatibility. Will remove eventually.
+      mkdir -p $out/xml/rng $out/xml/dtd
+      ln -s $dst/rng $out/xml/rng/docbook
+      ln -s $dst/dtd $out/xml/dtd/docbook
+    '';
+
+  meta = {
+    description = "Schemas for DocBook 5.0, a semantic markup language for technical documentation";
+    homepage = "https://docbook.org/xml/5.0/";
+    maintainers = [ ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/data/sgml+xml/schemas/docbook-5.0/default.nix b/pkgs/data/sgml+xml/schemas/docbook-5.0/default.nix
deleted file mode 100644
index 89439f0b8e08..000000000000
--- a/pkgs/data/sgml+xml/schemas/docbook-5.0/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib, stdenv, fetchurl, unzip }:
-
-stdenv.mkDerivation rec {
-  pname = "docbook5";
-  version = "5.0.1";
-
-  src = fetchurl {
-    url = "http://www.docbook.org/xml/${version}/docbook-${version}.zip";
-    sha256 = "1iz3hq1lqgnshvlz4j9gvh4jy1ml74qf90vqf2ikbq0h4i2xzybs";
-  };
-
-  nativeBuildInputs = [ unzip ];
-
-  installPhase =
-    ''
-      dst=$out/share/xml/docbook-5.0
-      mkdir -p $dst
-      cp -prv * $dst/
-
-      substituteInPlace $dst/catalog.xml --replace 'uri="' "uri=\"$dst/"
-
-      rm -rf $dst/docs $dst/ChangeLog
-
-      # Backwards compatibility. Will remove eventually.
-      mkdir -p $out/xml/rng $out/xml/dtd
-      ln -s $dst/rng $out/xml/rng/docbook
-      ln -s $dst/dtd $out/xml/dtd/docbook
-    '';
-
-  meta = {
-    description = "Schemas for DocBook 5.0, a semantic markup language for technical documentation";
-    homepage = "https://docbook.org/xml/5.0/";
-    maintainers = [ ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b1f8067bb7ee..ff67f930aaf8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26838,7 +26838,7 @@ with pkgs;
   dm-sans = callPackage ../data/fonts/dm-sans { };
   dns-root-data = callPackage ../data/misc/dns-root-data { };
 
-  docbook5 = callPackage ../data/sgml+xml/schemas/docbook-5.0 { };
+  docbook5 = docbook-5;
 
   docbook_sgml_dtd_31 = callPackage ../data/sgml+xml/schemas/sgml-dtd/docbook/3.1.nix { };
 
