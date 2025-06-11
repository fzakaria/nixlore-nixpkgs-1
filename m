From: "Daniel Sampliner" <samplinerD@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] s6-rc-man-pages: remove passthru.updateScript
Date: Wed, 11 Jun 2025 16:37:56 +0000
Message-ID: <415890.patch.16ca720e931d@nixpkgs.nixlore.dev>
In-Reply-To: <415890@nixpkgs.nixlore.dev>
References: <415890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415890/commits/16ca720e931d3fad04100a5a58909551e6748455
X-GitHub-Login: daniel-sampliner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently nix-update has a bug where it can downgrade versions when
fetching from sourcehut[^1].

Simply disabling the updateScript on this package for now.

[^1]: https://github.com/Mic92/nix-update/issues/271
---
 .../build-skaware-man-pages.nix               | 43 +++++++++++--------
 .../skaware-packages/s6-rc/default.nix        |  1 +
 2 files changed, 25 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/skaware-packages/build-skaware-man-pages.nix b/pkgs/development/skaware-packages/build-skaware-man-pages.nix
index 5506d70de502..67f34cdb66e0 100644
--- a/pkgs/development/skaware-packages/build-skaware-man-pages.nix
+++ b/pkgs/development/skaware-packages/build-skaware-man-pages.nix
@@ -22,6 +22,8 @@
   owner ? "~flexibeast",
   # : string
   rev ? "v${version}",
+  # : boolean
+  withUpdateScript ? true,
 }:
 
 let
@@ -33,25 +35,28 @@ let
   };
 in
 
-stdenv.mkDerivation {
-  inherit pname version src;
+stdenv.mkDerivation (
+  {
+    inherit pname version src;
 
-  makeFlags = [
-    "MAN_DIR=${manDir}"
-  ];
-
-  dontBuild = true;
-
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--override-filename"
-      "pkgs/development/skaware-packages/${lib.removeSuffix "-man-pages" pname}/default.nix"
+    makeFlags = [
+      "MAN_DIR=${manDir}"
     ];
-  };
 
-  meta = with lib; {
-    inherit description license maintainers;
-    inherit (src.meta) homepage;
-    platforms = platforms.all;
-  };
-}
+    dontBuild = true;
+
+    meta = with lib; {
+      inherit description license maintainers;
+      inherit (src.meta) homepage;
+      platforms = platforms.all;
+    };
+  }
+  // lib.optionalAttrs withUpdateScript {
+    passthru.updateScript = nix-update-script {
+      extraArgs = [
+        "--override-filename"
+        "pkgs/development/skaware-packages/${lib.removeSuffix "-man-pages" pname}/default.nix"
+      ];
+    };
+  }
+)
diff --git a/pkgs/development/skaware-packages/s6-rc/default.nix b/pkgs/development/skaware-packages/s6-rc/default.nix
index 658f1111b305..6fb39ec5a46b 100644
--- a/pkgs/development/skaware-packages/s6-rc/default.nix
+++ b/pkgs/development/skaware-packages/s6-rc/default.nix
@@ -19,6 +19,7 @@ skawarePackages.buildPackage {
     sha256 = "sha256-Ywke3FG/xhhUd934auDB+iFRDCvy8IJs6IkirP6O/As=";
     description = "mdoc(7) versions of the documentation for the s6-rc service manager";
     maintainers = [ lib.maintainers.qyliss ];
+    withUpdateScript = false;
   };
 
   description = "Service manager for s6-based systems";
