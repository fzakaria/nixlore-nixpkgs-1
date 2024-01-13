From: "c_14" <git@c-14.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipewire: fix build without bluez support
Date: Sat, 13 Jan 2024 13:36:10 +0000
Message-ID: <280730.patch.ad9b654485f1@nixpkgs.nixlore.dev>
In-Reply-To: <280730@nixpkgs.nixlore.dev>
References: <280730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280730/commits/ad9b654485f1c920f6f960eda5eec7b51c63b806
X-GitHub-Login: c-14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add opusSupport option to manage pipewire's opus meson option and pull
in libopus when opus is enabled (default) and bluez is disabled.

Fixes #277076
---
 pkgs/development/libraries/pipewire/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index b53cd865ef30..c02d975ea7a1 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -58,6 +58,7 @@
 , avahi
 , raopSupport ? true
 , openssl
+, opusSupport ? true
 , rocSupport ? true
 , roc-toolkit
 , x11Support ? true
@@ -133,6 +134,7 @@ stdenv.mkDerivation(finalAttrs: {
   ++ lib.optionals bluezSupport [ bluez libfreeaptx liblc3 sbc fdk_aac libopus ]
   ++ lib.optional ldacbtSupport ldacbt
   ++ lib.optional nativeModemManagerSupport modemmanager
+  ++ lib.optional opusSupport libopus
   ++ lib.optional pulseTunnelSupport libpulseaudio
   ++ lib.optional zeroconfSupport avahi
   ++ lib.optional raopSupport openssl
@@ -171,6 +173,7 @@ stdenv.mkDerivation(finalAttrs: {
     (lib.mesonEnable "bluez5-codec-lc3plus" false)
     (lib.mesonEnable "bluez5-codec-lc3" bluezSupport)
     (lib.mesonEnable "bluez5-codec-ldac" ldacbtSupport)
+    (lib.mesonEnable "opus" opusSupport)
     (lib.mesonOption "sysconfdir" "/etc")
     (lib.mesonEnable "raop" raopSupport)
     (lib.mesonOption "session-managers" "")
