From: "rczb" <rc-zb@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] docbook 4.1.2 - 4.5: refactor into docbook package
Date: Sun, 27 Oct 2024 17:01:10 +0000
Message-ID: <351706.patch.f64345c13458@nixpkgs.nixlore.dev>
In-Reply-To: <351706@nixpkgs.nixlore.dev>
References: <351706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351706/commits/f64345c13458d716352aefa2ce8edd5da166cfe0
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docbook/build-xml-dtd.nix     | 66 +++++++++++++++++++
 pkgs/by-name/do/docbook/versions.nix          | 37 +++++++++++
 .../schemas/xml-dtd/docbook/4.1.2.nix         | 22 -------
 .../sgml+xml/schemas/xml-dtd/docbook/4.2.nix  | 10 ---
 .../sgml+xml/schemas/xml-dtd/docbook/4.3.nix  | 10 ---
 .../sgml+xml/schemas/xml-dtd/docbook/4.4.nix  | 10 ---
 .../sgml+xml/schemas/xml-dtd/docbook/4.5.nix  | 10 ---
 .../schemas/xml-dtd/docbook/generic.nix       | 25 -------
 pkgs/top-level/all-packages.nix               | 15 +++--
 9 files changed, 113 insertions(+), 92 deletions(-)
 create mode 100644 pkgs/by-name/do/docbook/build-xml-dtd.nix
 delete mode 100644 pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.1.2.nix
 delete mode 100644 pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.2.nix
 delete mode 100644 pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.3.nix
 delete mode 100644 pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.4.nix
 delete mode 100644 pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.5.nix
 delete mode 100644 pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix

diff --git a/pkgs/by-name/do/docbook/build-xml-dtd.nix b/pkgs/by-name/do/docbook/build-xml-dtd.nix
new file mode 100644
index 000000000000..e9053edbf93a
--- /dev/null
+++ b/pkgs/by-name/do/docbook/build-xml-dtd.nix
@@ -0,0 +1,66 @@
+{
+  version,
+  url ? "https://docbook.org/xml/${version}/docbook-xml-${version}.zip",
+  hash,
+}:
+
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+  libxml2,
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
+  nativeBuildInputs = [
+    unzip
+    libxml2
+  ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    dst=$out/xml/dtd/docbook
+    mkdir -p $dst
+
+    cp -pr -t $dst *
+
+    runHook postInstall
+  '';
+
+  fixupPhase = ''
+    runHook preFixup
+
+    substituteInPlace $dst/catalog.xml \
+        --replace-fail uri=\" uri=\"$dst/
+
+    runHook postFixup
+  '';
+
+  meta = {
+    description = "General purpose XML and SGML document type";
+    longDescription = ''
+      DocBook is general purpose XML and SGML document type particularly well
+      suited to books and papers about computer hardware and software (though it
+      is by no means limited to these applications).
+
+      The OASIS DocBook Technical Committee maintains the DocBook schema.
+      DocBook is officially available as a Document Type Definition (DTD) for
+      both XML and SGML. It is unofficially available in other forms as well.
+    '';
+    homepage = "https://docbook.org/";
+    license = lib.licenses.free;
+    maintainers = with lib.maintainers; [ rc-zb ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/do/docbook/versions.nix b/pkgs/by-name/do/docbook/versions.nix
index a2b287aafd5c..cab52be9a66e 100644
--- a/pkgs/by-name/do/docbook/versions.nix
+++ b/pkgs/by-name/do/docbook/versions.nix
@@ -1,6 +1,7 @@
 {
   lib,
   callPackage,
+  fetchurl,
 }:
 let
   makeDocBookVersion =
@@ -43,4 +44,40 @@ in
           runHook postFixup
         '';
       });
+  "4.5" = makeDocBookVersion "xml-dtd" {
+    version = "4.5";
+    hash = "sha256-Tk4DeiuDyYxslIGDkNS90/bhD27GLdeRiFlOJhkNx7Q=";
+  };
+  "4.4" = makeDocBookVersion "xml-dtd" {
+    version = "4.4";
+    hash = "sha256-AvFZ64jEJU2V6DHFHBRLGGOyFtkJtf9FdDoc5vUnMJA=";
+  };
+  "4.3" = makeDocBookVersion "xml-dtd" {
+    version = "4.3";
+    hash = "sha256-IwaKlOpv1ISwBMWnPsNqZqpH6o8Na2LMFpWTH1wUNGQ=";
+  };
+  "4.2" = makeDocBookVersion "xml-dtd" {
+    version = "4.2";
+    hash = "sha256-rMRgHk+XoZYHa35ks2jZJIsHx6vyazSgLMpA7uvmD6I=";
+  };
+  "4.1.2" =
+    (makeDocBookVersion "xml-dtd" {
+      version = "4.1.2";
+      url = "https://docbook.org/xml/4.1.2/docbkx412.zip";
+      hash = "sha256-MPBkQGTg6nF1FDglGUCxQx9GrK2oFKBihw9IbHcud3I=";
+    }).overrideAttrs
+      {
+        postPatch =
+          let
+            docbook42catalog = fetchurl {
+              url = "https://docbook.org/xml/4.2/catalog.xml";
+              sha256 = "sha256-J0g0JhEzZpuYlm0qU+lKmLc1oUbD5FKQHuUAKrC5kKI=";
+            };
+          in
+          ''
+            cp ${docbook42catalog} catalog.xml
+            substituteInPlace catalog.xml \
+                --replace-fail V4.2 V4.1.2
+          '';
+      };
 }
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
diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.2.nix b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.2.nix
deleted file mode 100644
index 8f778ea7505d..000000000000
--- a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.2.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{lib, stdenv, fetchurl, unzip, findXMLCatalogs}:
-
-import ./generic.nix {
-  inherit lib stdenv unzip findXMLCatalogs;
-  version = "4.2";
-  src = fetchurl {
-    url = "https://docbook.org/xml/4.2/docbook-xml-4.2.zip";
-    sha256 = "acc4601e4f97a196076b7e64b368d9248b07c7abf26b34a02cca40eeebe60fa2";
-  };
-}
diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.3.nix b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.3.nix
deleted file mode 100644
index a58370ec4ac6..000000000000
--- a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.3.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{lib, stdenv, fetchurl, unzip, findXMLCatalogs}:
-
-import ./generic.nix {
-  inherit lib stdenv unzip findXMLCatalogs;
-  version = "4.3";
-  src = fetchurl {
-    url = "https://docbook.org/xml/4.3/docbook-xml-4.3.zip";
-    sha256 = "0r1l2if1z4wm2v664sqdizm4gak6db1kx9y50jq89m3gxaa8l1i3";
-  };
-}
diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.4.nix b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.4.nix
deleted file mode 100644
index 3b46fe81bd7a..000000000000
--- a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.4.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{lib, stdenv, fetchurl, unzip, findXMLCatalogs}:
-
-import ./generic.nix {
-  inherit lib stdenv unzip findXMLCatalogs;
-  version = "4.4";
-  src = fetchurl {
-    url = "https://docbook.org/xml/4.4/docbook-xml-4.4.zip";
-    sha256 = "141h4zsyc71sfi2zzd89v4bb4qqq9ca1ri9ix2als9f4i3mmkw82";
-  };
-}
diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.5.nix b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.5.nix
deleted file mode 100644
index c4ab1f6f3a9b..000000000000
--- a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.5.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{lib, stdenv, fetchurl, unzip, findXMLCatalogs}:
-
-import ./generic.nix {
-  inherit lib stdenv unzip findXMLCatalogs;
-  version = "4.5";
-  src = fetchurl {
-    url = "https://docbook.org/xml/4.5/docbook-xml-4.5.zip";
-    sha256 = "1d671lcjckjri28xfbf6dq7y3xnkppa910w1jin8rjc35dx06kjf";
-  };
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
index f638b1056514..ccf1f651e05e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13082,6 +13082,11 @@ with pkgs;
   };
 
   docbook_5_0 = docbook.override { releaseVersion = "5.0"; };
