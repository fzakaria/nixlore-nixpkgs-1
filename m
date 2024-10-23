From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] docbook-xml-dtd-4_5: migrate to by-name
Date: Wed, 23 Oct 2024 00:20:23 +0000
Message-ID: <350585.patch.4b6d8e81d11e@nixpkgs.nixlore.dev>
In-Reply-To: <350585@nixpkgs.nixlore.dev>
References: <350585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350585/commits/4b6d8e81d11e716a8fb6fe74b5b16372b4c9ed64
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../do/docbook-xml-dtd-4_5/package.nix        | 52 +++++++++++++++++++
 .../sgml+xml/schemas/xml-dtd/docbook/4.5.nix  | 10 ----
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 53 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/by-name/do/docbook-xml-dtd-4_5/package.nix
 delete mode 100644 pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.5.nix

diff --git a/pkgs/by-name/do/docbook-xml-dtd-4_5/package.nix b/pkgs/by-name/do/docbook-xml-dtd-4_5/package.nix
new file mode 100644
index 000000000000..77b9cdedffba
--- /dev/null
+++ b/pkgs/by-name/do/docbook-xml-dtd-4_5/package.nix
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
+  version = "4.5";
+
+  src = fetchurl {
+    url = "https://docbook.org/xml/${finalAttrs.version}/docbook-xml-${finalAttrs.version}.zip";
+    hash = "sha256-Tk4DeiuDyYxslIGDkNS90/bhD27GLdeRiFlOJhkNx7Q=";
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b1f8067bb7ee..0909f171efec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26852,7 +26852,7 @@ with pkgs;
 
   docbook_xml_dtd_44 = callPackage ../data/sgml+xml/schemas/xml-dtd/docbook/4.4.nix { };
 
-  docbook_xml_dtd_45 = callPackage ../data/sgml+xml/schemas/xml-dtd/docbook/4.5.nix { };
+  docbook_xml_dtd_45 = docbook-xml-dtd-4_5;
 
   docbook_xml_ebnf_dtd = callPackage ../data/sgml+xml/schemas/xml-dtd/docbook-ebnf { };
 
