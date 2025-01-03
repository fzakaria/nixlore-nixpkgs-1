From: "jan" <jan.lellmann@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] davinci-resolve: add RAW player
Date: Fri, 03 Jan 2025 20:54:53 +0000
Message-ID: <370719.patch.b8bcd000c8ed@nixpkgs.nixlore.dev>
In-Reply-To: <370719@nixpkgs.nixlore.dev>
References: <370719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370719/commits/b8bcd000c8ed1ab1e484aeef6fbf0ab6a1e0cda2
X-GitHub-Login: httpdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds a wrapper and desktop items to support the Blackmagic
Design RAW Player.
---
 pkgs/by-name/da/davinci-resolve/package.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index e9e624cf49f1..b822f8bab227 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -282,6 +282,8 @@ resolveIcons = runCommandLocal "${davinci.pname}-icons" {} ''
   ln -s ${davinci}/graphics/Remote_Monitoring.png $out/share/icons/hicolor/128x128/apps/${davinci.pname}-monitor.png
   ln -s ${davinci}/graphics/blackmagicraw-speedtest_256x256_apps.png $out/share/icons/hicolor/256x256/apps/${davinci.pname}-raw-speed-test.png
   ln -s ${davinci}/graphics/blackmagicraw-speedtest_48x48_apps.png $out/share/icons/hicolor/48x48/apps/${davinci.pname}-raw-speed-test.png
+  ln -s ${davinci}/graphics/blackmagicraw-player_256x256_apps.png $out/share/icons/hicolor/256x256/apps/${davinci.pname}-raw-player.png
+  ln -s ${davinci}/graphics/blackmagicraw-player_48x48_apps.png $out/share/icons/hicolor/48x48/apps/${davinci.pname}-raw-player.png
 '';
 
 wrapper = ''${fhs}/bin/${davinci.pname}-fhs'';
@@ -307,6 +309,8 @@ panelSetupWrapper = mkWrapper "${davinci.pname}-panels" "${davinci}/DaVinci Cont
 
 rawSpeedTestWrapper = mkWrapper "${davinci.pname}-raw-speed-test" "${davinci}/BlackmagicRAWSpeedTest/lib" "${davinci}/BlackmagicRAWSpeedTest/plugins" ["${davinci}/BlackmagicRAWSpeedTest/BlackmagicRAWSpeedTest"];
 
+rawPlayerWrapper = mkWrapper "${davinci.pname}-raw-player" "${davinci}/BlackmagicRAWPlayer/lib" "${davinci}/BlackmagicRAWPlayer/plugins" ["${davinci}/BlackmagicRAWPlayer/BlackmagicRAWPlayer"];
+
 remoteMonitorWrapper = mkWrapper "${davinci.pname}-monitor" "${davinci}/libs" "${davinci}/libs/plugins" ["${davinci}/bin/DaVinci Remote Monitor"];
 
 product = "DaVinci Resolve${lib.optionalString studioVariant " Studio"}";
@@ -322,6 +326,7 @@ symlinkJoin {
     resolveShellWrapper
     panelSetupWrapper
     rawSpeedTestWrapper
+    rawPlayerWrapper
     remoteMonitorWrapper
 
     resolveUdev
@@ -372,6 +377,21 @@ symlinkJoin {
       ];
     })
 
+    (makeDesktopItem {
+      name = "${davinci.pname}-raw-player";
+      desktopName = "${product} Blackmagic RAW Player";
+      exec = "${rawPlayerWrapper}/bin/${davinci.pname}-raw-player %f";
+      icon = "${davinci.pname}-raw-player";
+      mimeTypes = ["application/x-braw-clip" "application/x-braw-sidecar"];
+      terminal = false;
+      categories = [
+        "AudioVideo"
+        "AudioVideoEditing"
+        "Video"
+        "Graphics"
+      ];
+    })
+
   ] ++ lib.lists.optionals studioVariant [
 
     # remote monitor is not available in the non-studio version
