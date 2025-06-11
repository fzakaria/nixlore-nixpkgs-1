From: "Daniel Sampliner" <samplinerD@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] skawarePackages: remove updateScript from man-pages
Date: Wed, 11 Jun 2025 16:37:57 +0000
Message-ID: <415890.patch.b9be14e585a1@nixpkgs.nixlore.dev>
In-Reply-To: <415890@nixpkgs.nixlore.dev>
References: <415890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415890/commits/b9be14e585a1297b997584ad9ac95c0cca39a1c6
X-GitHub-Login: daniel-sampliner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-update currently mishandles sourcehut releases and
skawarePackages.buildManPages always sources from sourcehut.

This partially reverts commit 8a9b7acd7390 (skawarePackages: add passthru.updateScript, 2025-05-27).
---
 .../build-skaware-man-pages.nix               | 37 ++++++-------------
 .../skaware-packages/s6-rc/default.nix        |  1 -
 2 files changed, 12 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/skaware-packages/build-skaware-man-pages.nix b/pkgs/development/skaware-packages/build-skaware-man-pages.nix
index 67f34cdb66e0..5f5471d8caaa 100644
--- a/pkgs/development/skaware-packages/build-skaware-man-pages.nix
+++ b/pkgs/development/skaware-packages/build-skaware-man-pages.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromSourcehut,
-  nix-update-script,
 }:
 
 {
@@ -22,8 +21,6 @@
   owner ? "~flexibeast",
   # : string
   rev ? "v${version}",
-  # : boolean
-  withUpdateScript ? true,
 }:
 
 let
@@ -35,28 +32,18 @@ let
   };
 in
 
-stdenv.mkDerivation (
-  {
-    inherit pname version src;
+stdenv.mkDerivation {
+  inherit pname version src;
 
-    makeFlags = [
-      "MAN_DIR=${manDir}"
-    ];
+  makeFlags = [
+    "MAN_DIR=${manDir}"
+  ];
 
-    dontBuild = true;
+  dontBuild = true;
 
-    meta = with lib; {
-      inherit description license maintainers;
-      inherit (src.meta) homepage;
-      platforms = platforms.all;
-    };
-  }
-  // lib.optionalAttrs withUpdateScript {
-    passthru.updateScript = nix-update-script {
-      extraArgs = [
-        "--override-filename"
-        "pkgs/development/skaware-packages/${lib.removeSuffix "-man-pages" pname}/default.nix"
-      ];
-    };
-  }
-)
+  meta = with lib; {
+    inherit description license maintainers;
+    inherit (src.meta) homepage;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/development/skaware-packages/s6-rc/default.nix b/pkgs/development/skaware-packages/s6-rc/default.nix
index 6fb39ec5a46b..658f1111b305 100644
--- a/pkgs/development/skaware-packages/s6-rc/default.nix
+++ b/pkgs/development/skaware-packages/s6-rc/default.nix
@@ -19,7 +19,6 @@ skawarePackages.buildPackage {
     sha256 = "sha256-Ywke3FG/xhhUd934auDB+iFRDCvy8IJs6IkirP6O/As=";
     description = "mdoc(7) versions of the documentation for the s6-rc service manager";
     maintainers = [ lib.maintainers.qyliss ];
-    withUpdateScript = false;
   };
 
   description = "Service manager for s6-based systems";
