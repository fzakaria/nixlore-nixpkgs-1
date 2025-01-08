From: "Andreas Fuchs" <asf@boinkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Default systemd units' stopIfChanged to a smarter value
Date: Wed, 08 Jan 2025 17:49:19 +0000
Message-ID: <372191.patch.129e50f2c361@nixpkgs.nixlore.dev>
In-Reply-To: <372191@nixpkgs.nixlore.dev>
References: <372191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372191/commits/129e50f2c36141fbf24dbeaba89ff9cc1449ae70
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless the unit has an ExecStop or ExecStopPost command defined,
it could very easily "just" be restarted by systemd when switching
configurations.

Thus, default stopIfChanged to false if the unit doesn't define either
of these commands.
---
 nixos/lib/systemd-unit-options.nix | 27 +++++++++++++++++----------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
index b158ab7fca96..2b37a27dd125 100644
--- a/nixos/lib/systemd-unit-options.nix
+++ b/nixos/lib/systemd-unit-options.nix
@@ -488,12 +488,7 @@ in rec {
 
   };
 
-  stage2ServiceOptions = {
-    imports = [
-      stage2CommonUnitOptions
-      serviceOptions
-    ];
-
+  stage2ServiceRestartOptions = {config, ...}: {
     options = {
       restartIfChanged = mkOption {
         type = types.bool;
@@ -522,19 +517,31 @@ in rec {
 
       stopIfChanged = mkOption {
         type = types.bool;
-        default = true;
+        default = (builtins.hasAttr "ExecStop" config.serviceConfig)
+                  || (builtins.hasAttr "ExecStopPost" config.serviceConfig);
         description = ''
           If set, a changed unit is restarted by calling
           {command}`systemctl stop` in the old configuration,
           then {command}`systemctl start` in the new one.
           Otherwise, it is restarted in a single step using
           {command}`systemctl restart` in the new configuration.
-          The latter is less correct because it runs the
-          `ExecStop` commands from the new
-          configuration.
+
+          Merely restarting the unit is less correct if an
+          `ExecStop` or `ExecStopPost` is defined for the unit
+          because it runs these commands from the new configuration.
         '';
       };
+    };
+  };
+
+  stage2ServiceOptions = {
+    imports = [
+      stage2ServiceRestartOptions
+      stage2CommonUnitOptions
+      serviceOptions
+    ];
 
+    options = {
       notSocketActivated = mkOption {
         type = types.bool;
         default = false;
