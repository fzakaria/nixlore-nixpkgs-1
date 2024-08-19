From: "Leon" <leon.erd@student.uibk.ac.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos/hyprland: use lib.mkDefault for enableWlrPortal
Date: Mon, 19 Aug 2024 05:14:32 +0000
Message-ID: <335732.patch.e8106db7230c@nixpkgs.nixlore.dev>
In-Reply-To: <335732@nixpkgs.nixlore.dev>
References: <335732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335732/commits/e8106db7230c957ec18f4f1fd865b0eeaef86f15
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5b216845b6976077cf6b117107c9366bef561345)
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
 
