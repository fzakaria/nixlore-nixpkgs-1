From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] docbook-xml-dtd-4_1_2: migrate to by-name
Date: Wed, 23 Oct 2024 00:20:27 +0000
Message-ID: <350585.patch.ec821c65194d@nixpkgs.nixlore.dev>
In-Reply-To: <350585@nixpkgs.nixlore.dev>
References: <350585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350585/commits/ec821c65194d753b9557583dd6b52101b8f86e93
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../do/docbook-xml-dtd-4_1_2/package.nix      | 67 +++++++++++++++++++
 .../schemas/xml-dtd/docbook/4.1.2.nix         | 22 ------
 .../schemas/xml-dtd/docbook/generic.nix       | 25 -------
 pkgs/top-level/all-packages.nix               |  2 +-
 4 files changed, 68 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/do/docbook-xml-dtd-4_1_2/package.nix
 delete mode 100644 pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.1.2.nix
 delete mode 100644 pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix

diff --git a/pkgs/by-name/do/docbook-xml-dtd-4_1_2/package.nix b/pkgs/by-name/do/docbook-xml-dtd-4_1_2/package.nix
new file mode 100644
index 000000000000..14ea26350d72
--- /dev/null
+++ b/pkgs/by-name/do/docbook-xml-dtd-4_1_2/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  fetchurl,
+  findXMLCatalogs,
+  stdenvNoCC,
+  unzip,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "docbook-xml";
+  version = "4.1.2";
+
+  src = fetchurl {
+    url = "https://docbook.org/xml/4.1.2/docbkx412.zip";
+    hash = "sha256-MPBkQGTg6nF1FDglGUCxQx9GrK2oFKBihw9IbHcud3I=";
+  };
+
+  nativeBuildInputs = [ unzip ];
+
+  propagatedNativeBuildInputs = [ findXMLCatalogs ];
+
+  strictDeps = true;
+
+  # src generates multiple folder on unzip, so we must override unpackCmd
+  unpackCmd = ''
+    mkdir -p out
+    unzip $curSrc -d out
+  '';
+
+  installPhase =
+    let
+      # DocBook 4.1.2 lacks catalog.xml; let's hack the 4.2 one
+      docbook42catalog = fetchurl {
+        name = "docbook-xml-catalog-4.2";
+        url = "https://docbook.org/xml/4.2/catalog.xml";
+        downloadToTemp = true;
+        postFetch = ''
+          sed 's|V4\.2|V4.1.2|g' $downloadedFile > $out
+        '';
+        hash = "sha256-mCYGQaMUdDB85ar5wH+Xka75YP0xxIrJlsXBq/XDml0=";
+      };
+    in
+    ''
+      runHook preInstall
+
+      mkdir -p $out/xml/dtd/docbook
+      cp -r ./* $out/xml/dtd/docbook
+
+      cp ${docbook42catalog} $out/xml/dtd/docbook/catalog.xml
+
+      runHook postInstall
+    '';
+
+  postFixup = ''
+    pushd $out/xml/dtd/docbook
+    find . -type f -exec chmod -x {} \;
+    popd
+  '';
+
+  meta = {
+    homepage = "https://docbook.org/";
+    description = "Semantic markup language for technical documentation";
+    branch = finalAttrs.version;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.1.2.nix b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.1.2.nix
deleted file mode 100644
index c367e2a1d0cd..000000000000
--- a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.1.2.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{lib, stdenv, fetchurl, unzip, findXMLCatalogs}:
-
-let
-  # Urgh, DocBook 4.1.2 doesn't come with an XML catalog.  Use the one
-  # from 4.2.
-  docbook42catalog = fetchurl {
-    url = "https://docbook.org/xml/4.2/catalog.xml";
-    sha256 = "18lhp6q2l0753s855r638shkbdwq9blm6akdjsc9nrik24k38j17";
-  };
-in
-
-import ./generic.nix {
-  inherit lib stdenv unzip findXMLCatalogs;
-  version = "4.1.2";
-  src = fetchurl {
-    url = "https://docbook.org/xml/4.1.2/docbkx412.zip";
-    sha256 = "0wkp5rvnqj0ghxia0558mnn4c7s3n501j99q2isp3sp0ci069w1h";
-  };
-  postInstall = "
-    sed 's|V4.2|V4.1.2|g' < ${docbook42catalog} > catalog.xml
-  ";
-}
diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix
deleted file mode 100644
index 7a635f612af8..000000000000
--- a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, stdenv, unzip, src, version, postInstall ? "true", findXMLCatalogs }:
-
-stdenv.mkDerivation {
-  inherit version src postInstall;
-  pname = "docbook-xml";
-
-  nativeBuildInputs = [ unzip ];
-  propagatedNativeBuildInputs = [ findXMLCatalogs ];
-
-  unpackPhase = ''
-    mkdir -p $out/xml/dtd/docbook
-    cd $out/xml/dtd/docbook
-    unpackFile $src
-  '';
-
-  installPhase = ''
-    find . -type f -exec chmod -x {} \;
-    runHook postInstall
-  '';
-
-  meta = {
-    branch = version;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d0eb0d863044..c0310ee0103b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26844,7 +26844,7 @@ with pkgs;
 
   docbook_sgml_dtd_41 = callPackage ../data/sgml+xml/schemas/sgml-dtd/docbook/4.1.nix { };
 
-  docbook_xml_dtd_412 = callPackage ../data/sgml+xml/schemas/xml-dtd/docbook/4.1.2.nix { };
+  docbook_xml_dtd_412 = docbook-xml-dtd-4_1_2;
 
   docbook_xml_dtd_42 = docbook-xml-dtd-4_2;
 
