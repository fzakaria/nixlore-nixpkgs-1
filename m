From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipewire: Add bluezSupport parameter
Date: Thu, 01 May 2025 19:53:35 +0000
Message-ID: <403420.patch.5b25f97f2e94@nixpkgs.nixlore.dev>
In-Reply-To: <403420@nixpkgs.nixlore.dev>
References: <403420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403420/commits/5b25f97f2e94c0b107acbfb87b1ca69f0d26aff4
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This knob is useful for building pipewire for embedded systems.
---
 pkgs/development/libraries/pipewire/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index efa365f517ff..de8d4b1e2ba2 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -39,6 +39,7 @@
   gst_all_1,
   ffmpeg,
   fftwFloat,
+  bluezSupport ? stdenv.hostPlatform.isLinux,
   bluez,
   sbc,
   libfreeaptx,
@@ -73,7 +74,6 @@ let
     webrtc-audio-processing
   ];
 
-  bluezSupport = stdenv.hostPlatform.isLinux;
   modemmanagerSupport = lib.meta.availableOn stdenv.hostPlatform modemmanager;
   libcameraSupport = lib.meta.availableOn stdenv.hostPlatform libcamera;
   ldacbtSupport = lib.meta.availableOn stdenv.hostPlatform ldacbt;
