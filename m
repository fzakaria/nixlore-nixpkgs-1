From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] teamspeak_client: use wrapQtAppsHook
Date: Thu, 07 Nov 2024 07:24:01 +0000
Message-ID: <354161.patch.1a5940c3e8b3@nixpkgs.nixlore.dev>
In-Reply-To: <354161@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161/commits/1a5940c3e8b33b356e26eb5d86bd5c1f637911d7
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/teamspeak/client.nix   | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
index 649d4b9f994e..5f343bc26d83 100644
--- a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
+++ b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
@@ -88,6 +88,7 @@ stdenv.mkDerivation rec {
     makeWrapper
     which
     perl # Installer script needs `shasum`
+    qt5.wrapQtAppsHook
   ];
 
   # This just runs the installer script. If it gets stuck at something like
@@ -141,14 +142,16 @@ stdenv.mkDerivation rec {
       mkdir -p $out/bin/
       ln -s $out/lib/teamspeak/ts3client $out/bin/ts3client
 
+      runHook postInstall
+    '';
+
+  preFixup =
+    ''
       wrapProgram $out/bin/ts3client \
-        --set QT_PLUGIN_PATH "${qt5.qtbase}/${qt5.qtbase.qtPluginPrefix}" \
     '' # wayland is currently broken, remove when TS3 fixes that
     + ''
       --set QT_QPA_PLATFORM xcb \
       --set NIX_REDIRECTS /usr/share/X11/xkb=${xkeyboard_config}/share/X11/xkb
-
-      runHook postInstall
     '';
 
   dontStrip = true;
