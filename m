From: "jan" <jan.lellmann@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] davinci-resolve: add remote monitor
Date: Fri, 03 Jan 2025 20:54:49 +0000
Message-ID: <370719.patch.572e045b6835@nixpkgs.nixlore.dev>
In-Reply-To: <370719@nixpkgs.nixlore.dev>
References: <370719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370719/commits/572e045b68350d524c752a35804265680dfc1170
X-GitHub-Login: httpdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the remote monitor wrapper and desktop item.
---
 pkgs/by-name/da/davinci-resolve/package.nix | 25 +++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index 00c466c1226e..1bc4f1f007a4 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -282,6 +282,7 @@ resolveIcons = runCommandLocal "davinci-resolve${lib.optionalString studioVarian
   mkdir -p $out/share/icons/hicolor/128x128/apps
   ln -s ${davinci}/graphics/DV_Resolve.png $out/share/icons/hicolor/128x128/apps/davinci-resolve${lib.optionalString studioVariant "-studio"}.png
   ln -s ${davinci}/graphics/DV_Panels.png $out/share/icons/hicolor/128x128/apps/davinci-resolve${lib.optionalString studioVariant "-studio"}-panels.png
+  ln -s ${davinci}/graphics/Remote_Monitoring.png $out/share/icons/hicolor/128x128/apps/davinci-resolve${lib.optionalString studioVariant "-studio"}-monitor.png
 '';
 
 wrapper = ''${fhs}/bin/${davinci.pname}-fhs'';
@@ -298,6 +299,8 @@ resolveShellWrapper = mkWrapper "davinci-resolve${lib.optionalString studioVaria
 
 panelSetupWrapper = mkWrapper "davinci-resolve${lib.optionalString studioVariant "-studio"}-panels" ["${davinci}/DaVinci Control Panels Setup/DaVinci Control Panels Setup"];
 
+remoteMonitorWrapper = mkWrapper "davinci-resolve${lib.optionalString studioVariant "-studio"}-monitor" ["${davinci}/bin/DaVinci Remote Monitor"];
+
 in
 symlinkJoin {
 
@@ -305,6 +308,7 @@ symlinkJoin {
   inherit (davinci) version;
 
   paths = [
+
     resolveWrapper
     resolveShellWrapper
     panelSetupWrapper
@@ -343,6 +347,27 @@ symlinkJoin {
         "Graphics"
       ];
     })
+
+  ] ++ lib.lists.optionals studioVariant [
+
+    # remote monitor is not available in the non-studio version
+
+    remoteMonitorWrapper
+
+    (makeDesktopItem {
+      name = "davinci-resolve${lib.optionalString studioVariant "-studio"}-monitor";
+      desktopName = "DaVinci Resolve${lib.optionalString studioVariant " Studio"} Remote Monitor";
+      exec = "${remoteMonitorWrapper}/bin/davinci-resolve${lib.optionalString studioVariant "-studio"}-monitor";
+      icon = "davinci-resolve${lib.optionalString studioVariant "-studio"}-monitor";
+      startupNotify = true;
+      categories = [
+        "AudioVideo"
+        "AudioVideoEditing"
+        "Video"
+        "Graphics"
+      ];
+    })
+
   ];
 
   passthru = {
