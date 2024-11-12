From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hyprland: only run the service on Hyprland
Date: Tue, 12 Nov 2024 12:57:59 +0000
Message-ID: <355416.patch.a58ba43a0bcf@nixpkgs.nixlore.dev>
In-Reply-To: <355416@nixpkgs.nixlore.dev>
References: <355416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355416/commits/a58ba43a0bcf283fe0196e241dd16671ed1198d4
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs uwsm enabled. You can do so by setting `programs.hyprland.withUWSM = true`
---
 nixos/modules/services/wayland/hypridle.nix | 24 ++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/wayland/hypridle.nix b/nixos/modules/services/wayland/hypridle.nix
index 83a081aa6741..0ba30c5dd9f7 100644
--- a/nixos/modules/services/wayland/hypridle.nix
+++ b/nixos/modules/services/wayland/hypridle.nix
@@ -10,17 +10,31 @@ let
 in
 {
   options.services.hypridle = {
-    enable = lib.mkEnableOption "hypridle, Hyprland's idle daemon";
+    enable = lib.mkEnableOption null // {
+      description = ''
+        Whether to enable Hypridle, Hyprland's idle daemon.
+
+        ::: {.note}
+        For this service to work properly on Hyprland, you
+        need to have `programs.hyprland.withUWSM` enabled.
+        :::
+      '';
+    };
     package = lib.mkPackageOption pkgs "hypridle" { };
   };
 
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
 
-    systemd = {
-      packages = [ cfg.package ];
-      user.services.hypridle.wantedBy = [ "graphical-session.target" ];
-      user.services.hypridle.path = [
+    systemd.packages = [ cfg.package ];
+
+    systemd.user.services.hypridle = {
+      # Service should be only be started on Hyprland
+      # this target is started by UWSM
+      wantedBy = [ "wayland-session@Hyprland.target" ];
+
+      # Essential package needed for the service to run properly
+      path = [
         config.programs.hyprland.package
         config.programs.hyprlock.package
         pkgs.procps
