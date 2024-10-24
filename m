From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docbook-xml-ebnf-dtd: migrate to by-name
Date: Thu, 24 Oct 2024 21:48:38 +0000
Message-ID: <351039.patch.08d44f47da53@nixpkgs.nixlore.dev>
In-Reply-To: <351039@nixpkgs.nixlore.dev>
References: <351039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351039/commits/08d44f47da53a2c5602b39055d886ef66b7009e8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../do/docbook-xml-ebnf-dtd/docbook-ebnf.cat  |  2 ++
 .../do/docbook-xml-ebnf-dtd/package.nix       | 30 +++++++++++++++++++
 .../schemas/xml-dtd/docbook-ebnf/default.nix  | 26 ----------------
 .../xml-dtd/docbook-ebnf/docbook-ebnf.cat     |  2 --
 pkgs/top-level/all-packages.nix               |  2 +-
 5 files changed, 33 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/do/docbook-xml-ebnf-dtd/docbook-ebnf.cat
 create mode 100644 pkgs/by-name/do/docbook-xml-ebnf-dtd/package.nix
 delete mode 100644 pkgs/data/sgml+xml/schemas/xml-dtd/docbook-ebnf/default.nix
 delete mode 100644 pkgs/data/sgml+xml/schemas/xml-dtd/docbook-ebnf/docbook-ebnf.cat

diff --git a/pkgs/by-name/do/docbook-xml-ebnf-dtd/docbook-ebnf.cat b/pkgs/by-name/do/docbook-xml-ebnf-dtd/docbook-ebnf.cat
new file mode 100644
index 000000000000..896a8338f118
--- /dev/null
+++ b/pkgs/by-name/do/docbook-xml-ebnf-dtd/docbook-ebnf.cat
@@ -0,0 +1,2 @@
+PUBLIC "-//OASIS//DTD DocBook EBNF Module V1.0//EN"
+       "dbebnf.dtd"
diff --git a/pkgs/by-name/do/docbook-xml-ebnf-dtd/package.nix b/pkgs/by-name/do/docbook-xml-ebnf-dtd/package.nix
new file mode 100644
index 000000000000..14e3c0b1d074
--- /dev/null
+++ b/pkgs/by-name/do/docbook-xml-ebnf-dtd/package.nix
@@ -0,0 +1,30 @@
+{lib, stdenv, fetchurl}:
+
+stdenv.mkDerivation rec {
+  pname = "docbook-xml-ebnf";
+  version = "1.2b1";
+
+  dtd = fetchurl {
+    url = "https://docbook.org/xml/ebnf/${version}/dbebnf.dtd";
+    sha256 = "0min5dsc53my13b94g2yd65q1nkjcf4x1dak00bsc4ckf86mrx95";
+  };
+
+  catalog = builtins.path {
+    name = "docbook-ebnf.cat";
+    path = ./docbook-ebnf.cat;
+  };
+
+  unpackPhase = ''
+    mkdir -p $out/xml/dtd/docbook-ebnf
+    cd $out/xml/dtd/docbook-ebnf
+  '';
+
+  installPhase = ''
+    cp -p $dtd dbebnf.dtd
+    cp -p $catalog $(stripHash $catalog)
+  '';
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook-ebnf/default.nix b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook-ebnf/default.nix
deleted file mode 100644
index 6be2e89dcd2e..000000000000
--- a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook-ebnf/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{lib, stdenv, fetchurl}:
-
-stdenv.mkDerivation rec {
-  pname = "docbook-xml-ebnf";
-  version = "1.2b1";
-
-  dtd = fetchurl {
-    url = "https://docbook.org/xml/ebnf/${version}/dbebnf.dtd";
-    sha256 = "0min5dsc53my13b94g2yd65q1nkjcf4x1dak00bsc4ckf86mrx95";
-  };
-  catalog = ./docbook-ebnf.cat;
-
-  unpackPhase = ''
-    mkdir -p $out/xml/dtd/docbook-ebnf
-    cd $out/xml/dtd/docbook-ebnf
-  '';
-
-  installPhase = ''
-    cp -p $dtd dbebnf.dtd
-    cp -p $catalog $(stripHash $catalog)
-  '';
-
-  meta = {
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook-ebnf/docbook-ebnf.cat b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook-ebnf/docbook-ebnf.cat
deleted file mode 100644
index 896a8338f118..000000000000
--- a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook-ebnf/docbook-ebnf.cat
+++ /dev/null
@@ -1,2 +0,0 @@
-PUBLIC "-//OASIS//DTD DocBook EBNF Module V1.0//EN"
-       "dbebnf.dtd"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b1f8067bb7ee..9e286bd96b64 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26854,7 +26854,7 @@ with pkgs;
 
   docbook_xml_dtd_45 = callPackage ../data/sgml+xml/schemas/xml-dtd/docbook/4.5.nix { };
 
-  docbook_xml_ebnf_dtd = callPackage ../data/sgml+xml/schemas/xml-dtd/docbook-ebnf { };
+  docbook_xml_ebnf_dtd = docbook-xml-ebnf-dtd;
 
   inherit (callPackages ../data/sgml+xml/stylesheets/xslt/docbook-xsl { })
     docbook-xsl-nons
