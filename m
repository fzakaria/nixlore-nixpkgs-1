From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/24] CuboCore.libcsys: 4.5.0 -> 5.0.0
Date: Sun, 20 Apr 2025 01:21:49 +0000
Message-ID: <400220.patch.7ec155af1c02@nixpkgs.nixlore.dev>
In-Reply-To: <400220@nixpkgs.nixlore.dev>
References: <400220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400220/commits/7ec155af1c02e23c65bbbfb52139bc1699174bba
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/cubocore/libcsys/-/compare/v4.5.0...v5.0.0
---
 .../cubocore-packages/libcsys/default.nix     | 28 ++++++++++---------
 pkgs/top-level/cubocore-packages.nix          |  2 +-
 2 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/misc/cubocore-packages/libcsys/default.nix b/pkgs/applications/misc/cubocore-packages/libcsys/default.nix
index ba9162ed33c8..d48596c9c78f 100644
--- a/pkgs/applications/misc/cubocore-packages/libcsys/default.nix
+++ b/pkgs/applications/misc/cubocore-packages/libcsys/default.nix
@@ -1,22 +1,22 @@
 {
-  mkDerivation,
   lib,
+  stdenv,
   fetchFromGitLab,
   udisks2,
-  qtbase,
+  qt6,
   cmake,
   ninja,
 }:
 
-mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libcsys";
-  version = "4.5.0";
+  version = "5.0.0";
 
   src = fetchFromGitLab {
     owner = "cubocore";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-1MHyx01w+dCeAeumcSXRBStgAec2yu1rLwaZaCXRgTc=";
+    repo = "libcsys";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-53vneIR2uy3VtbnOlEHl1anj3nXA3MU2KQt1PWm7KGI=";
   };
 
   nativeBuildInputs = [
@@ -25,15 +25,17 @@ mkDerivation rec {
   ];
 
   buildInputs = [
-    qtbase
+    qt6.qtbase
     udisks2
   ];
 
-  meta = with lib; {
+  dontWrapQtApps = true;
+
+  meta = {
     description = "Library for managing drive and getting system resource information in real time";
     homepage = "https://gitlab.com/cubocore/libcsys";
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
index d237d7b91be0..7f345d79e5c7 100644
--- a/pkgs/top-level/cubocore-packages.nix
+++ b/pkgs/top-level/cubocore-packages.nix
@@ -12,7 +12,7 @@ let
       # Libs
       libcprime = callPackage ../applications/misc/cubocore-packages/libcprime { };
 
-      libcsys = libsForQt5.callPackage ../applications/misc/cubocore-packages/libcsys { };
+      libcsys = callPackage ../applications/misc/cubocore-packages/libcsys { };
 
       # Apps
       coreaction = callPackage ../applications/misc/cubocore-packages/coreaction {
