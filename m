From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hyprland: fix call to wayland-session.nix
Date: Tue, 22 Apr 2025 23:02:46 +0000
Message-ID: <400957.patch.5c3ce773b1b3@nixpkgs.nixlore.dev>
In-Reply-To: <400957@nixpkgs.nixlore.dev>
References: <400957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400957/commits/5c3ce773b1b31bb78fc7cbf5793edfab0bd3454a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 09879a452b37bb07d02599a247cd22aa87b8e864)
---
 nixos/modules/programs/wayland/hyprland.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
index d00f2a188d6d..5fa330362aa7 100644
--- a/nixos/modules/programs/wayland/hyprland.nix
+++ b/nixos/modules/programs/wayland/hyprland.nix
@@ -115,7 +115,7 @@ in
       (import ./wayland-session.nix {
         inherit lib pkgs;
         enableXWayland = cfg.xwayland.enable;
-        enableWlrPortal = lib.mkDefault false; # Hyprland has its own portal, wlr is not needed
+        enableWlrPortal = false; # Hyprland has its own portal, wlr is not needed
       })
     ]
   );
