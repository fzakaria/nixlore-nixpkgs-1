From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6ct: 0.9 -> 0.10
Date: Wed, 26 Feb 2025 08:36:33 +0000
Message-ID: <385202.patch.6742548414a7@nixpkgs.nixlore.dev>
In-Reply-To: <385202@nixpkgs.nixlore.dev>
References: <385202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385202/commits/6742548414a7590d2f0f406648426bf300f4b4b9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4c99525716bc98cea69f53a11526853b589e501e)
---
 pkgs/tools/misc/qt6ct/default.nix | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/misc/qt6ct/default.nix b/pkgs/tools/misc/qt6ct/default.nix
index 1a6db96d0023..a6495283da19 100644
--- a/pkgs/tools/misc/qt6ct/default.nix
+++ b/pkgs/tools/misc/qt6ct/default.nix
@@ -9,18 +9,16 @@
   qttools,
   wrapQtAppsHook,
 }:
-let
-  inherit (lib) getDev;
-in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "qt6ct";
-  version = "0.9";
+  version = "0.10";
 
   src = fetchFromGitHub {
-    owner = "trialuser02";
+    owner = "ilya-fedin";
     repo = "qt6ct";
-    rev = finalAttrs.version;
-    hash = "sha256-MmN/qPBlsF2mBST+3eYeXaq+7B3b+nTN2hi6CmxrILc=";
+    tag = finalAttrs.version;
+    hash = "sha256-ePY+BEpEcAq11+pUMjQ4XG358x3bXFQWwI1UAi+KmLo=";
   };
 
   nativeBuildInputs = [
@@ -36,17 +34,17 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   qmakeFlags = [
-    "LRELEASE_EXECUTABLE=${getDev qttools}/bin/lrelease"
+    "LRELEASE_EXECUTABLE=${lib.getDev qttools}/bin/lrelease"
     "PLUGINDIR=${placeholder "out"}/${qtbase.qtPluginPrefix}"
     "LIBDIR=${placeholder "out"}/lib"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Qt6 Configuration Tool";
-    homepage = "https://github.com/trialuser02/qt6ct";
-    platforms = platforms.linux;
-    license = licenses.bsd2;
-    maintainers = with maintainers; [
+    homepage = "https://github.com/ilya-fedin/qt6ct";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [
       Flakebi
       Scrumplex
     ];
