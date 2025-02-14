From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] rtabmap: cleanup
Date: Fri, 14 Feb 2025 12:15:13 +0000
Message-ID: <382027.patch.e5102e873de1@nixpkgs.nixlore.dev>
In-Reply-To: <382027@nixpkgs.nixlore.dev>
References: <382027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382027/commits/e5102e873de18e4aa9374bc365c7b8d75c3f3edb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtabmap/package.nix | 43 +++++++++++++++++++----------
 1 file changed, 28 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/rt/rtabmap/package.nix b/pkgs/by-name/rt/rtabmap/package.nix
index fed1babcb608..c3e5f9d5814e 100644
--- a/pkgs/by-name/rt/rtabmap/package.nix
+++ b/pkgs/by-name/rt/rtabmap/package.nix
@@ -2,45 +2,53 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  pkg-config,
+
+  # nativeBuildInputs
   cmake,
+  libsForQt5,
+  pkg-config,
+  wrapGAppsHook3,
+
+  # buildInputs
   opencv,
   pcl,
+  liblapack,
+  xorg,
   libusb1,
   eigen,
   g2o,
   ceres-solver,
-  zed-open-capture,
-  hidapi,
   octomap,
   freenect,
   libdc1394,
-  libsForQt5,
   libGL,
   libGLU,
   vtkWithQt5,
-  wrapGAppsHook3,
-  liblapack,
-  xorg,
+  zed-open-capture,
+  hidapi,
+
+  # passthru
+  gitUpdater,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "rtabmap";
   version = "0.21.4.1";
 
   src = fetchFromGitHub {
     owner = "introlab";
     repo = "rtabmap";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-y/p1uFSxVQNXO383DLGCg4eWW7iu1esqpWlyPMF3huk=";
   };
 
   nativeBuildInputs = [
     cmake
-    pkg-config
     libsForQt5.wrapQtAppsHook
+    pkg-config
     wrapGAppsHook3
   ];
+
   buildInputs = [
     ## Required
     opencv
@@ -71,11 +79,16 @@ stdenv.mkDerivation rec {
   # Disable warnings that are irrelevant to us as packagers
   cmakeFlags = [ "-Wno-dev" ];
 
-  meta = with lib; {
+  passthru = {
+    updateScript = gitUpdater { };
+  };
+
+  meta = {
     description = "Real-Time Appearance-Based 3D Mapping";
     homepage = "https://introlab.github.io/rtabmap/";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ marius851000 ];
-    platforms = with platforms; linux;
+    changelog = "https://github.com/introlab/rtabmap/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ marius851000 ];
+    platforms = with lib.platforms; linux;
   };
-}
+})
