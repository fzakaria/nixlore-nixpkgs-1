From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] wlroots-hyprland: remove unnecessary overrideAttrs
Date: Thu, 23 Nov 2023 02:50:55 +0000
Message-ID: <269359.patch.e5ffde60d57a@nixpkgs.nixlore.dev>
In-Reply-To: <269359@nixpkgs.nixlore.dev>
References: <269359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269359/commits/e5ffde60d57ad667b93216055c5085ec60cee2e9
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/hyprwm/hyprland/wlroots.nix        | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland/wlroots.nix b/pkgs/applications/window-managers/hyprwm/hyprland/wlroots.nix
index a77526abb508..18a31d3cc8ad 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland/wlroots.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland/wlroots.nix
@@ -1,9 +1,7 @@
 { fetchFromGitLab
 , wlroots
-, libdisplay-info
-, libliftoff
-, hwdata
 }:
+
 wlroots.overrideAttrs
   (old: {
     version = "0.17.0-dev";
@@ -17,10 +15,4 @@ wlroots.overrideAttrs
     };
 
     pname = "${old.pname}-hyprland";
-
-    buildInputs = old.buildInputs ++ [
-      hwdata
-      libdisplay-info
-      libliftoff
-    ];
   })
