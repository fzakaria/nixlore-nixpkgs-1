From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/corectrl: nixfmt and refactor
Date: Tue, 29 Oct 2024 17:46:39 +0000
Message-ID: <352151.patch.4c7ab52fcbb3@nixpkgs.nixlore.dev>
In-Reply-To: <352151@nixpkgs.nixlore.dev>
References: <352151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352151/commits/4c7ab52fcbb303145211e86697a459c44a3e3f0a
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/modules/hardware/corectrl.nix | 71 +++++++++++++++++------------
 1 file changed, 42 insertions(+), 29 deletions(-)

diff --git a/nixos/modules/hardware/corectrl.nix b/nixos/modules/hardware/corectrl.nix
index 821c3729243b..6e680ddc846e 100644
--- a/nixos/modules/hardware/corectrl.nix
+++ b/nixos/modules/hardware/corectrl.nix
@@ -1,23 +1,35 @@
-{ config, pkgs, lib, ... }:
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
 let
+  inherit (lib)
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    ;
+
   cfg = config.programs.corectrl;
 in
 {
   options.programs.corectrl = {
-    enable = lib.mkEnableOption ''
+    enable = mkEnableOption ''
       CoreCtrl, a tool to overclock amd graphics cards and processors.
       Add your user to the corectrl group to run corectrl without needing to enter your password
     '';
 
-    package = lib.mkPackageOption pkgs "corectrl" {
+    package = mkPackageOption pkgs "corectrl" {
       extraDescription = "Useful for overriding the configuration options used for the package.";
     };
 
     gpuOverclock = {
-      enable = lib.mkEnableOption ''
+      enable = mkEnableOption ''
         GPU overclocking
       '';
-      ppfeaturemask = lib.mkOption {
+      ppfeaturemask = mkOption {
         type = lib.types.str;
         default = "0xfffd7fff";
         example = "0xffffffff";
@@ -31,33 +43,34 @@ in
     };
   };
 
-  config = lib.mkIf cfg.enable (lib.mkMerge [
-    {
-      environment.systemPackages = [ cfg.package ];
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
 
-      services.dbus.packages = [ cfg.package ];
+    services.dbus.packages = [ cfg.package ];
 
-      users.groups.corectrl = { };
+    users.groups.corectrl = { };
 
-      security.polkit.extraConfig = ''
-        polkit.addRule(function(action, subject) {
-            if ((action.id == "org.corectrl.helper.init" ||
-                 action.id == "org.corectrl.helperkiller.init") &&
-                subject.local == true &&
-                subject.active == true &&
-                subject.isInGroup("corectrl")) {
-                    return polkit.Result.YES;
-            }
-        });
-      '';
-    }
+    security.polkit.extraConfig = ''
+      polkit.addRule(function(action, subject) {
+          if ((action.id == "org.corectrl.helper.init" ||
+               action.id == "org.corectrl.helperkiller.init") &&
+              subject.local == true &&
+              subject.active == true &&
+              subject.isInGroup("corectrl")) {
+                  return polkit.Result.YES;
+          }
+      });
+    '';
 
-    (lib.mkIf cfg.gpuOverclock.enable {
-      # https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/drivers/gpu/drm/amd/include/amd_shared.h#n169
-      # The overdrive bit
-      boot.kernelParams = [ "amdgpu.ppfeaturemask=${cfg.gpuOverclock.ppfeaturemask}" ];
-    })
-  ]);
+    # https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/drivers/gpu/drm/amd/include/amd_shared.h#n169
+    # The overdrive bit
+    boot.kernelParams = mkIf cfg.gpuOverclock.enable [
+      "amdgpu.ppfeaturemask=${cfg.gpuOverclock.ppfeaturemask}"
+    ];
+  };
 
-  meta.maintainers = with lib.maintainers; [ artturin Scrumplex ];
+  meta.maintainers = with lib.maintainers; [
+    artturin
+    Scrumplex
+  ];
 }
