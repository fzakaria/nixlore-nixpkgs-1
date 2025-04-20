From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/24] CuboCore.corehunt: 4.5.0 -> 5.0.0
Date: Sun, 20 Apr 2025 01:21:54 +0000
Message-ID: <400220.patch.fafa0c37db50@nixpkgs.nixlore.dev>
In-Reply-To: <400220@nixpkgs.nixlore.dev>
References: <400220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400220/commits/fafa0c37db50ced7d48e5ade677a61356868bbb6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/cubocore/coreapps/corehunt/-/compare/v4.5.0...v5.0.0
---
 .../cubocore-packages/corehunt/default.nix    | 27 ++++++++++---------
 pkgs/top-level/cubocore-packages.nix          |  2 +-
 2 files changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/misc/cubocore-packages/corehunt/default.nix b/pkgs/applications/misc/cubocore-packages/corehunt/default.nix
index 61d585e347fe..bce9d730a27c 100644
--- a/pkgs/applications/misc/cubocore-packages/corehunt/default.nix
+++ b/pkgs/applications/misc/cubocore-packages/corehunt/default.nix
@@ -1,42 +1,43 @@
 {
-  mkDerivation,
   lib,
+  stdenv,
   fetchFromGitLab,
-  qtbase,
+  qt6,
   cmake,
   ninja,
   libcprime,
   libcsys,
 }:
 
-mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "corehunt";
-  version = "4.5.0";
+  version = "5.0.0";
 
   src = fetchFromGitLab {
     owner = "cubocore/coreapps";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-Xir1RQG7AlO166lZq1TJssiWoSixY6EfLEjxek+9ifo=";
+    repo = "corehunt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QJJ+e+5UKka1Hbrtyn+agpJ7FLADHupZt41K8Mq8H4c=";
   };
 
   nativeBuildInputs = [
     cmake
     ninja
+    qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
-    qtbase
+    qt6.qtbase
     libcprime
     libcsys
   ];
 
-  meta = with lib; {
+  meta = {
     description = "File finder utility from the C Suite";
     mainProgram = "corehunt";
     homepage = "https://gitlab.com/cubocore/coreapps/corehunt";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ dan4ik605743 ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ dan4ik605743 ];
+    platforms = lib.platforms.linux;
   };
-}
+})
diff --git a/pkgs/top-level/cubocore-packages.nix b/pkgs/top-level/cubocore-packages.nix
index 923d866ec315..47b28bdd5118 100644
--- a/pkgs/top-level/cubocore-packages.nix
+++ b/pkgs/top-level/cubocore-packages.nix
@@ -31,7 +31,7 @@ let
         inherit libcprime libcsys;
       };
 
-      corehunt = libsForQt5.callPackage ../applications/misc/cubocore-packages/corehunt {
+      corehunt = callPackage ../applications/misc/cubocore-packages/corehunt {
         inherit libcprime libcsys;
       };
 
