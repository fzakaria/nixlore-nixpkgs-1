From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] wlroots-hyprland: version should be 0.18.0-dev
Date: Thu, 23 Nov 2023 02:50:59 +0000
Message-ID: <269359.patch.74cff0aa8d4b@nixpkgs.nixlore.dev>
In-Reply-To: <269359@nixpkgs.nixlore.dev>
References: <269359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269359/commits/74cff0aa8d4bcd631877fa1c25d79db726c1c9b6
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/window-managers/hyprwm/hyprland/wlroots.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland/wlroots.nix b/pkgs/applications/window-managers/hyprwm/hyprland/wlroots.nix
index 18a31d3cc8ad..84c1c79598f9 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland/wlroots.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland/wlroots.nix
@@ -1,10 +1,9 @@
 { fetchFromGitLab
 , wlroots
 }:
-
 wlroots.overrideAttrs
   (old: {
-    version = "0.17.0-dev";
+    version = "0.18.0-dev";
 
     src = fetchFromGitLab {
       domain = "gitlab.freedesktop.org";
@@ -14,5 +13,7 @@ wlroots.overrideAttrs
       hash = "sha256-7kvyoA91etzVEl9mkA/EJfB6z/PltxX7Xc4gcr7/xlo=";
     };
 
+    patches = [ ]; # don't inherit old.patches
+
     pname = "${old.pname}-hyprland";
   })
