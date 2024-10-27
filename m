From: "rczb" <rc-zb@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] docbook 5.0: refactor into docbook package
Date: Sun, 27 Oct 2024 17:01:09 +0000
Message-ID: <351706.patch.71352b140d0d@nixpkgs.nixlore.dev>
In-Reply-To: <351706@nixpkgs.nixlore.dev>
References: <351706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351706/commits/71352b140d0d1046376dcf8bc6377e0ac5fe7d98
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docbook/build-xml-rng.nix | 42 +++++++++++++++++++++
 pkgs/by-name/do/docbook/package.nix       |  6 +++
 pkgs/by-name/do/docbook/versions.nix      | 46 +++++++++++++++++++++++
 pkgs/by-name/do/docbook5/package.nix      | 36 ------------------
 pkgs/top-level/all-packages.nix           |  4 ++
 5 files changed, 98 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/do/docbook/build-xml-rng.nix
 create mode 100644 pkgs/by-name/do/docbook/package.nix
 create mode 100644 pkgs/by-name/do/docbook/versions.nix
 delete mode 100644 pkgs/by-name/do/docbook5/package.nix

diff --git a/pkgs/by-name/do/docbook/build-xml-rng.nix b/pkgs/by-name/do/docbook/build-xml-rng.nix
new file mode 100644
index 000000000000..1962c9d90586
--- /dev/null
+++ b/pkgs/by-name/do/docbook/build-xml-rng.nix
@@ -0,0 +1,42 @@
+{
+  version,
+  url ? "https://docs.oasis-open.org/docbook/docbook/v${version}/os/docbook-v${version}-os.zip",
+  hash,
+}:
+
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "docbook";
+  inherit version;
+
+  src = fetchurl {
+    inherit url hash;
+  };
+
+  nativeBuildInputs = [ unzip ];
+
+  sourceRoot = ".";
+
+  meta = {
+    description = "General purpose XML schema";
+    longDescription = ''
+      DocBook is general purpose XML schema particularly well suited to books and
+      papers about computer hardware and software (though it is by no means
+      limited to these applications).
+
+      The OASIS DocBook Technical Committee maintains the DocBook schema.
+      Starting with V5.0, DocBook is normatively available as a RELAX NG Schema
+      (with some additional Schematron assertions).
+    '';
+    homepage = "https://docbook.org/";
+    license = "DocBook-Schema";
+    maintainers = with lib.maintainers; [ rc-zb ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/do/docbook/package.nix b/pkgs/by-name/do/docbook/package.nix
new file mode 100644
index 000000000000..21adefbc9ddc
--- /dev/null
+++ b/pkgs/by-name/do/docbook/package.nix
@@ -0,0 +1,6 @@
+{
+  callPackage,
+  releaseVersion ? "5.0",
+}:
+
+(callPackage ./versions.nix { }).${releaseVersion}
diff --git a/pkgs/by-name/do/docbook/versions.nix b/pkgs/by-name/do/docbook/versions.nix
new file mode 100644
index 000000000000..a2b287aafd5c
--- /dev/null
+++ b/pkgs/by-name/do/docbook/versions.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  callPackage,
+}:
+let
+  makeDocBookVersion =
+    era: pkgInfo: callPackage (import (lib.path.append ./. ("build-" + era + ".nix")) pkgInfo) { };
+in
+{
+  "5.0" =
+    (makeDocBookVersion "xml-rng" rec {
+      version = "5.0.1";
+      url = "https://docbook.org/xml/${version}/docbook-${version}.zip";
+      hash = "sha256-evnfRSQQ4DWjcHiD5DA5tAYvCdwvSfLphto+TAOG48c=";
+    }).overrideAttrs
+      (previousAttrs: {
+        installPhase = ''
+          runHook preInstall
+
+          dst_xml=$out/share/xml/docbook-5.0
+          dst_doc=$out/share/doc/docbook-5.0
+          mkdir -p $dst_xml $dst_doc
+
+          # The source dir must be specified manually, because sourceRoot is set to ".".
+          cp -pr -t $dst_xml docbook-${previousAttrs.version}/*
+          mv -t $dst_doc $dst_xml/docs/*
+          rm -rf $dst_xml/ChangeLog
+
+          # Backwards compatibility. Will remove eventually.
+          mkdir -p $out/xml/rng $out/xml/dtd
+          ln -s $dst_xml/rng $out/xml/rng/docbook
+          ln -s $dst_xml/dtd $out/xml/dtd/docbook
+
+          runHook postInstall
+        '';
+
+        fixupPhase = ''
+          runHook preFixup
+
+          substituteInPlace $dst_xml/catalog.xml \
+              --replace-fail uri=\" uri=\"$dst_xml/
+
+          runHook postFixup
+        '';
+      });
+}
diff --git a/pkgs/by-name/do/docbook5/package.nix b/pkgs/by-name/do/docbook5/package.nix
deleted file mode 100644
index 89439f0b8e08..000000000000
--- a/pkgs/by-name/do/docbook5/package.nix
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
index e346c64100bb..f638b1056514 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13081,6 +13081,10 @@ with pkgs;
     paths = [ dejavu_fonts.out ];
   };
 
+  docbook_5_0 = docbook.override { releaseVersion = "5.0"; };
+
+  docbook5 = docbook_5_0;
+
   docbook_sgml_dtd_31 = callPackage ../data/sgml+xml/schemas/sgml-dtd/docbook/3.1.nix { };
 
   docbook_sgml_dtd_41 = callPackage ../data/sgml+xml/schemas/sgml-dtd/docbook/4.1.nix { };
