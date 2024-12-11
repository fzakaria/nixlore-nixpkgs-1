From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] nixos/wyoming-openwakeword: refresh module
Date: Wed, 11 Dec 2024 16:52:52 +0000
Message-ID: <364274.patch.0e327a55fea4@nixpkgs.nixlore.dev>
In-Reply-To: <364274@nixpkgs.nixlore.dev>
References: <364274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364274/commits/0e327a55fea4bca6ce8ff3b78e650500f61e89b9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-automation/wyoming/openwakeword.nix  | 64 +++++++++++--------
 1 file changed, 36 insertions(+), 28 deletions(-)

diff --git a/nixos/modules/services/home-automation/wyoming/openwakeword.nix b/nixos/modules/services/home-automation/wyoming/openwakeword.nix
index be6c2b74e122..7c3b21341f37 100644
--- a/nixos/modules/services/home-automation/wyoming/openwakeword.nix
+++ b/nixos/modules/services/home-automation/wyoming/openwakeword.nix
@@ -2,6 +2,7 @@
   config,
   lib,
   pkgs,
+  utils,
   ...
 }:
 
@@ -9,14 +10,11 @@ let
   cfg = config.services.wyoming.openwakeword;
 
   inherit (lib)
-    concatStringsSep
-    concatMapStringsSep
-    escapeShellArgs
+    concatMap
     mkOption
     mkEnableOption
     mkIf
     mkPackageOption
-    mkRemovedOptionModule
     types
     ;
 
@@ -24,20 +22,12 @@ let
     toString
     ;
 
+  inherit (utils)
+    escapeSystemdExecArgs
+    ;
 in
 
 {
-  imports = [
-    (mkRemovedOptionModule [
-      "services"
-      "wyoming"
-      "openwakeword"
-      "models"
-    ] "Configuring models has been removed, they are now dynamically discovered and loaded at runtime")
-  ];
-
-  meta.buildDocsInSandbox = false;
-
   options.services.wyoming.openwakeword = with types; {
     enable = mkEnableOption "Wyoming openWakeWord server";
 
@@ -79,10 +69,10 @@ in
     };
 
     threshold = mkOption {
-      type = float;
+      type = numbers.between 0.0 1.0;
       default = 0.5;
       description = ''
-        Activation threshold (0-1), where higher means fewer activations.
+        Activation threshold (0.0-1.0), where higher means fewer activations.
 
         See trigger level for the relationship between activations and
         wake word detections.
@@ -91,7 +81,7 @@ in
     };
 
     triggerLevel = mkOption {
-      type = int;
+      type = ints.unsigned;
       default = 1;
       description = ''
         Number of activations before a detection is registered.
@@ -107,7 +97,6 @@ in
       description = ''
         Extra arguments to pass to the server commandline.
       '';
-      apply = escapeShellArgs;
     };
   };
 
@@ -127,15 +116,34 @@ in
         DynamicUser = true;
         User = "wyoming-openwakeword";
         # https://github.com/home-assistant/addons/blob/master/openwakeword/rootfs/etc/s6-overlay/s6-rc.d/openwakeword/run
-        ExecStart = concatStringsSep " " [
-          "${cfg.package}/bin/wyoming-openwakeword"
-          "--uri ${cfg.uri}"
-          (concatMapStringsSep " " (model: "--preload-model ${model}") cfg.preloadModels)
-          (concatMapStringsSep " " (dir: "--custom-model-dir ${toString dir}") cfg.customModelsDirectories)
-          "--threshold ${cfg.threshold}"
-          "--trigger-level ${cfg.triggerLevel}"
-          "${cfg.extraArgs}"
-        ];
+        ExecStart = escapeSystemdExecArgs (
+          [
+            (lib.getExe cfg.package)
+            "--uri"
+            cfg.uri
+            "--threshold"
+            cfg.threshold
+            "--trigger-level"
+            cfg.triggerLevel
+          ]
+          ++ concatMap (
+            model:
+            [
+              "--preload-model"
+              model
+            ]
+              cfg.preloadModels
+          )
+          ++ concatMap (
+            dir:
+            [
+              "--custom-model-dir"
+              (toString dir)
+            ]
+              cfg.customModelsDirectories
+          )
+          ++ cfg.extraArgs
+        );
         CapabilityBoundingSet = "";
         DeviceAllow = "";
         DevicePolicy = "closed";
