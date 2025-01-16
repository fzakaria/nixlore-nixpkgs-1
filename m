From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firefox: Remove obsolete native host configurations
Date: Thu, 16 Jan 2025 00:15:02 +0000
Message-ID: <374175.patch.4545eb3e01b7@nixpkgs.nixlore.dev>
In-Reply-To: <374175@nixpkgs.nixlore.dev>
References: <374175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374175/commits/4545eb3e01b7d9448a4c8bb24cfb85daf4f384da
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Warnings were generated since 23.11. It's probably time to clean up.
---
 .../networking/browsers/firefox/wrapper.nix   | 28 ++-----------------
 1 file changed, 2 insertions(+), 26 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 4790768ab399..48f829e340ae 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -5,10 +5,7 @@
 ## various stuff that can be plugged in
 , ffmpeg, xorg, alsa-lib, libpulseaudio, libcanberra-gtk3, libglvnd, libnotify, opensc
 , adwaita-icon-theme
-, browserpass, gnome-browser-connector, uget-integrator, plasma5Packages, bukubrow, pipewire
-, tridactyl-native
-, fx-cast-bridge
-, keepassxc
+, pipewire
 , udev
 , libkrb5
 , libva
@@ -36,7 +33,6 @@ let
     , icon ? applicationName
     , wmClass ? applicationName
     , nativeMessagingHosts ? []
-    , extraNativeMessagingHosts ? []
     , pkcs11Modules ? []
     , useGlvnd ? true
     , cfg ? config.${applicationName} or {}
@@ -65,27 +61,7 @@ let
       # PCSC-Lite daemon (services.pcscd) also must be enabled for firefox to access smartcards
       smartcardSupport = cfg.smartcardSupport or false;
 
-      deprecatedNativeMessagingHost = option: pkg:
-        if (cfg.${option} or false)
-          then
-            lib.warn "The cfg.${option} argument for `firefox.override` is deprecated, please add `pkgs.${pkg.pname}` to `nativeMessagingHosts` instead"
-            [pkg]
-          else [];
-
-      allNativeMessagingHosts = builtins.map lib.getBin (
-        nativeMessagingHosts
-          ++ deprecatedNativeMessagingHost "enableBrowserpass" browserpass
-          ++ deprecatedNativeMessagingHost "enableBukubrow" bukubrow
-          ++ deprecatedNativeMessagingHost "enableTridactylNative" tridactyl-native
-          ++ deprecatedNativeMessagingHost "enableGnomeExtensions" gnome-browser-connector
-          ++ deprecatedNativeMessagingHost "enableUgetIntegrator" uget-integrator
-          ++ deprecatedNativeMessagingHost "enablePlasmaBrowserIntegration" plasma5Packages.plasma-browser-integration
-          ++ deprecatedNativeMessagingHost "enableFXCastBridge" fx-cast-bridge
-          ++ deprecatedNativeMessagingHost "enableKeePassXC" keepassxc
-          ++ (if extraNativeMessagingHosts != []
-                then lib.warn "The extraNativeMessagingHosts argument for the Firefox wrapper is deprecated, please use `nativeMessagingHosts`" extraNativeMessagingHosts
-                else [])
-       );
+      allNativeMessagingHosts = builtins.map lib.getBin nativeMessagingHosts;
 
        libs = lib.optionals stdenv.hostPlatform.isLinux (
             [ udev libva libgbm libnotify xorg.libXScrnSaver cups pciutils vulkan-loader ]
