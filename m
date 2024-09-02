From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipewire: disable webrtc-audio-processing if unavailable
Date: Mon, 02 Sep 2024 13:42:12 +0000
Message-ID: <339012.patch.437364b43456@nixpkgs.nixlore.dev>
In-Reply-To: <339012@nixpkgs.nixlore.dev>
References: <339012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339012/commits/437364b43456d53e0903d4cdd2afbf1e6bc09196
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

webrtc-audio-processing only supports specific architectures, so for
unsupported architectures, we have to disable it for pipewire to
build.

Co-authored-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/development/libraries/pipewire/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index 6d5a19409b69..34d5a558059f 100644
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
   version = "1.2.5";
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
