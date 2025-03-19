From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] CuboCore.corekeyboard: 4.5.0 -> 5.0.0
Date: Wed, 19 Mar 2025 18:12:24 +0000
Message-ID: <391343.patch.a845e52eadb2@nixpkgs.nixlore.dev>
In-Reply-To: <391343@nixpkgs.nixlore.dev>
References: <391343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391343/commits/a845e52eadb2aa9d7afcfd22d6ec631f4ff37762
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/cubocore/coreapps/corekeyboard/-/compare/v4.5.0...v5.0.0
---
 .../corekeyboard/default.nix                  | 29 +++++++++----------
 pkgs/top-level/cubocore-packages.nix          |  2 +-
 2 files changed, 15 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/misc/cubocore-packages/corekeyboard/default.nix b/pkgs/applications/misc/cubocore-packages/corekeyboard/default.nix
index d5df2a0bf830..4c7dffabe200 100644
--- a/pkgs/applications/misc/cubocore-packages/corekeyboard/default.nix
+++ b/pkgs/applications/misc/cubocore-packages/corekeyboard/default.nix
@@ -1,9 +1,8 @@
 {
-  mkDerivation,
   lib,
+  stdenv,
   fetchFromGitLab,
-  qtbase,
-  qtx11extras,
+  qt6,
   xorg,
   cmake,
   ninja,
@@ -11,37 +10,37 @@
   libcsys,
 }:
 
-mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "corekeyboard";
-  version = "4.5.0";
+  version = "5.0.0";
 
   src = fetchFromGitLab {
     owner = "cubocore/coreapps";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-Hylz1x9Wsk0iVhpNBFZJChsl3gIvJDICgpITjIXDZAg=";
+    repo = "corekeyboard";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-n7QbvRPZFMeUl/P4XiGYZDglZCA8Ftf08s5uzPmSyIQ=";
   };
 
   nativeBuildInputs = [
     cmake
     ninja
+    qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
-    qtbase
-    qtx11extras
+    qt6.qtbase
     xorg.libXtst
     xorg.libX11
     libcprime
     libcsys
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Virtual keyboard for X11 from the C Suite";
     mainProgram = "corekeyboard";
     homepage = "https://gitlab.com/cubocore/coreapps/corekeyboard";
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
index 4ab57de6e4c6..65df73f88860 100644
--- a/pkgs/top-level/cubocore-packages.nix
+++ b/pkgs/top-level/cubocore-packages.nix
@@ -43,7 +43,7 @@ let
         inherit libcprime libcsys;
       };
 
-      corekeyboard = libsForQt5.callPackage ../applications/misc/cubocore-packages/corekeyboard {
+      corekeyboard = callPackage ../applications/misc/cubocore-packages/corekeyboard {
         inherit libcprime libcsys;
       };
 
