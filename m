From: "VeilSilence" <BoneFeaR@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio: fix NVENC
Date: Wed, 19 Feb 2025 14:45:11 +0000
Message-ID: <383402.patch.d8a76ef66dc8@nixpkgs.nixlore.dev>
In-Reply-To: <383402@nixpkgs.nixlore.dev>
References: <383402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383402/commits/d8a76ef66dc898b995983d0b38d24a83ba6861c7
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/video/obs-studio/default.nix | 37 ++++++++++---------
 1 file changed, 19 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index f4e19bd370ff..776418762f71 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -7,6 +7,8 @@
   nv-codec-headers-12,
   fetchFromGitHub,
   addDriverRunpath,
+  autoAddDriverRunpath,
+  cudaSupport ? config.cudaSupport,
   cmake,
   fdk_aac,
   ffmpeg,
@@ -62,8 +64,8 @@
 
 let
   inherit (lib) optional optionals;
-in
 
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-studio";
   version = "31.0.1";
@@ -84,14 +86,17 @@ stdenv.mkDerivation (finalAttrs: {
     ./fix-nix-plugin-path.patch
   ];
 
-  nativeBuildInputs = [
-    addDriverRunpath
-    cmake
-    ninja
-    pkg-config
-    wrapGAppsHook3
-    wrapQtAppsHook
-  ] ++ optional scriptingSupport swig;
+  nativeBuildInputs =
+    [
+      addDriverRunpath
+      cmake
+      ninja
+      pkg-config
+      wrapGAppsHook3
+      wrapQtAppsHook
+    ]
+    ++ optional scriptingSupport swig
+    ++ optional cudaSupport autoAddDriverRunpath;
 
   buildInputs =
     [
@@ -180,15 +185,11 @@ stdenv.mkDerivation (finalAttrs: {
   dontWrapGApps = true;
   preFixup =
     let
-      wrapperLibraries =
-        [
-          xorg.libX11
-          libvlc
-          libGL
-        ]
-        ++ optionals decklinkSupport [
-          blackmagic-desktop-video
-        ];
+      wrapperLibraries = [
+        xorg.libX11
+        libvlc
+        libGL
+      ] ++ optionals decklinkSupport [ blackmagic-desktop-video ];
     in
     ''
       qtWrapperArgs+=(
