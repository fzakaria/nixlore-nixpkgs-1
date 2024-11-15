From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/auto-upgrade: Format
Date: Fri, 15 Nov 2024 07:36:41 +0000
Message-ID: <356091.patch.b9956ceb8743@nixpkgs.nixlore.dev>
In-Reply-To: <356091@nixpkgs.nixlore.dev>
References: <356091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356091/commits/b9956ceb874343097bfd25f3a441b332c15e8006
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/auto-upgrade.nix | 187 ++++++++++++++++-----------
 1 file changed, 109 insertions(+), 78 deletions(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index c995016d85c7..0d3756a772f4 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -1,7 +1,14 @@
-{ config, lib, pkgs, ... }:
-let cfg = config.system.autoUpgrade;
-
-in {
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.system.autoUpgrade;
+
+in
+{
 
   options = {
 
@@ -19,7 +26,10 @@ in {
       };
 
       operation = lib.mkOption {
-        type = lib.types.enum ["switch" "boot"];
+        type = lib.types.enum [
+          "switch"
+          "boot"
+        ];
         default = "switch";
         example = "boot";
         description = ''
@@ -125,22 +135,27 @@ in {
           The default value of `null` means that reboots are allowed at any time.
         '';
         default = null;
-        example = { lower = "01:00"; upper = "05:00"; };
-        type = with lib.types; nullOr (submodule {
-          options = {
-            lower = lib.mkOption {
-              description = "Lower limit of the reboot window";
-              type = lib.types.strMatching "[[:digit:]]{2}:[[:digit:]]{2}";
-              example = "01:00";
-            };
-
-            upper = lib.mkOption {
-              description = "Upper limit of the reboot window";
-              type = lib.types.strMatching "[[:digit:]]{2}:[[:digit:]]{2}";
-              example = "05:00";
+        example = {
+          lower = "01:00";
+          upper = "05:00";
+        };
+        type =
+          with lib.types;
+          nullOr (submodule {
+            options = {
+              lower = lib.mkOption {
+                description = "Lower limit of the reboot window";
+                type = lib.types.strMatching "[[:digit:]]{2}:[[:digit:]]{2}";
+                example = "01:00";
+              };
+
+              upper = lib.mkOption {
+                description = "Upper limit of the reboot window";
+                type = lib.types.strMatching "[[:digit:]]{2}:[[:digit:]]{2}";
+                example = "05:00";
+              };
             };
-          };
-        });
+          });
       };
 
       persistent = lib.mkOption {
@@ -165,20 +180,28 @@ in {
 
   config = lib.mkIf cfg.enable {
 
-    assertions = [{
-      assertion = !((cfg.channel != null) && (cfg.flake != null));
-      message = ''
-        The options 'system.autoUpgrade.channel' and 'system.autoUpgrade.flake' cannot both be set.
-      '';
-    }];
+    assertions = [
+      {
+        assertion = !((cfg.channel != null) && (cfg.flake != null));
+        message = ''
+          The options 'system.autoUpgrade.channel' and 'system.autoUpgrade.flake' cannot both be set.
+        '';
+      }
+    ];
 
-    system.autoUpgrade.flags = (if cfg.flake == null then
-        [ "--no-build-output" ] ++ lib.optionals (cfg.channel != null) [
+    system.autoUpgrade.flags = (
+      if cfg.flake == null then
+        [ "--no-build-output" ]
+        ++ lib.optionals (cfg.channel != null) [
           "-I"
           "nixpkgs=${cfg.channel}/nixexprs.tar.xz"
         ]
       else
-        [ "--refresh" "--flake ${cfg.flake}" ]);
+        [
+          "--refresh"
+          "--flake ${cfg.flake}"
+        ]
+    );
 
     systemd.services.nixos-upgrade = {
       description = "NixOS Upgrade";
@@ -188,10 +211,13 @@ in {
 
       serviceConfig.Type = "oneshot";
 
-      environment = config.nix.envVars // {
-        inherit (config.environment.sessionVariables) NIX_PATH;
-        HOME = "/root";
-      } // config.networking.proxy.envVars;
+      environment =
+        config.nix.envVars
+        // {
+          inherit (config.environment.sessionVariables) NIX_PATH;
+          HOME = "/root";
+        }
+        // config.networking.proxy.envVars;
 
       path = with pkgs; [
         coreutils
@@ -203,54 +229,59 @@ in {
         config.programs.ssh.package
       ];
 
-      script = let
-        nixos-rebuild = "${config.system.build.nixos-rebuild}/bin/nixos-rebuild";
-        date     = "${pkgs.coreutils}/bin/date";
-        readlink = "${pkgs.coreutils}/bin/readlink";
-        shutdown = "${config.systemd.package}/bin/shutdown";
-        upgradeFlag = lib.optional (cfg.channel == null) "--upgrade";
-      in if cfg.allowReboot then ''
-        ${nixos-rebuild} boot ${toString (cfg.flags ++ upgradeFlag)}
-        booted="$(${readlink} /run/booted-system/{initrd,kernel,kernel-modules})"
-        built="$(${readlink} /nix/var/nix/profiles/system/{initrd,kernel,kernel-modules})"
-
-        ${lib.optionalString (cfg.rebootWindow != null) ''
-          current_time="$(${date} +%H:%M)"
-
-          lower="${cfg.rebootWindow.lower}"
-          upper="${cfg.rebootWindow.upper}"
-
-          if [[ "''${lower}" < "''${upper}" ]]; then
-            if [[ "''${current_time}" > "''${lower}" ]] && \
-               [[ "''${current_time}" < "''${upper}" ]]; then
-              do_reboot="true"
-            else
-              do_reboot="false"
-            fi
-          else
-            # lower > upper, so we are crossing midnight (e.g. lower=23h, upper=6h)
-            # we want to reboot if cur > 23h or cur < 6h
-            if [[ "''${current_time}" < "''${upper}" ]] || \
-               [[ "''${current_time}" > "''${lower}" ]]; then
-              do_reboot="true"
+      script =
+        let
+          nixos-rebuild = "${config.system.build.nixos-rebuild}/bin/nixos-rebuild";
+          date = "${pkgs.coreutils}/bin/date";
+          readlink = "${pkgs.coreutils}/bin/readlink";
+          shutdown = "${config.systemd.package}/bin/shutdown";
+          upgradeFlag = lib.optional (cfg.channel == null) "--upgrade";
+        in
+        if cfg.allowReboot then
+          ''
+            ${nixos-rebuild} boot ${toString (cfg.flags ++ upgradeFlag)}
+            booted="$(${readlink} /run/booted-system/{initrd,kernel,kernel-modules})"
+            built="$(${readlink} /nix/var/nix/profiles/system/{initrd,kernel,kernel-modules})"
+
+            ${lib.optionalString (cfg.rebootWindow != null) ''
+              current_time="$(${date} +%H:%M)"
+
+              lower="${cfg.rebootWindow.lower}"
+              upper="${cfg.rebootWindow.upper}"
+
+              if [[ "''${lower}" < "''${upper}" ]]; then
+                if [[ "''${current_time}" > "''${lower}" ]] && \
+                   [[ "''${current_time}" < "''${upper}" ]]; then
+                  do_reboot="true"
+                else
+                  do_reboot="false"
+                fi
+              else
+                # lower > upper, so we are crossing midnight (e.g. lower=23h, upper=6h)
+                # we want to reboot if cur > 23h or cur < 6h
+                if [[ "''${current_time}" < "''${upper}" ]] || \
+                   [[ "''${current_time}" > "''${lower}" ]]; then
+                  do_reboot="true"
+                else
+                  do_reboot="false"
+                fi
+              fi
+            ''}
+
+            if [ "''${booted}" = "''${built}" ]; then
+              ${nixos-rebuild} ${cfg.operation} ${toString cfg.flags}
+            ${lib.optionalString (cfg.rebootWindow != null) ''
+              elif [ "''${do_reboot}" != true ]; then
+                echo "Outside of configured reboot window, skipping."
+            ''}
             else
-              do_reboot="false"
+              ${shutdown} -r +1
             fi
-          fi
-        ''}
-
-        if [ "''${booted}" = "''${built}" ]; then
-          ${nixos-rebuild} ${cfg.operation} ${toString cfg.flags}
-        ${lib.optionalString (cfg.rebootWindow != null) ''
-          elif [ "''${do_reboot}" != true ]; then
-            echo "Outside of configured reboot window, skipping."
-        ''}
+          ''
         else
-          ${shutdown} -r +1
-        fi
-      '' else ''
-        ${nixos-rebuild} ${cfg.operation} ${toString (cfg.flags ++ upgradeFlag)}
-      '';
+          ''
+            ${nixos-rebuild} ${cfg.operation} ${toString (cfg.flags ++ upgradeFlag)}
+          '';
 
       startAt = cfg.dates;
 
