From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/49] nixos/powerManagement: remove `with lib;`
Date: Mon, 30 Dec 2024 15:16:30 +0000
Message-ID: <369420.patch.02b85944b4f8@nixpkgs.nixlore.dev>
In-Reply-To: <369420@nixpkgs.nixlore.dev>
References: <369420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369420/commits/02b85944b4f813777883fb0d27611b3e2561d14d
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/cpu-freq.nix | 25 +++++++++++--------------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/tasks/cpu-freq.nix b/nixos/modules/tasks/cpu-freq.nix
index 34be5c3fc615..8cf8ae73fe0a 100644
--- a/nixos/modules/tasks/cpu-freq.nix
+++ b/nixos/modules/tasks/cpu-freq.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cpupower = config.boot.kernelPackages.cpupower;
   cfg = config.powerManagement;
@@ -19,8 +16,8 @@ in
 
     # TODO: This should be aliased to powerManagement.cpufreq.governor.
     # https://github.com/NixOS/nixpkgs/pull/53041#commitcomment-31825338
-    cpuFreqGovernor = mkOption {
-      type = types.nullOr types.str;
+    cpuFreqGovernor = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
       default = null;
       example = "ondemand";
       description = ''
@@ -35,8 +32,8 @@ in
 
     cpufreq = {
 
-      max = mkOption {
-        type = types.nullOr types.ints.unsigned;
+      max = lib.mkOption {
+        type = lib.types.nullOr lib.types.ints.unsigned;
         default = null;
         example = 2200000;
         description = ''
@@ -44,8 +41,8 @@ in
         '';
       };
 
-      min = mkOption {
-        type = types.nullOr types.ints.unsigned;
+      min = lib.mkOption {
+        type = lib.types.nullOr lib.types.ints.unsigned;
         default = null;
         example = 800000;
         description = ''
@@ -65,9 +62,9 @@ in
       minEnable = cfg.cpufreq.min != null;
       enable = !config.boot.isContainer && (governorEnable || maxEnable || minEnable);
     in
-    mkIf enable {
+    lib.mkIf enable {
 
-      boot.kernelModules = optional governorEnable "cpufreq_${cfg.cpuFreqGovernor}";
+      boot.kernelModules = lib.optional governorEnable "cpufreq_${cfg.cpuFreqGovernor}";
 
       environment.systemPackages = [ cpupower ];
 
@@ -85,9 +82,9 @@ in
           RemainAfterExit = "yes";
           ExecStart =
             "${cpupower}/bin/cpupower frequency-set "
-            + optionalString governorEnable "--governor ${cfg.cpuFreqGovernor} "
-            + optionalString maxEnable "--max ${toString cfg.cpufreq.max} "
-            + optionalString minEnable "--min ${toString cfg.cpufreq.min} ";
+            + lib.optionalString governorEnable "--governor ${cfg.cpuFreqGovernor} "
+            + lib.optionalString maxEnable "--max ${toString cfg.cpufreq.max} "
+            + lib.optionalString minEnable "--min ${toString cfg.cpufreq.min} ";
           SuccessExitStatus = "0 237";
         };
       };
