From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] pipewire: disable webrtc-audio-processing if unavailable
Date: Tue, 31 Dec 2024 14:37:48 +0000
Message-ID: <369690.patch.fb23700129a7@nixpkgs.nixlore.dev>
In-Reply-To: <369690@nixpkgs.nixlore.dev>
References: <369690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369690/commits/fb23700129a781fb18938c5ec573bf47cc1470d9
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

webrtc-audio-processing only supports specific architectures, so for
unsupported architectures, we have to disable it for pipewire to
build.

Co-authored-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 437364b43456d53e0903d4cdd2afbf1e6bc09196)
---
 pkgs/development/libraries/pipewire/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index 8ddb73bb956c..c97cdea14143 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -57,6 +57,14 @@
 , libselinux
 }:
 
+let
+  webrtc-audio-processings =
+    lib.filter (lib.meta.availableOn stdenv.hostPlatform) [
+      webrtc-audio-processing_1
+      webrtc-audio-processing
+    ];
+in
+
 stdenv.mkDerivation(finalAttrs: {
   pname = "pipewire";
   version = "1.2.7";
@@ -122,7 +130,7 @@ stdenv.mkDerivation(finalAttrs: {
     readline
     sbc
   ] ++ (if enableSystemd then [ systemd ] else [ elogind udev ])
-  ++ (if lib.meta.availableOn stdenv.hostPlatform webrtc-audio-processing_1 then [ webrtc-audio-processing_1 ] else [ webrtc-audio-processing ])
+  ++ lib.take 1 webrtc-audio-processings
   ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform ldacbt) ldacbt
   ++ lib.optional zeroconfSupport avahi
   ++ lib.optional raopSupport openssl
@@ -140,6 +148,7 @@ stdenv.mkDerivation(finalAttrs: {
     (lib.mesonEnable "installed_tests" true)
     (lib.mesonOption "installed_test_prefix" (placeholder "installedTests"))
     (lib.mesonOption "libjack-path" "${placeholder "jack"}/lib")
+    (lib.mesonEnable "echo-cancel-webrtc" (webrtc-audio-processings != []))
     (lib.mesonEnable "libcamera" true)
     (lib.mesonEnable "libffado" ffadoSupport)
     (lib.mesonEnable "roc" rocSupport)
