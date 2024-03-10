From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] docbook_sgml_dtd_45: init at 4.5
Date: Sun, 10 Mar 2024 15:18:52 +0000
Message-ID: <294758.patch.bbdf3819663d@nixpkgs.nixlore.dev>
In-Reply-To: <294758@nixpkgs.nixlore.dev>
References: <294758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294758/commits/bbdf3819663df1ae03552cf9d732bede05f88d13
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sgml+xml/schemas/sgml-dtd/docbook/4.5.nix | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.5.nix

diff --git a/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.5.nix b/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.5.nix
new file mode 100644
index 000000000000..4f41cf59c184
--- /dev/null
+++ b/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.5.nix
@@ -0,0 +1,38 @@
+{ lib, stdenv, fetchurl, unzip }:
+
+let
+
+  src = fetchurl {
+    url = "http://www.oasis-open.org/docbook/sgml/4.5/docbook-4.5.zip";
+    hash = "sha256-gEPlFOgMbBnLFGtdN5N9EwW/Or+bAJfDbff3D2Ec30M=";
+  };
+
+  isoents = fetchurl {
+    url = "http://www.oasis-open.org/cover/ISOEnts.zip";
+    sha256 = "1clrkaqnvc1ja4lj8blr0rdlphngkcda3snm7b9jzvcn76d3br6w";
+  };
+
+in
+
+stdenv.mkDerivation {
+  pname = "docbook-sgml";
+  version = "4.5";
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ unzip ];
+
+  installPhase =
+    ''
+      o=$out/sgml/dtd/docbook-4.5
+      mkdir -p $o
+      cd $o
+      unzip ${src}
+      unzip ${isoents}
+      sed -e "s/iso-/ISO/" -e "s/.gml//" -i docbook.cat
+    '';
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac27774ea319..7413c260973a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28864,6 +28864,8 @@ with pkgs;
 
   docbook_sgml_dtd_41 = callPackage ../data/sgml+xml/schemas/sgml-dtd/docbook/4.1.nix { };
 
+  docbook_sgml_dtd_45 = callPackage ../data/sgml+xml/schemas/sgml-dtd/docbook/4.5.nix { };
+
   docbook_xml_dtd_412 = callPackage ../data/sgml+xml/schemas/xml-dtd/docbook/4.1.2.nix { };
 
   docbook_xml_dtd_42 = callPackage ../data/sgml+xml/schemas/xml-dtd/docbook/4.2.nix { };
