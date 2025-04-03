From: "nyukuru" <nicholasod@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/waybar: add settings option
Date: Thu, 03 Apr 2025 07:30:32 +0000
Message-ID: <395687.patch.eea74970e2ba@nixpkgs.nixlore.dev>
In-Reply-To: <395687@nixpkgs.nixlore.dev>
References: <395687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395687/commits/eea74970e2ba18066a5d75fb90af9381fb89f424
X-GitHub-Login: nyukuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/waybar.nix | 43 +++++++++++++++++++----
 1 file changed, 37 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/programs/wayland/waybar.nix b/nixos/modules/programs/wayland/waybar.nix
index 6e7199dbf425..249be9c83729 100644
--- a/nixos/modules/programs/wayland/waybar.nix
+++ b/nixos/modules/programs/wayland/waybar.nix
@@ -6,16 +6,16 @@
 }:
 
 let
+  json = pkgs.formats.json { };
   cfg = config.programs.waybar;
 in
 {
   options.programs.waybar = {
     enable = lib.mkEnableOption "waybar, a highly customizable Wayland bar for Sway and Wlroots based compositors";
-    package =
-      lib.mkPackageOption pkgs "waybar" { }
-      // lib.mkOption {
-        apply = pkg: pkg.override { systemdSupport = true; };
-      };
+    package = lib.mkPackageOption pkgs "waybar" { } // {
+      apply = pkg: pkg.override { systemdSupport = true; };
+    };
+
     systemd.target = lib.mkOption {
       type = lib.types.str;
       description = ''
@@ -23,10 +23,41 @@ in
       '';
       default = "graphical-session.target";
     };
+
+    settings = lib.mkOption {
+      type = json.type;
+      default = { };
+      description = "waybar configuration, see man waybar(5)";
+      example = lib.literalExpression ''
+        {
+          layer = "top";
+          modules-left = [ "sway/workspaces" "sway/mode" ];
+          modules-center = [ "sway/window" ];
+          modules-right = [ "battery" "clock" ];
+
+          "sway/window" = {
+            max-length = 50;
+          };
+
+          battery = {
+            format = "{capacity}% {icon}";
+            format-icons = ["" "" "" "" ""];
+          };
+
+          clock = {
+            format-alt = "{:%a, %d. %b  %H:%M}";
+          };
+        }
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable {
-    environment.systemPackages = [ cfg.package ];
+    environment = {
+      systemPackages = [ cfg.package ];
+      etc."xdg/waybar/config".source = json.generate "waybar-config" cfg.settings;
+    };
+
     systemd = {
       packages = [ cfg.package ];
       user.services.waybar.wantedBy = [ cfg.systemd.target ];
