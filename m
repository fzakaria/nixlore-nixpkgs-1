From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libs3: fix cross compilation
Date: Mon, 12 Aug 2024 20:43:06 +0000
Message-ID: <334233.patch.e0b730757099@nixpkgs.nixlore.dev>
In-Reply-To: <334233@nixpkgs.nixlore.dev>
References: <334233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334233/commits/e0b73075709900cb60e012e7b2bd2cbcb3c34064
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- migrate to pkgs/by-name
- refactor
- remove nested with
- order derivation attributes by phases order and attrs by alphabetical order
- minor format adaptations
---
 pkgs/by-name/li/libs3/package.nix            | 54 ++++++++++++++++++++
 pkgs/development/libraries/libs3/default.nix | 32 ------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 54 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/li/libs3/package.nix
 delete mode 100644 pkgs/development/libraries/libs3/default.nix

diff --git a/pkgs/by-name/li/libs3/package.nix b/pkgs/by-name/li/libs3/package.nix
new file mode 100644
index 000000000000..03519d6c4f78
--- /dev/null
+++ b/pkgs/by-name/li/libs3/package.nix
@@ -0,0 +1,54 @@
+{
+  curl,
+  fetchFromGitHub,
+  fetchpatch,
+  lib,
+  libxml2,
+  pkg-config,
+  stdenv,
+}:
+
+stdenv.mkDerivation {
+  pname = "libs3";
+  version = "unstable-2019-04-10";
+
+  src = fetchFromGitHub {
+    owner = "bji";
+    repo = "libs3";
+    rev = "287e4bee6fd430ffb52604049de80a27a77ff6b4";
+    hash = "sha256-xgiY8oJlRMiXB1fw5dhNidfaq18YVwaJ8aErKU11O6U=";
+  };
+
+  patches = [
+    (fetchpatch {
+      # Fix compilation with openssl 3.0
+      url = "https://github.com/bji/libs3/pull/112/commits/3c3a1cf915e62b730db854d8007ba835cb38677c.patch";
+      hash = "sha256-+rWRh8dOznHlamc/T9qbgN0E2Rww3Hn94UeErxNDccs=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace GNUmakefile \
+      --replace-fail curl-config "$PKG_CONFIG libcurl" \
+      --replace-fail xml2-config "$PKG_CONFIG libxml-2.0"
+  '';
+
+  makeFlags = [ "DESTDIR=${placeholder "out"}" ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    curl
+    libxml2
+  ];
+
+  meta = {
+    description = "Library for interfacing with amazon s3";
+    homepage = "https://github.com/bji/libs3";
+    license = lib.licenses.lgpl3Plus;
+    mainProgram = "s3";
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/libs3/default.nix b/pkgs/development/libraries/libs3/default.nix
deleted file mode 100644
index 10b10529f7ba..000000000000
--- a/pkgs/development/libraries/libs3/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch, curl, libxml2 }:
-
-stdenv.mkDerivation {
-  pname = "libs3";
-  version = "unstable-2019-04-10";
-
-  src = fetchFromGitHub {
-    owner = "bji";
-    repo = "libs3";
-    rev = "287e4bee6fd430ffb52604049de80a27a77ff6b4";
-    hash = "sha256-xgiY8oJlRMiXB1fw5dhNidfaq18YVwaJ8aErKU11O6U=";
-  };
-
-  patches = [
-    (fetchpatch { # Fix compilation with openssl 3.0
-      url = "https://github.com/bji/libs3/pull/112/commits/3c3a1cf915e62b730db854d8007ba835cb38677c.patch";
-      hash = "sha256-+rWRh8dOznHlamc/T9qbgN0E2Rww3Hn94UeErxNDccs=";
-    })
-  ];
-
-  buildInputs = [ curl libxml2 ];
-
-  makeFlags = [ "DESTDIR=${placeholder "out"}" ];
-
-  meta = with lib; {
-    homepage = "https://github.com/bji/libs3";
-    description = "Library for interfacing with amazon s3";
-    mainProgram = "s3";
-    license = licenses.lgpl3Plus;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b83636dbee8..df242d859685 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22200,8 +22200,6 @@ with pkgs;
 
   librttopo = callPackage ../development/libraries/librttopo { };
 
-  libs3 = callPackage ../development/libraries/libs3 { };
-
   libschrift = callPackage ../development/libraries/libschrift { };
 
   libsciter = callPackage ../development/libraries/libsciter { };
