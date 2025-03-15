From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wayland-session: fix conflicts between users
Date: Sat, 15 Mar 2025 15:40:05 +0000
Message-ID: <390168.patch.4df2726a5c16@nixpkgs.nixlore.dev>
In-Reply-To: <390168@nixpkgs.nixlore.dev>
References: <390168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390168/commits/4df2726a5c16bf6c32242472b184a556b412d61b
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/wayland-session.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/wayland/wayland-session.nix b/nixos/modules/programs/wayland/wayland-session.nix
index de24bf73e630..096a98a402cb 100644
--- a/nixos/modules/programs/wayland/wayland-session.nix
+++ b/nixos/modules/programs/wayland/wayland-session.nix
@@ -14,12 +14,12 @@
 
   programs = {
     dconf.enable = lib.mkDefault true;
-    xwayland.enable = lib.mkDefault enableXWayland;
+    xwayland.enable = lib.mkIf enableXWayland (lib.mkDefault true);
   };
 
   services.graphical-desktop.enable = true;
 
-  xdg.portal.wlr.enable = enableWlrPortal;
+  xdg.portal.wlr.enable = lib.mkIf enableWlrPortal true;
   xdg.portal.extraPortals = lib.mkIf enableGtkPortal [
     pkgs.xdg-desktop-portal-gtk
   ];
