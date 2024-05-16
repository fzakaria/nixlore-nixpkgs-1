From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sword: 1.8.1 -> 1.9.0
Date: Thu, 16 May 2024 22:24:21 +0000
Message-ID: <312310.patch.f4dc8f8e7994@nixpkgs.nixlore.dev>
In-Reply-To: <312310@nixpkgs.nixlore.dev>
References: <312310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312310/commits/f4dc8f8e7994f45bbedca8034d64fff197528e54
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sword/package.nix            | 64 ++++++++++++++++++++
 pkgs/development/libraries/sword/default.nix | 44 --------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 64 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/sw/sword/package.nix
 delete mode 100644 pkgs/development/libraries/sword/default.nix

diff --git a/pkgs/by-name/sw/sword/package.nix b/pkgs/by-name/sw/sword/package.nix
new file mode 100644
index 000000000000..c8382ccbaa7c
--- /dev/null
+++ b/pkgs/by-name/sw/sword/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  icu,
+  clucene_core,
+  curl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sword";
+  version = "1.9.0";
+
+  src = fetchurl {
+    url = "https://www.crosswire.org/ftpmirror/pub/sword/source/v${lib.versions.majorMinor finalAttrs.version}/sword-${finalAttrs.version}.tar.gz";
+    hash = "sha256-QkCc894vrxEIUj4sWsB0XSH57SpceO2HjuncwwNCa4o=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    icu
+    clucene_core
+    curl
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  prePatch = ''
+    patchShebangs .;
+  '';
+
+  configureFlags = [
+    "--without-conf"
+    "--enable-tests=no"
+  ];
+
+  CXXFLAGS = [
+    "-Wno-unused-but-set-variable"
+    "-Wno-unknown-warning-option"
+    # compat with icu61+ https://github.com/unicode-org/icu/blob/release-64-2/icu4c/readme.html#L554
+    "-DU_USING_ICU_NAMESPACE=1"
+  ];
+
+  meta = {
+    description = "Software framework that allows research manipulation of Biblical texts";
+    homepage = "https://www.crosswire.org/sword/";
+    longDescription = ''
+      The SWORD Project is the CrossWire Bible Society's free Bible software
+      project. Its purpose is to create cross-platform open-source tools --
+      covered by the GNU General Public License -- that allow programmers and
+      Bible societies to write new Bible software more quickly and easily. We
+      also create Bible study software for all readers, students, scholars, and
+      translators of the Bible, and have a growing collection of many hundred
+      texts in around 100 languages.
+    '';
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/libraries/sword/default.nix b/pkgs/development/libraries/sword/default.nix
deleted file mode 100644
index 8871a66fd8c9..000000000000
--- a/pkgs/development/libraries/sword/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ lib, stdenv, fetchurl, pkg-config, icu, clucene_core, curl }:
-
-stdenv.mkDerivation rec {
-
-  pname = "sword";
-  version = "1.8.1";
-
-  src = fetchurl {
-    url = "https://www.crosswire.org/ftpmirror/pub/sword/source/v1.8/${pname}-${version}.tar.gz";
-    sha256 = "14syphc47g6svkbg018nrsgq4z6hid1zydax243g8dx747vsi6nf";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ icu clucene_core curl ];
-
-  prePatch = ''
-    patchShebangs .;
-  '';
-
-  configureFlags = [ "--without-conf" "--enable-tests=no" ];
-  CXXFLAGS = [
-    "-Wno-unused-but-set-variable"
-    # compat with icu61+ https://github.com/unicode-org/icu/blob/release-64-2/icu4c/readme.html#L554
-    "-DU_USING_ICU_NAMESPACE=1"
-  ];
-
-  meta = with lib; {
-    description = "A software framework that allows research manipulation of Biblical texts";
-    homepage = "http://www.crosswire.org/sword/";
-    longDescription = ''
-      The SWORD Project is the CrossWire Bible Society's free Bible software
-      project. Its purpose is to create cross-platform open-source tools --
-      covered by the GNU General Public License -- that allow programmers and
-      Bible societies to write new Bible software more quickly and easily. We
-      also create Bible study software for all readers, students, scholars, and
-      translators of the Bible, and have a growing collection of many hundred
-      texts in around 100 languages.
-    '';
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = platforms.unix;
-  };
-
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 160b65391fea..586b593d92dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24565,8 +24565,6 @@ with pkgs;
 
   swiftclient = with python3Packages; toPythonApplication python-swiftclient;
 
-  sword = callPackage ../development/libraries/sword { };
-
   biblesync = callPackage ../development/libraries/biblesync { };
 
   szip = callPackage ../development/libraries/szip { };
