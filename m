From: "jan" <jan.lellmann@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] davinci-resolve: add BlackMagic RAW Speed Test
Date: Fri, 03 Jan 2025 20:54:50 +0000
Message-ID: <370719.patch.3459ea90bf34@nixpkgs.nixlore.dev>
In-Reply-To: <370719@nixpkgs.nixlore.dev>
References: <370719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370719/commits/3459ea90bf3407dba2d1c914eefa04b632cf8678
X-GitHub-Login: httpdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the speed test application wrapper and desktop item.
---
 pkgs/by-name/da/davinci-resolve/package.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index 1bc4f1f007a4..59f24b3bf992 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -279,10 +279,12 @@ resolveUdev = runCommandLocal "davinci-resolve${lib.optionalString studioVariant
 '';
 
 resolveIcons = runCommandLocal "davinci-resolve${lib.optionalString studioVariant "-studio"}-icons" {} ''
-  mkdir -p $out/share/icons/hicolor/128x128/apps
+  mkdir -p $out/share/icons/hicolor/{48x48,128x128,256x256}/apps
   ln -s ${davinci}/graphics/DV_Resolve.png $out/share/icons/hicolor/128x128/apps/davinci-resolve${lib.optionalString studioVariant "-studio"}.png
   ln -s ${davinci}/graphics/DV_Panels.png $out/share/icons/hicolor/128x128/apps/davinci-resolve${lib.optionalString studioVariant "-studio"}-panels.png
   ln -s ${davinci}/graphics/Remote_Monitoring.png $out/share/icons/hicolor/128x128/apps/davinci-resolve${lib.optionalString studioVariant "-studio"}-monitor.png
+  ln -s ${davinci}/graphics/blackmagicraw-speedtest_256x256_apps.png $out/share/icons/hicolor/256x256/apps/davinci-resolve${lib.optionalString studioVariant "-studio"}-raw-speed-test.png
+  ln -s ${davinci}/graphics/blackmagicraw-speedtest_48x48_apps.png $out/share/icons/hicolor/48x48/apps/davinci-resolve${lib.optionalString studioVariant "-studio"}-raw-speed-test.png
 '';
 
 wrapper = ''${fhs}/bin/${davinci.pname}-fhs'';
@@ -299,6 +301,8 @@ resolveShellWrapper = mkWrapper "davinci-resolve${lib.optionalString studioVaria
 
 panelSetupWrapper = mkWrapper "davinci-resolve${lib.optionalString studioVariant "-studio"}-panels" ["${davinci}/DaVinci Control Panels Setup/DaVinci Control Panels Setup"];
 
+rawSpeedTestWrapper = mkWrapper "davinci-resolve${lib.optionalString studioVariant "-studio"}-raw-speed-test" ["${davinci}/BlackmagicRAWSpeedTest/BlackmagicRAWSpeedTest"];
+
 remoteMonitorWrapper = mkWrapper "davinci-resolve${lib.optionalString studioVariant "-studio"}-monitor" ["${davinci}/bin/DaVinci Remote Monitor"];
 
 in
@@ -312,6 +316,7 @@ symlinkJoin {
     resolveWrapper
     resolveShellWrapper
     panelSetupWrapper
+    rawSpeedTestWrapper
 
     resolveUdev
     resolveIcons
@@ -348,6 +353,19 @@ symlinkJoin {
       ];
     })
 
+    (makeDesktopItem {
+      name = "davinci-resolve${lib.optionalString studioVariant "-studio"}-raw-speed-test";
+      desktopName = "DaVinci Resolve${lib.optionalString studioVariant " Studio"} Blackmagic RAW Speed Test";
+      exec = "${rawSpeedTestWrapper}/bin/davinci-resolve${lib.optionalString studioVariant "-studio"}-raw-speed-test";
+      icon = "davinci-resolve${lib.optionalString studioVariant "-studio"}-raw-speed-test";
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
