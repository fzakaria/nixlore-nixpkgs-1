From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] docbook-xml-dtd-4_3: migrate to by-name
Date: Wed, 23 Oct 2024 00:20:25 +0000
Message-ID: <350585.patch.9e00701208b5@nixpkgs.nixlore.dev>
In-Reply-To: <350585@nixpkgs.nixlore.dev>
References: <350585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350585/commits/9e00701208b5ab25fb55a3ecc6e44fd5554d4721
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../do/docbook-xml-dtd-4_3/package.nix        | 52 +++++++++++++++++++
 .../sgml+xml/schemas/xml-dtd/docbook/4.3.nix  | 10 ----
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 53 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/by-name/do/docbook-xml-dtd-4_3/package.nix
 delete mode 100644 pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.3.nix

diff --git a/pkgs/by-name/do/docbook-xml-dtd-4_3/package.nix b/pkgs/by-name/do/docbook-xml-dtd-4_3/package.nix
new file mode 100644
index 000000000000..a27849b4c182
--- /dev/null
+++ b/pkgs/by-name/do/docbook-xml-dtd-4_3/package.nix
@@ -0,0 +1,52 @@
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
+  version = "4.3";
+
+  src = fetchurl {
+    url = "https://docbook.org/xml/${finalAttrs.version}/docbook-xml-${finalAttrs.version}.zip";
+    hash = "sha256-IwaKlOpv1ISwBMWnPsNqZqpH6o8Na2LMFpWTH1wUNGQ=";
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
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/xml/dtd/docbook
+    cp -r ./* $out/xml/dtd/docbook
+
+    runHook postInstall
+  '';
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4e880267d5ef..380317994f1c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26848,7 +26848,7 @@ with pkgs;
 
   docbook_xml_dtd_42 = callPackage ../data/sgml+xml/schemas/xml-dtd/docbook/4.2.nix { };
 
-  docbook_xml_dtd_43 = callPackage ../data/sgml+xml/schemas/xml-dtd/docbook/4.3.nix { };
+  docbook_xml_dtd_43 = docbook-xml-dtd-4_3;
 
   docbook_xml_dtd_44 = docbook-xml-dtd-4_4;
 
