From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/niri: add an option to control the inclusion of xdg-desktop-portal-gtk
Date: Wed, 06 Nov 2024 13:29:34 +0000
Message-ID: <354021.patch.effa6fb1f9fc@nixpkgs.nixlore.dev>
In-Reply-To: <354021@nixpkgs.nixlore.dev>
References: <354021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354021/commits/effa6fb1f9fcded7ff0304f354775d8353864536
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/niri.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
index 4092969a3e45..5ff7cc896954 100644
--- a/nixos/modules/programs/wayland/niri.nix
+++ b/nixos/modules/programs/wayland/niri.nix
@@ -12,6 +12,10 @@ in
     enable = lib.mkEnableOption "Niri, a scrollable-tiling Wayland compositor";
 
     package = lib.mkPackageOption pkgs "niri" { };
+
+    enableGtkPortal = lib.mkEnableOption "the GTK3 XDG desktop portal" // {
+      default = true;
+    };
   };
 
   config = lib.mkIf cfg.enable (
@@ -44,6 +48,7 @@ in
         inherit lib pkgs;
         enableWlrPortal = false;
         enableXWayland = false;
+        inherit (cfg) enableGtkPortal;
       })
     ]
   );
