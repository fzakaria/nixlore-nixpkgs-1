From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] nixos.windowmaker: rewrite
Date: Tue, 20 Aug 2024 01:10:59 +0000
Message-ID: <335961.patch.852446942a6e@nixpkgs.nixlore.dev>
In-Reply-To: <335961@nixpkgs.nixlore.dev>
References: <335961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335961/commits/852446942a6ed6b981349aacebe7eec156206e34
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../x11/window-managers/windowmaker.nix       | 45 +++++++++++++++----
 1 file changed, 37 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/windowmaker.nix b/nixos/modules/services/x11/window-managers/windowmaker.nix
index b62723758056..36935803fc73 100644
--- a/nixos/modules/services/x11/window-managers/windowmaker.nix
+++ b/nixos/modules/services/x11/window-managers/windowmaker.nix
@@ -1,25 +1,54 @@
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
+  inherit (lib)
+    mkEnableOption
+    mkPackageOption
+    mkOption
+    literalExpression
+    mkIf
+    singleton
+    ;
+  inherit (lib.types) functionTo listOf package;
   cfg = config.services.xserver.windowManager.windowmaker;
 in
 {
-  ###### interface
   options = {
-    services.xserver.windowManager.windowmaker.enable = mkEnableOption "windowmaker";
+    services.xserver.windowManager.windowmaker = {
+      enable = mkEnableOption "windowmaker";
+      package = mkPackageOption pkgs "windowmaker" { };
+      dockapps = mkOption {
+        type = functionTo (listOf package);
+        default = _: [ ];
+        defaultText = literalExpression ''
+          windowmaker: with windowmaker.dockapps; [ ];
+        '';
+        description = ''
+          Extra dockapps available to WindowMaker.
+        '';
+        example = literalExpression ''
+          windowmaker: with windowmaker.dockapps; [
+            cputnik
+            wmcube
+          ];
+        '';
+      };
+    };
   };
 
-  ###### implementation
   config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ] ++ cfg.dockapps cfg.package;
     services.xserver.windowManager.session = singleton {
       name = "windowmaker";
       start = ''
-        ${pkgs.windowmaker}/bin/wmaker &
+        ${lib.getExe cfg.package} &
         waitPID=$!
       '';
     };
-    environment.systemPackages = [ pkgs.windowmaker ];
   };
 }
