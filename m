From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] teamspeak_client: refactor QT deps
Date: Thu, 07 Nov 2024 07:23:58 +0000
Message-ID: <354161.patch.cdd40cb89c34@nixpkgs.nixlore.dev>
In-Reply-To: <354161@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161/commits/cdd40cb89c34fb7c6b33130f4d762073a86054ec
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the modern method of accessing them and is compatible with by-name.
---
 .../instant-messengers/teamspeak/client.nix   | 21 ++++++++-----------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
index cd9c8de55df6..57118a5b95ed 100644
--- a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
+++ b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
@@ -12,16 +12,12 @@
   openssl,
   xorg,
   fontconfig,
-  qtbase,
-  qtwebengine,
-  qtwebchannel,
-  qtsvg,
-  qtwebsockets,
+  qt5,
+  libsForQt5,
   xkeyboard_config,
   alsa-lib,
   libpulseaudio ? null,
   libredirect,
-  quazip,
   which,
   perl,
   libcxx,
@@ -49,15 +45,16 @@ let
     xorg.libXext
     xorg.libX11
     alsa-lib
+    libpulseaudio
+    libsForQt5.quazip
+    libcxx
+  ] ++ (with qt5; [
     qtbase
     qtwebengine
     qtwebchannel
     qtsvg
     qtwebsockets
-    libpulseaudio
-    quazip
-    libcxx
-  ];
+  ]);
 
   desktopItem = makeDesktopItem {
     name = "teamspeak";
@@ -104,7 +101,7 @@ stdenv.mkDerivation rec {
   buildPhase = ''
     mv ts3client_linux_${arch} ts3client
     echo "patching ts3client..."
-    patchelf --replace-needed libquazip.so ${quazip}/lib/libquazip1-qt5.so ts3client
+    patchelf --replace-needed libquazip.so ${libsForQt5.quazip}/lib/libquazip1-qt5.so ts3client
     patchelf \
       --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
       --set-rpath ${lib.makeLibraryPath deps} \
@@ -135,7 +132,7 @@ stdenv.mkDerivation rec {
 
       wrapProgram $out/bin/ts3client \
         --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
-        --set QT_PLUGIN_PATH "${qtbase}/${qtbase.qtPluginPrefix}" \
+        --set QT_PLUGIN_PATH "${qt5.qtbase}/${qt5.qtbase.qtPluginPrefix}" \
     '' # wayland is currently broken, remove when TS3 fixes that
     + ''
       --set QT_QPA_PLATFORM xcb \
