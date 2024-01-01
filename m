From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] davinci-resolve: add icon to desktop item
Date: Mon, 01 Jan 2024 23:29:36 +0000
Message-ID: <278164.patch.5ff3569dc815@nixpkgs.nixlore.dev>
In-Reply-To: <278164@nixpkgs.nixlore.dev>
References: <278164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278164/commits/5ff3569dc81599e0df35f923938b1164ade8f640
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
