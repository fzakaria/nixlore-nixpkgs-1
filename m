From: "the-furry-hubofeverything" <hubblethewolverine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio: set libfdk build flag and add the license for it
Date: Fri, 12 Jan 2024 08:21:23 +0000
Message-ID: <280459.patch.3fa78f34f6dd@nixpkgs.nixlore.dev>
In-Reply-To: <280459@nixpkgs.nixlore.dev>
References: <280459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280459/commits/3fa78f34f6dd2d9e56039779d99f169d125dcbda
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d7886c5d8744578c859be099e4f147f2bb3664ab)
---
 pkgs/applications/video/obs-studio/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index fee8325bf6d5..440e00d28f3b 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -35,6 +35,7 @@
 , libcef
 , pciutils
 , pipewireSupport ? stdenv.isLinux
+, withFdk ? true
 , pipewire
 , libdrm
 , libajantv2
@@ -83,7 +84,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     curl
-    fdk_aac
     ffmpeg_4
     jansson
     libcef
@@ -112,7 +112,8 @@ stdenv.mkDerivation rec {
   ++ optionals scriptingSupport [ luajit python3 ]
   ++ optional alsaSupport alsa-lib
   ++ optional pulseaudioSupport libpulseaudio
-  ++ optionals pipewireSupport [ pipewire libdrm ];
+  ++ optionals pipewireSupport [ pipewire libdrm ]
+  ++ optional withFdk fdk_aac;
 
   # Copied from the obs-linuxbrowser
   postUnpack = ''
@@ -133,6 +134,7 @@ stdenv.mkDerivation rec {
     "-DBUILD_BROWSER=ON"
     "-DCEF_ROOT_DIR=../../cef"
     "-DENABLE_JACK=ON"
+    (lib.cmakeBool "ENABLE_LIBFDK" withFdk)
   ];
 
   dontWrapGApps = true;
@@ -170,8 +172,8 @@ stdenv.mkDerivation rec {
       video content, efficiently
     '';
     homepage = "https://obsproject.com";
-    maintainers = with maintainers; [ jb55 MP2E V materus ];
-    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ jb55 MP2E materus ];
+    license = with licenses; [ gpl2Plus ] ++ optional withFdk fraunhofer-fdk;
     platforms = [ "x86_64-linux" "i686-linux" "aarch64-linux" ];
     mainProgram = "obs";
   };
