From: "rczb" <rc-zb@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] docbook 3.1 - 4.1: refactor into docbook package
Date: Sun, 27 Oct 2024 17:01:11 +0000
Message-ID: <351706.patch.5ee412897b4f@nixpkgs.nixlore.dev>
In-Reply-To: <351706@nixpkgs.nixlore.dev>
References: <351706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351706/commits/5ee412897b4f3e1c87feef346f9bdb8518941f24
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docbook/build-sgml-dtd.nix    | 78 +++++++++++++++++++
 pkgs/by-name/do/docbook/versions.nix          |  8 ++
 .../sgml+xml/schemas/sgml-dtd/docbook/3.1.nix | 37 ---------
 .../sgml+xml/schemas/sgml-dtd/docbook/4.1.nix | 37 ---------
 pkgs/top-level/all-packages.nix               |  6 +-
 5 files changed, 90 insertions(+), 76 deletions(-)
 create mode 100644 pkgs/by-name/do/docbook/build-sgml-dtd.nix
 delete mode 100644 pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/3.1.nix
 delete mode 100644 pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.1.nix

diff --git a/pkgs/by-name/do/docbook/build-sgml-dtd.nix b/pkgs/by-name/do/docbook/build-sgml-dtd.nix
new file mode 100644
index 000000000000..4b9efa757b7c
--- /dev/null
+++ b/pkgs/by-name/do/docbook/build-sgml-dtd.nix
@@ -0,0 +1,78 @@
+{
+  version,
+  hash,
+}:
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
+  srcs = [
+    (fetchurl {
+      url =
+        with lib.strings;
+        concatStrings [
+          "https://www.oasis-open.org/docbook/sgml/"
+          version
+          "/docbk"
+          (concatStrings (splitString "." version))
+          ".zip"
+        ];
+      inherit hash;
+    })
+    (fetchurl {
+      url = "https://www.oasis-open.org/cover/ISOEnts.zip";
+      hash = "sha256-3OQ1mjmW7S/TOtXqoRqbz8JLWwaZLiQpUTKwbbGambI=";
+    })
+  ];
+
+  nativeBuildInputs = [ unzip ];
+
+  sourceRoot = ".";
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    mkdir dumpdir
+
+    for s in $srcs; do
+        unzip $s -d dumpdir
+    done
+
+    runHook postUnpack
+  '';
+
+  postPatch = ''
+    sed -e "s/iso-/ISO/" -e "s/.gml//" -i dumpdir/docbook.cat
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    dst=$out/sgml/dtd/docbook-${version}
+    mkdir -p $dst
+
+    cp -pr -t $dst dumpdir/*
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "General purpose SGML schema";
+    longDescription = ''
+      DocBook is a general purpose SGML schema particularly well suited to books
+      and papers about computer hardware and software (though it is by no means
+      limited to these applications).
+    '';
+    homepage = "https://docbook.org/";
+    license = lib.licenses.free;
+    maintainers = with lib.maintainers; [ rc-zb ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/do/docbook/versions.nix b/pkgs/by-name/do/docbook/versions.nix
index cab52be9a66e..2338dac06ee8 100644
--- a/pkgs/by-name/do/docbook/versions.nix
+++ b/pkgs/by-name/do/docbook/versions.nix
@@ -80,4 +80,12 @@ in
                 --replace-fail V4.2 V4.1.2
           '';
       };
+  "4.1" = makeDocBookVersion "sgml-dtd" {
+    version = "4.1";
+    hash = "sha256-3qr88KNndpLnrUQSwOQcHbPp2mzc2z3TKyzB+cl9YxE=";
+  };
+  "3.1" = makeDocBookVersion "sgml-dtd" {
+    version = "3.1";
+    hash = "sha256-ICYdJ3G5oFKr+j2PqxqmK+BXkaAQKBxWb5Bzvw5kRTg=";
+  };
 }
diff --git a/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/3.1.nix b/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/3.1.nix
deleted file mode 100644
index b1db3638682b..000000000000
--- a/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/3.1.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib, stdenv, fetchurl, unzip }:
-
-let
-
-  src = fetchurl {
-    url = "http://www.oasis-open.org/docbook/sgml/3.1/docbk31.zip";
-    sha256 = "0f25ch7bywwhdxb1qa0hl28mgq1blqdap3rxzamm585rf4kis9i0";
-  };
-
-  isoents = fetchurl {
-    url = "http://www.oasis-open.org/cover/ISOEnts.zip";
-    sha256 = "1clrkaqnvc1ja4lj8blr0rdlphngkcda3snm7b9jzvcn76d3br6w";
-  };
-
-in
-
-stdenv.mkDerivation {
-  name = "docbook-sgml-3.1";
-
-  dontUnpack = true;
-
-  nativeBuildInputs = [ unzip ];
-
-  installPhase =
-    ''
-      o=$out/sgml/dtd/docbook-3.1
-      mkdir -p $o
-      cd $o
-      unzip ${src}
-      unzip ${isoents}
-      sed -e "s/iso-/ISO/" -e "s/.gml//" -i docbook.cat
-    '';
-
-  meta = {
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.1.nix b/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.1.nix
deleted file mode 100644
index 85d7ab167964..000000000000
--- a/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.1.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib, stdenv, fetchurl, unzip }:
-
-let
-
-  src = fetchurl {
-    url = "http://www.oasis-open.org/docbook/sgml/4.1/docbk41.zip";
-    sha256 = "04b3gp4zkh9c5g9kvnywdkdfkcqx3kjc04j4mpkr4xk7lgqgrany";
-  };
-
-  isoents = fetchurl {
-    url = "http://www.oasis-open.org/cover/ISOEnts.zip";
-    sha256 = "1clrkaqnvc1ja4lj8blr0rdlphngkcda3snm7b9jzvcn76d3br6w";
-  };
-
-in
-
-stdenv.mkDerivation {
-  name = "docbook-sgml-4.1";
-
-  dontUnpack = true;
-
-  nativeBuildInputs = [ unzip ];
-
-  installPhase =
-    ''
-      o=$out/sgml/dtd/docbook-4.1
-      mkdir -p $o
-      cd $o
-      unzip ${src}
-      unzip ${isoents}
-      sed -e "s/iso-/ISO/" -e "s/.gml//" -i docbook.cat
-    '';
-
-  meta = {
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ccf1f651e05e..ce5ca036963f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13087,12 +13087,14 @@ with pkgs;
   docbook_4_3 = docbook.override { releaseVersion = "4.3"; };
   docbook_4_2 = docbook.override { releaseVersion = "4.2"; };
   docbook_4_1_2 = docbook.override { releaseVersion = "4.1.2"; };
+  docbook_4_1 = docbook.override { releaseVersion = "4.1"; };
+  docbook_3_1 = docbook.override { releaseVersion = "3.1"; };
 
   docbook5 = docbook_5_0;
 
-  docbook_sgml_dtd_31 = callPackage ../data/sgml+xml/schemas/sgml-dtd/docbook/3.1.nix { };
+  docbook_sgml_dtd_31 = docbook_3_1;
 
-  docbook_sgml_dtd_41 = callPackage ../data/sgml+xml/schemas/sgml-dtd/docbook/4.1.nix { };
+  docbook_sgml_dtd_41 = docbook_4_1;
 
   docbook_xml_dtd_412 = docbook_4_1_2;
 
