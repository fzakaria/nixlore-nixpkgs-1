From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosModules.monado: format using nixfmt
Date: Sun, 03 Nov 2024 13:47:15 +0000
Message-ID: <353382.patch.5bfad8d9f679@nixpkgs.nixlore.dev>
In-Reply-To: <353382@nixpkgs.nixlore.dev>
References: <353382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353382/commits/5bfad8d9f6797b085dea3b00a641131e64b5969e
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/monado.nix | 28 +++++++++++++++-------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
index 9140683df34c..1c6b73c04f6a 100644
--- a/nixos/modules/services/hardware/monado.nix
+++ b/nixos/modules/services/hardware/monado.nix
@@ -1,10 +1,18 @@
-{ config
-, lib
-, pkgs
-, ...
+{
+  config,
+  lib,
+  pkgs,
+  ...
 }:
 let
-  inherit (lib) mkDefault mkEnableOption mkIf mkOption mkPackageOption types;
+  inherit (lib)
+    mkDefault
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    types
+    ;
 
   cfg = config.services.monado;
 
@@ -27,7 +35,8 @@ in
       example = true;
     };
 
-    highPriority = mkEnableOption "high priority capability for monado-service"
+    highPriority =
+      mkEnableOption "high priority capability for monado-service"
       // mkOption { default = true; };
   };
 
@@ -61,9 +70,10 @@ in
 
         serviceConfig = {
           ExecStart =
-            if cfg.highPriority
-            then "${config.security.wrapperDir}/monado-service"
-            else lib.getExe' cfg.package "monado-service";
+            if cfg.highPriority then
+              "${config.security.wrapperDir}/monado-service"
+            else
+              lib.getExe' cfg.package "monado-service";
           Restart = "no";
         };
 
