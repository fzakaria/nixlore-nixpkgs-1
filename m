From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/24] CuboCore.coreimage: 4.5.0 -> 5.0.0
Date: Sun, 20 Apr 2025 01:21:55 +0000
Message-ID: <400220.patch.f9525795822b@nixpkgs.nixlore.dev>
In-Reply-To: <400220@nixpkgs.nixlore.dev>
References: <400220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400220/commits/f9525795822b4e5034b90dd2e2451973c3202b05
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/cubocore/coreapps/coreimage/-/compare/v4.5.0...v5.0.0
---
 .../cubocore-packages/coreimage/default.nix   | 27 ++++++++++---------
 pkgs/top-level/cubocore-packages.nix          |  2 +-
 2 files changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/misc/cubocore-packages/coreimage/default.nix b/pkgs/applications/misc/cubocore-packages/coreimage/default.nix
index d0c01f95c0d2..b891e9f132a0 100644
--- a/pkgs/applications/misc/cubocore-packages/coreimage/default.nix
+++ b/pkgs/applications/misc/cubocore-packages/coreimage/default.nix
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
   pname = "coreimage";
-  version = "4.5.0";
+  version = "5.0.0";
 
   src = fetchFromGitLab {
     owner = "cubocore/coreapps";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-SyGIeoYC4bTBWZ0adOfYJpWkW3/bvFNZg5zK2MN27kA=";
+    repo = "coreimage";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sgOxDKACb9D/TvjjHz09JwBpFoE8eXA4HixcbN+0FoE=";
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
     description = "Image viewer from the C Suite";
     mainProgram = "coreimage";
     homepage = "https://gitlab.com/cubocore/coreapps/coreimage";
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
index 47b28bdd5118..3bcd7ff1298e 100644
--- a/pkgs/top-level/cubocore-packages.nix
+++ b/pkgs/top-level/cubocore-packages.nix
@@ -35,7 +35,7 @@ let
         inherit libcprime libcsys;
       };
 
-      coreimage = libsForQt5.callPackage ../applications/misc/cubocore-packages/coreimage {
+      coreimage = callPackage ../applications/misc/cubocore-packages/coreimage {
         inherit libcprime libcsys;
       };
 
