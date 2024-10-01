From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] davinci-resolve: add icon to desktop item
Date: Tue, 01 Oct 2024 03:22:13 +0000
Message-ID: <345635.patch.fc7774c4c618@nixpkgs.nixlore.dev>
In-Reply-To: <345635@nixpkgs.nixlore.dev>
References: <345635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345635/commits/fc7774c4c6180ee152095bd7aa370e7bc03f2f9f
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5ff3569dc81599e0df35f923938b1164ade8f640)
---
 pkgs/applications/video/davinci-resolve/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
index 381fa3e04c8c..be18304386cb 100644
--- a/pkgs/applications/video/davinci-resolve/default.nix
+++ b/pkgs/applications/video/davinci-resolve/default.nix
@@ -169,7 +169,7 @@ let
           desktopName = "Davinci Resolve${lib.optionalString studioVariant " Studio"}";
           genericName = "Video Editor";
           exec = "davinci-resolve${lib.optionalString studioVariant "-studio"}";
-          # icon = "DV_Resolve";
+          icon = "davinci-resolve${lib.optionalString studioVariant "-studio"}";
           comment = "Professional video editing, color, effects and audio post-processing";
           categories = [
             "AudioVideo"
@@ -255,8 +255,9 @@ buildFHSEnv {
   }";
 
   extraInstallCommands = ''
-    mkdir -p $out/share/applications
+    mkdir -p $out/share/applications $out/share/icons/hicolor/128x128/apps
     ln -s ${davinci}/share/applications/*.desktop $out/share/applications/
+    ln -s ${davinci}/graphics/DV_Resolve.png $out/share/icons/hicolor/128x128/apps/davinci-resolve${lib.optionalString studioVariant "-studio"}.png
   '';
 
   passthru = {
