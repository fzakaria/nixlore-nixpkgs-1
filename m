From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wayland-session: fix conflicts between users
Date: Sun, 30 Mar 2025 20:10:25 +0000
Message-ID: <394721.patch.ae711c3e33a9@nixpkgs.nixlore.dev>
In-Reply-To: <394721@nixpkgs.nixlore.dev>
References: <394721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394721/commits/ae711c3e33a9143e92cb1108b537321a365947f6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4df2726a5c16bf6c32242472b184a556b412d61b)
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
