From: "fzdslr-nw" <fzdslr@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] pipewire: use webrtc-audio-processing v2
Date: Tue, 29 Apr 2025 10:01:54 +0000
Message-ID: <402787.patch.aecafce69966@nixpkgs.nixlore.dev>
In-Reply-To: <402787@nixpkgs.nixlore.dev>
References: <402787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402787/commits/aecafce699665da484910ae8656b5a2c9a73774c
X-GitHub-Login: FZDSLR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pipewire/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index 9e4ad498dc9a..a495a623c4f3 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -28,7 +28,6 @@
   vulkan-headers,
   vulkan-loader,
   webrtc-audio-processing,
-  webrtc-audio-processing_1,
   ncurses,
   readline, # meson can't find <7 as those versions don't have a .pc file
   lilv,
@@ -70,14 +69,10 @@
 }:
 
 let
-  webrtc-audio-processings = lib.filter (lib.meta.availableOn stdenv.hostPlatform) [
-    webrtc-audio-processing_1
-    webrtc-audio-processing
-  ];
-
   modemmanagerSupport = lib.meta.availableOn stdenv.hostPlatform modemmanager;
   libcameraSupport = lib.meta.availableOn stdenv.hostPlatform libcamera;
   ldacbtSupport = lib.meta.availableOn stdenv.hostPlatform ldacbt;
+  webrtcAudioProcessingSupport = lib.meta.availableOn stdenv.hostPlatform webrtc-audio-processing;
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -156,7 +151,7 @@ stdenv.mkDerivation (finalAttrs: {
       epoll-shim
       freebsd.libstdthreads
     ]
-    ++ lib.take 1 webrtc-audio-processings
+    ++ lib.optional webrtcAudioProcessingSupport webrtc-audio-processing
     ++ lib.optional stdenv.hostPlatform.isLinux alsa-lib
     ++ lib.optional ldacbtSupport ldacbt
     ++ lib.optional libcameraSupport libcamera
@@ -195,7 +190,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "installed_tests" true)
     (lib.mesonOption "installed_test_prefix" (placeholder "installedTests"))
     (lib.mesonOption "libjack-path" "${placeholder "jack"}/lib")
-    (lib.mesonEnable "echo-cancel-webrtc" (webrtc-audio-processings != [ ]))
+    (lib.mesonEnable "echo-cancel-webrtc" webrtcAudioProcessingSupport)
     (lib.mesonEnable "libcamera" (lib.meta.availableOn stdenv.hostPlatform libcamera))
     (lib.mesonEnable "libffado" ffadoSupport)
     (lib.mesonEnable "roc" rocSupport)
