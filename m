From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] obs-studio: 30.2.3 -> 31.0.1
Date: Sun, 29 Dec 2024 17:40:59 +0000
Message-ID: <369193.patch.1f6fe98d1e54@nixpkgs.nixlore.dev>
In-Reply-To: <369193@nixpkgs.nixlore.dev>
References: <369193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369193/commits/1f6fe98d1e545861c178475b7ad91d69757c49a1
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/video/obs-studio/default.nix | 27 ++-----------------
 .../obs-studio/fix-nix-plugin-path.patch      | 13 ---------
 2 files changed, 2 insertions(+), 38 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index 447af0b9b803..02ebf38f611f 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -65,13 +65,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-studio";
-  version = "30.2.3";
+  version = "31.0.1";
 
   src = fetchFromGitHub {
     owner = "obsproject";
     repo = "obs-studio";
     rev = finalAttrs.version;
-    hash = "sha256-4bAzW62xX9apKOAJyn3iys1bFdHj4re2reMZtlGsn5s=";
+    hash = "sha256-dwS/90j4WfcneAsGFwuABM7xqvq1+VSD2uDVdU/GgQo=";
     fetchSubmodules = true;
   };
 
@@ -81,29 +81,6 @@ stdenv.mkDerivation (finalAttrs: {
     # Lets obs-browser build against CEF 90.1.0+
     ./Enable-file-access-and-universal-access-for-file-URL.patch
     ./fix-nix-plugin-path.patch
-
-    # Fix libobs.pc for plugins on non-x86 systems
-    (fetchpatch {
-      name = "fix-arm64-cmake.patch";
-      url = "https://git.alpinelinux.org/aports/plain/community/obs-studio/broken-config.patch?id=a92887564dcc65e07b6be8a6224fda730259ae2b";
-      hash = "sha256-yRSw4VWDwMwysDB3Hw/tsmTjEQUhipvrVRQcZkbtuoI=";
-      includes = [ "*/CompilerConfig.cmake" ];
-    })
-
-    (fetchpatch {
-      name = "qt-6.8.patch";
-      url = "https://github.com/obsproject/obs-websocket/commit/d9befb9e0a4898695eef5ccbc91a4fac02027854.patch";
-      extraPrefix = "plugins/obs-websocket/";
-      stripLen = 1;
-      hash = "sha256-7SDBRr9G40b9DfbgdaYJxTeiDSLUfVixtMtM3cLTVZs=";
-    })
-
-    # Fix lossless audio, ffmpeg 7,1 compatibility issue
-    (fetchpatch {
-      name = "fix-lossless-audio.patch";
-      url = "https://github.com/obsproject/obs-studio/commit/dfc3a69c5276edf84c933035ff2a7e278fa13c9a.patch";
-      hash = "sha256-wiF3nolBpZKp7LR7NloNfJ+v4Uq/nBgwCVoKZX+VEMA=";
-    })
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/video/obs-studio/fix-nix-plugin-path.patch b/pkgs/applications/video/obs-studio/fix-nix-plugin-path.patch
index 13569e8499b5..68d030fe5108 100644
--- a/pkgs/applications/video/obs-studio/fix-nix-plugin-path.patch
+++ b/pkgs/applications/video/obs-studio/fix-nix-plugin-path.patch
@@ -1,16 +1,3 @@
-diff --git a/cmake/Modules/ObsDefaults_Linux.cmake b/cmake/Modules/ObsDefaults_Linux.cmake
-index fe8d72364..1c590fcdb 100644
---- a/cmake/Modules/ObsDefaults_Linux.cmake
-+++ b/cmake/Modules/ObsDefaults_Linux.cmake
-@@ -76,7 +76,7 @@ macro(setup_obs_project)
-     set(OBS_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")
-     set(OBS_DATA_PATH "${OBS_DATA_DESTINATION}")
- 
--    set(OBS_SCRIPT_PLUGIN_PATH "${CMAKE_INSTALL_PREFIX}/${OBS_SCRIPT_PLUGIN_DESTINATION}")
-+    set(OBS_SCRIPT_PLUGIN_PATH "${OBS_SCRIPT_PLUGIN_DESTINATION}")
-     set(CMAKE_INSTALL_RPATH "${CMAKE_INSTALL_PREFIX}/${OBS_LIBRARY_DESTINATION}")
-   else()
-     set(OBS_EXECUTABLE_DESTINATION "bin/${_ARCH_SUFFIX}bit")
 diff --git a/libobs/obs-nix.c b/libobs/obs-nix.c
 index 77c36be5e..fe8a04813 100644
 --- a/libobs/obs-nix.c
