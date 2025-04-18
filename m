From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waybar: make the systemd target that pulls in waybar configurable
Date: Fri, 18 Apr 2025 08:28:05 +0000
Message-ID: <399673.patch.5737bd989d6d@nixpkgs.nixlore.dev>
In-Reply-To: <399673@nixpkgs.nixlore.dev>
References: <399673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399673/commits/5737bd989d6dc024a4a9b33e0bb71f7880c1e8ac
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is useful for instance when you only want one WM to pull in waybar,
and not all of them.
---
 nixos/modules/programs/wayland/waybar.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/wayland/waybar.nix b/nixos/modules/programs/wayland/waybar.nix
index 074537ea9ed3..6e7199dbf425 100644
--- a/nixos/modules/programs/wayland/waybar.nix
+++ b/nixos/modules/programs/wayland/waybar.nix
@@ -16,13 +16,20 @@ in
       // lib.mkOption {
         apply = pkg: pkg.override { systemdSupport = true; };
       };
+    systemd.target = lib.mkOption {
+      type = lib.types.str;
+      description = ''
+        The systemd target that will automatically start the Waybar service.
+      '';
+      default = "graphical-session.target";
+    };
   };
 
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
     systemd = {
       packages = [ cfg.package ];
-      user.services.waybar.wantedBy = [ "graphical-session.target" ];
+      user.services.waybar.wantedBy = [ cfg.systemd.target ];
     };
   };
 
