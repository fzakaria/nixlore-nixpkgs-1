From: "Leon" <99900077+leon-erd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos/hyprland: enable xdg.portal by default
Date: Mon, 19 Aug 2024 05:14:31 +0000
Message-ID: <335732.patch.326d906fc4ed@nixpkgs.nixlore.dev>
In-Reply-To: <335732@nixpkgs.nixlore.dev>
References: <335732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335732/commits/326d906fc4ed9c3d21eb6dedfdfd122e46b5d188
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9585e5d3aa0ad34b9e6a3bc2b3a1b4ca13befc85)
---
 nixos/modules/programs/wayland/hyprland.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
index 98779ea7d03a..29bae526bb20 100644
--- a/nixos/modules/programs/wayland/hyprland.nix
+++ b/nixos/modules/programs/wayland/hyprland.nix
@@ -56,6 +56,7 @@ in
       services.displayManager.sessionPackages = [ cfg.package ];
 
       xdg.portal = {
+        enable = true;
         extraPortals = [ cfg.portalPackage ];
         configPackages = lib.mkDefault [ cfg.package ];
       };
