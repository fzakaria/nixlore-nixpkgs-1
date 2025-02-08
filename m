From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webcamoid: 9.1.1 -> 9.2.3
Date: Sat, 08 Feb 2025 14:44:39 +0000
Message-ID: <380379.patch.9e77b9f22709@nixpkgs.nixlore.dev>
In-Reply-To: <380379@nixpkgs.nixlore.dev>
References: <380379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380379/commits/9e77b9f227097a584e6b63edd1eb445c595c6c04
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/webcamoid/default.nix | 38 ++++++++-----------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 16 insertions(+), 24 deletions(-)

diff --git a/pkgs/applications/video/webcamoid/default.nix b/pkgs/applications/video/webcamoid/default.nix
index 3ee2f0db92e9..615881abbe88 100644
--- a/pkgs/applications/video/webcamoid/default.nix
+++ b/pkgs/applications/video/webcamoid/default.nix
@@ -1,15 +1,14 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   pkg-config,
   libxcb,
-  mkDerivation,
   cmake,
   qtbase,
   qtdeclarative,
-  qtquickcontrols,
-  qtquickcontrols2,
+  wrapQtAppsHook,
+  qtsvg,
   ffmpeg,
   gst_all_1,
   libpulseaudio,
@@ -17,31 +16,23 @@
   jack2,
   v4l-utils,
 }:
-mkDerivation rec {
+
+stdenv.mkDerivation rec {
   pname = "webcamoid";
-  version = "9.1.1";
+  version = "9.2.3";
 
   src = fetchFromGitHub {
-    sha256 = "sha256-E2hHFrksJtdDLWiX7wL1z9LBbBKT04a853V8u+WiwbA=";
-    rev = version;
-    repo = "webcamoid";
     owner = "webcamoid";
+    repo = "webcamoid";
+    tag = version;
+    hash = "sha256-j4FiRQeFsrZD48P1CUESFytz9l/64Lz1EuOZp0ZSEmI=";
   };
 
-  patches = [
-    # Update mediawriterffmpeg.cpp for ffmpeg-7.0
-    (fetchpatch2 {
-      url = "https://github.com/webcamoid/webcamoid/commit/b4864f13ec8c2ec93ebb5c13d9293cf9c02c93fd.patch?full_index=1";
-      hash = "sha256-QasfVocxAzRMME03JFRfz7QQYXQGq4TSFiBsKL1g/wU=";
-    })
-  ];
-
   buildInputs = [
     libxcb
     qtbase
     qtdeclarative
-    qtquickcontrols
-    qtquickcontrols2
+    qtsvg
     ffmpeg
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
@@ -54,15 +45,16 @@ mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     cmake
+    wrapQtAppsHook
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Webcam Capture Software";
     longDescription = "Webcamoid is a full featured and multiplatform webcam suite.";
     homepage = "https://github.com/webcamoid/webcamoid/";
-    license = [ licenses.gpl3Plus ];
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ robaca ];
+    license = with lib.licenses; [ gpl3Plus ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ robaca ];
     mainProgram = "webcamoid";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f625b4590645..63e76d7b041c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15639,7 +15639,7 @@ with pkgs;
     plugins = with wayfirePlugins; [ wcm wf-shell ];
   };
 
-  webcamoid = libsForQt5.callPackage ../applications/video/webcamoid { };
+  webcamoid = qt6Packages.callPackage ../applications/video/webcamoid { };
 
   webcord = callPackage ../by-name/we/webcord/package.nix { electron = electron_33; };
 
