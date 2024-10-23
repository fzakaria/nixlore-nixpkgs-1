From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] docbook-xml-dtd-4_4: migrate to by-name
Date: Wed, 23 Oct 2024 00:20:24 +0000
Message-ID: <350585.patch.1b6378becd4f@nixpkgs.nixlore.dev>
In-Reply-To: <350585@nixpkgs.nixlore.dev>
References: <350585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350585/commits/1b6378becd4f390ab5d567f91ff5ac6b7aaa6841
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../do/docbook-xml-dtd-4_4/package.nix        | 52 +++++++++++++++++++
 .../sgml+xml/schemas/xml-dtd/docbook/4.4.nix  | 10 ----
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 53 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/by-name/do/docbook-xml-dtd-4_4/package.nix
 delete mode 100644 pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.4.nix

diff --git a/pkgs/by-name/do/docbook-xml-dtd-4_4/package.nix b/pkgs/by-name/do/docbook-xml-dtd-4_4/package.nix
new file mode 100644
index 000000000000..3c2b23b612d6
--- /dev/null
+++ b/pkgs/by-name/do/docbook-xml-dtd-4_4/package.nix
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
+  version = "4.4";
+
+  src = fetchurl {
+    url = "https://docbook.org/xml/${finalAttrs.version}/docbook-xml-${finalAttrs.version}.zip";
+    hash = "sha256-AvFZ64jEJU2V6DHFHBRLGGOyFtkJtf9FdDoc5vUnMJA=";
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0909f171efec..4e880267d5ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26850,7 +26850,7 @@ with pkgs;
 
   docbook_xml_dtd_43 = callPackage ../data/sgml+xml/schemas/xml-dtd/docbook/4.3.nix { };
 
-  docbook_xml_dtd_44 = callPackage ../data/sgml+xml/schemas/xml-dtd/docbook/4.4.nix { };
+  docbook_xml_dtd_44 = docbook-xml-dtd-4_4;
 
   docbook_xml_dtd_45 = docbook-xml-dtd-4_5;
 
