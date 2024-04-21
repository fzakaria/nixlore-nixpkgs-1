From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] teamspeak_client: add ts3Plugins support
Date: Sun, 21 Apr 2024 22:11:07 +0000
Message-ID: <305852.patch.45d79e792877@nixpkgs.nixlore.dev>
In-Reply-To: <305852@nixpkgs.nixlore.dev>
References: <305852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305852/commits/45d79e7928771a3f5368d46d1c27ef31442b8c99
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows the user to install plugins packaged via Nix:

    teamspeak_client.override {
      ts3Plugins = [ teamspeak-pluginsdk.test_plugin ];
    }

Closes https://github.com/NixOS/nixpkgs/issues/146932
---
 .../instant-messengers/teamspeak/client.nix         | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
index 4c2208568419..0127705c21db 100644
--- a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
+++ b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
@@ -1,6 +1,8 @@
 { lib, stdenv, fetchurl, makeWrapper, makeDesktopItem, zlib, glib, libpng, freetype, openssl
 , xorg, fontconfig, qtbase, qtwebengine, qtwebchannel, qtsvg, qtwebsockets, xkeyboard_config
 , alsa-lib, libpulseaudio ? null, libredirect, quazip, which, unzip, perl, llvmPackages
+, symlinkJoin
+, ts3Plugins ? [ ]
 }:
 
 let
@@ -25,6 +27,11 @@ let
     genericName = "TeamSpeak";
     categories = [ "Network" ];
   };
+
+  plugins = symlinkJoin {
+    name = "ts3-plugins";
+    paths = map (p: p.ts3_plugin or (throw "plugin ${p} must have a `ts3_plugin` output!.")) ts3Plugins;
+  };
 in
 
 stdenv.mkDerivation rec {
@@ -90,6 +97,12 @@ stdenv.mkDerivation rec {
       cp pluginsdk/docs/client_html/images/logo.png $out/share/icons/hicolor/64x64/apps/teamspeak.png
       cp ${desktopItem}/share/applications/* $out/share/applications/
 
+    ''
+    + lib.optionalString (ts3Plugins != [ ]) ''
+      mkdir -p $out/lib/teamspeak/
+      ln -s ${plugins} $out/lib/teamspeak/plugins
+    ''
+    + ''
       mkdir -p $out/bin/
       makeWrapper $out/lib/teamspeak/ts3client $out/bin/ts3client \
         --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
