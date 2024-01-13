From: "c_14" <git@c-14.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipewire: fix build without gstreamer support
Date: Sat, 13 Jan 2024 13:57:47 +0000
Message-ID: <280736.patch.ae8289448595@nixpkgs.nixlore.dev>
In-Reply-To: <280736@nixpkgs.nixlore.dev>
References: <280736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280736/commits/ae8289448595f3d974275f14fdb9d9231683d5b9
X-GitHub-Login: c-14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gate support for the gstreamer-device-provider behind the
gstreamerSuppert flag. gstreamer-device-provider requires glib-2.0 as
well as all the gstreamer dependences which are only pulled in when
gstreamerSupport is enabled.
---
 pkgs/development/libraries/pipewire/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index 0d1e3b03a09a..adc26cf1bc11 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -165,6 +165,7 @@ let
       "-Dlibpulse=${mesonEnableFeature pulseTunnelSupport}"
       "-Davahi=${mesonEnableFeature zeroconfSupport}"
       "-Dgstreamer=${mesonEnableFeature gstreamerSupport}"
+      "-Dgstreamer-device-provider=${mesonEnableFeature gstreamerSupport}"
       "-Dsystemd-system-service=${mesonEnableFeature enableSystemd}"
       "-Dudev=${mesonEnableFeature (!enableSystemd)}"
       "-Dffmpeg=${mesonEnableFeature ffmpegSupport}"
