From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hyprland: fix call to wayland-session.nix
Date: Mon, 31 Mar 2025 10:16:10 +0000
Message-ID: <394858.patch.09879a452b37@nixpkgs.nixlore.dev>
In-Reply-To: <394858@nixpkgs.nixlore.dev>
References: <394858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394858/commits/09879a452b37bb07d02599a247cd22aa87b8e864
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/hyprland.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
index 21f8266d4292..1c827fc6bf31 100644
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
