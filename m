From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] davinci-resolve: Fix incorrect fields in desktop item
Date: Mon, 01 Jan 2024 23:29:33 +0000
Message-ID: <278164.patch.e3bb70e23b02@nixpkgs.nixlore.dev>
In-Reply-To: <278164@nixpkgs.nixlore.dev>
References: <278164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278164/commits/e3bb70e23b029ff58d8d9c6797982b545a99bf7e
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The exec was wrong—perhaps correct once-upon-a-time, but no more
- Differentiate for studio version
---
 pkgs/applications/video/davinci-resolve/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
index bca8bc1e48ed..86ff8786e566 100644
--- a/pkgs/applications/video/davinci-resolve/default.nix
+++ b/pkgs/applications/video/davinci-resolve/default.nix
@@ -165,10 +165,10 @@ let
 
       desktopItems = [
         (makeDesktopItem {
-          name = "davinci-resolve";
-          desktopName = "Davinci Resolve";
+          name = "davinci-resolve${lib.optionalString studioVariant "-studio"}";
+          desktopName = "Davinci Resolve${lib.optionalString studioVariant " Studio"}";
           genericName = "Video Editor";
-          exec = "resolve";
+          exec = "davinci-resolve${lib.optionalString studioVariant "-studio"}";
           # icon = "DV_Resolve";
           comment = "Professional video editing, color, effects and audio post-processing";
           categories = [
