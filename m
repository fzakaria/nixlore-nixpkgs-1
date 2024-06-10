From: "Leon" <leon.erd@student.uibk.ac.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/hyprland: use lib.mkDefault for enableWlrPortal
Date: Mon, 10 Jun 2024 10:30:59 +0000
Message-ID: <318759.patch.5b216845b697@nixpkgs.nixlore.dev>
In-Reply-To: <318759@nixpkgs.nixlore.dev>
References: <318759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318759/commits/5b216845b6976077cf6b117107c9366bef561345
X-GitHub-Login: leon-erd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/hyprland.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
index 29bae526bb20..5a21bd153b63 100644
--- a/nixos/modules/programs/wayland/hyprland.nix
+++ b/nixos/modules/programs/wayland/hyprland.nix
@@ -71,7 +71,7 @@ in
     (import ./wayland-session.nix {
       inherit lib pkgs;
       enableXWayland = cfg.xwayland.enable;
-      enableWlrPortal = false; # Hyprland has its own portal, wlr is not needed
+      enableWlrPortal = lib.mkDefault false; # Hyprland has its own portal, wlr is not needed
     })
   ]);
 
