From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] docbook-xml-dtd-4_2: migrate to by-name
Date: Wed, 23 Oct 2024 00:20:26 +0000
Message-ID: <350585.patch.e87608bb1179@nixpkgs.nixlore.dev>
In-Reply-To: <350585@nixpkgs.nixlore.dev>
References: <350585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350585/commits/e87608bb1179fb64e6c8585c31ed15a71a12dfcb
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../do/docbook-xml-dtd-4_2/package.nix        | 52 +++++++++++++++++++
 .../sgml+xml/schemas/xml-dtd/docbook/4.2.nix  | 10 ----
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 53 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/by-name/do/docbook-xml-dtd-4_2/package.nix
 delete mode 100644 pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.2.nix

diff --git a/pkgs/by-name/do/docbook-xml-dtd-4_2/package.nix b/pkgs/by-name/do/docbook-xml-dtd-4_2/package.nix
new file mode 100644
index 000000000000..c4c91271b609
--- /dev/null
+++ b/pkgs/by-name/do/docbook-xml-dtd-4_2/package.nix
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
+  version = "4.2";
+
+  src = fetchurl {
+    url = "https://docbook.org/xml/${finalAttrs.version}/docbook-xml-${finalAttrs.version}.zip";
+    hash = "sha256-rMRgHk+XoZYHa35ks2jZJIsHx6vyazSgLMpA7uvmD6I=";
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 380317994f1c..d0eb0d863044 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26846,7 +26846,7 @@ with pkgs;
 
   docbook_xml_dtd_412 = callPackage ../data/sgml+xml/schemas/xml-dtd/docbook/4.1.2.nix { };
 
-  docbook_xml_dtd_42 = callPackage ../data/sgml+xml/schemas/xml-dtd/docbook/4.2.nix { };
+  docbook_xml_dtd_42 = docbook-xml-dtd-4_2;
 
   docbook_xml_dtd_43 = docbook-xml-dtd-4_3;
 