+  docbook_4_5 = docbook.override { releaseVersion = "4.5"; };
+  docbook_4_4 = docbook.override { releaseVersion = "4.4"; };
+  docbook_4_3 = docbook.override { releaseVersion = "4.3"; };
+  docbook_4_2 = docbook.override { releaseVersion = "4.2"; };
+  docbook_4_1_2 = docbook.override { releaseVersion = "4.1.2"; };
 
   docbook5 = docbook_5_0;
 
@@ -13089,15 +13094,15 @@ with pkgs;
 
   docbook_sgml_dtd_41 = callPackage ../data/sgml+xml/schemas/sgml-dtd/docbook/4.1.nix { };
 
-  docbook_xml_dtd_412 = callPackage ../data/sgml+xml/schemas/xml-dtd/docbook/4.1.2.nix { };
+  docbook_xml_dtd_412 = docbook_4_1_2;
 
-  docbook_xml_dtd_42 = callPackage ../data/sgml+xml/schemas/xml-dtd/docbook/4.2.nix { };
+  docbook_xml_dtd_42 = docbook_4_2;
 
-  docbook_xml_dtd_43 = callPackage ../data/sgml+xml/schemas/xml-dtd/docbook/4.3.nix { };
+  docbook_xml_dtd_43 = docbook_4_3;
 
-  docbook_xml_dtd_44 = callPackage ../data/sgml+xml/schemas/xml-dtd/docbook/4.4.nix { };
+  docbook_xml_dtd_44 = docbook_4_4;
 
-  docbook_xml_dtd_45 = callPackage ../data/sgml+xml/schemas/xml-dtd/docbook/4.5.nix { };
+  docbook_xml_dtd_45 = docbook_4_5;
 
   inherit (callPackages ../data/sgml+xml/stylesheets/xslt/docbook-xsl { })
     docbook-xsl-nons
