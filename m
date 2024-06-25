From: "git@71rd.net" <git@71rd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/wayfire: fix import file with settings required to start service
Date: Tue, 25 Jun 2024 02:29:22 +0000
Message-ID: <322312.patch.3f55cc361c9f@nixpkgs.nixlore.dev>
In-Reply-To: <322312@nixpkgs.nixlore.dev>
References: <322312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322312/commits/3f55cc361c9f7a167b225efeb58097dd5b617454
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wayfire does not start without further configuration, when
programs.wayfire.enable is the only wayland wm enabled. When sway or a
similar program is also enabled that program imports wayland-session.nix
hiding the problem.

This imports wayland-session.nix and adds the option xwayland.enable to
pass to the file
---
 nixos/modules/programs/wayland/wayfire.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/wayland/wayfire.nix b/nixos/modules/programs/wayland/wayfire.nix
index 7acc5b2739cb..9e618cd65645 100644
--- a/nixos/modules/programs/wayland/wayfire.nix
+++ b/nixos/modules/programs/wayland/wayfire.nix
@@ -25,6 +25,7 @@ in
         Additional plugins to use with the wayfire window manager.
       '';
     };
+    xwayland.enable = lib.mkEnableOption "XWayland" // { default = true; };
   };
 
   config = let
@@ -33,7 +34,7 @@ in
       plugins = cfg.plugins;
     };
   in
-  lib.mkIf cfg.enable {
+  lib.mkIf cfg.enable (lib.mkMerge [{
     environment.systemPackages = [
       finalPackage
     ];
@@ -46,5 +47,10 @@ in
       # https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1050914
       config.wayfire.default = lib.mkDefault [ "wlr" "gtk" ];
     };
-  };
+  }
+  (import ./wayland-session.nix {
+    inherit  lib pkgs;
+    enableXWayland = cfg.xwayland.enable;
+    })
+  ]);
 }
