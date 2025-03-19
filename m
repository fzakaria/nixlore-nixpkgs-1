From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] CuboCore.corepdf: 4.5.0 -> 5.0.0
Date: Wed, 19 Mar 2025 18:12:27 +0000
Message-ID: <391343.patch.ef60570bf7d6@nixpkgs.nixlore.dev>
In-Reply-To: <391343@nixpkgs.nixlore.dev>
References: <391343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391343/commits/ef60570bf7d69bfce0c2bfe58305fda2b566d987
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/cubocore/coreapps/corepdf/-/compare/v4.5.0...v5.0.0
---
 .../cubocore-packages/corepdf/default.nix     | 37 ++++++++++---------
 pkgs/top-level/cubocore-packages.nix          |  2 +-
 2 files changed, 21 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/misc/cubocore-packages/corepdf/default.nix b/pkgs/applications/misc/cubocore-packages/corepdf/default.nix
index b45330fef2ce..fa4e8374b511 100644
--- a/pkgs/applications/misc/cubocore-packages/corepdf/default.nix
+++ b/pkgs/applications/misc/cubocore-packages/corepdf/default.nix
@@ -1,46 +1,49 @@
 {
-  mkDerivation,
   lib,
+  stdenv,
   fetchFromGitLab,
-  qtbase,
-  poppler,
-  qtwebengine,
+  kdePackages,
   cmake,
   ninja,
+  pkg-config,
   libcprime,
   libcsys,
+  qdocumentview,
 }:
 
-mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "corepdf";
-  version = "4.5.0";
+  version = "5.0.0";
 
   src = fetchFromGitLab {
     owner = "cubocore/coreapps";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-t3r/bF/uKoprdDoRjrmYTND0Jws+jX6tAGnBeqofBF8=";
+    repo = "corepdf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fhEuMk15yCA6IUasD9rJPR8sB+h0tz8niOQtXFIe7Uc=";
   };
 
   nativeBuildInputs = [
     cmake
     ninja
+    pkg-config
+    kdePackages.wrapQtAppsHook
   ];
 
   buildInputs = [
-    qtbase
-    poppler
-    qtwebengine
+    kdePackages.qtbase
+    kdePackages.qtwebengine
+    kdePackages.poppler
+    qdocumentview
     libcprime
     libcsys
   ];
 
-  meta = with lib; {
+  meta = {
     description = "PDF viewer from the C Suite";
     mainProgram = "corepdf";
     homepage = "https://gitlab.com/cubocore/coreapps/corepdf";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ dan4ik605743 ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ dan4ik605743 ];
+    platforms = lib.platforms.linux;
   };
-}
+})
diff --git a/pkgs/top-level/cubocore-packages.nix b/pkgs/top-level/cubocore-packages.nix
index b4d05641fbbc..2180e07e1454 100644
--- a/pkgs/top-level/cubocore-packages.nix
+++ b/pkgs/top-level/cubocore-packages.nix
@@ -55,7 +55,7 @@ let
         inherit libcprime libcsys;
       };
 
-      corepdf = libsForQt5.callPackage ../applications/misc/cubocore-packages/corepdf {
+      corepdf = callPackage ../applications/misc/cubocore-packages/corepdf {
         inherit libcprime libcsys;
       };
 
