From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos.xonsh: add AndersonTorres as maintainer
Date: Fri, 19 Apr 2024 14:07:16 +0000
Message-ID: <305316.patch.5f6207016443@nixpkgs.nixlore.dev>
In-Reply-To: <305316@nixpkgs.nixlore.dev>
References: <305316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305316/commits/5f62070164439c9792f1365a4c52444fb1287a9d
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/xonsh.nix | 61 +++++++++++++++-----------------
 1 file changed, 28 insertions(+), 33 deletions(-)

diff --git a/nixos/modules/programs/xonsh.nix b/nixos/modules/programs/xonsh.nix
index fefe6b456c96..f6b7e2ea3e0f 100644
--- a/nixos/modules/programs/xonsh.nix
+++ b/nixos/modules/programs/xonsh.nix
@@ -1,48 +1,46 @@
-# This module defines global configuration for the xonsh.
-
-{ config, lib, pkgs, ... }:
-
-with lib;
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 
 let
-
   cfg = config.programs.xonsh;
-
 in
 
 {
+  meta = {
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+  };
 
   options = {
-
     programs.xonsh = {
-
-      enable = mkOption {
-        default = false;
-        description = ''
-          Whether to configure xonsh as an interactive shell.
+      enable = lib.mkEnableOption "xonsh";
+
+      package = lib.mkPackageOption pkgs "xonsh" {
+        example = ''
+          let
+            python3Packages = pkgs.python312Packages;
+            xonsh = pkgs.xonsh.override { inherit python3Packages; };
+          in xonsh.wrapper.override {
+            inherit xonsh;
+            extraPackages = ps: with ps; [ requests ];
+          }
         '';
-        type = types.bool;
       };
 
-      package = mkPackageOption pkgs "xonsh" {
-        example = "xonsh.override { extraPackages = ps: [ ps.requests ]; }";
-      };
-
-      config = mkOption {
+      config = lib.mkOption {
         default = "";
         description = "Control file to customize your shell behavior.";
-        type = types.lines;
+        type = lib.types.lines;
       };
-
     };
-
   };
 
-  config = mkIf cfg.enable {
-
+  config = lib.mkIf cfg.enable {
     environment.etc."xonsh/xonshrc".text = ''
-      # /etc/xonsh/xonshrc: DO NOT EDIT -- this file has been generated automatically.
-
+      # /etc/xonsh/xonshrc: machine-generated - DO NOT EDIT!
 
       if not ''${...}.get('__NIXOS_SET_ENVIRONMENT_DONE'):
           # The NixOS environment and thereby also $PATH
@@ -63,17 +61,14 @@ in
               aliases['ls'] = _ls_alias
           del _ls_alias
 
-
       ${cfg.config}
     '';
 
     environment.systemPackages = [ cfg.package ];
 
-    environment.shells =
-      [ "/run/current-system/sw/bin/xonsh"
-        "${cfg.package}/bin/xonsh"
-      ];
-
+    environment.shells = [
+      "/run/current-system/sw/bin/xonsh"
+      "${lib.getExe cfg.package}"
+    ];
   };
-
 }
