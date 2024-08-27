From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/56] nixos/services.cron: remove `with lib;`
Date: Tue, 27 Aug 2024 19:59:06 +0000
Message-ID: <337780.patch.4cff1f50438d@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/4cff1f50438d12985dae912151a419149c709ab7
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/scheduling/cron.nix | 31 ++++++++++------------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/scheduling/cron.nix b/nixos/modules/services/scheduling/cron.nix
index 447d07b4baf4..80ac0f175e5a 100644
--- a/nixos/modules/services/scheduling/cron.nix
+++ b/nixos/modules/services/scheduling/cron.nix
@@ -4,16 +4,13 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
 
   # Put all the system cronjobs together.
   systemCronJobsFile = pkgs.writeText "system-crontab" ''
     SHELL=${pkgs.bash}/bin/bash
     PATH=${config.system.path}/bin:${config.system.path}/sbin
-    ${optionalString (config.services.cron.mailto != null) ''
+    ${lib.optionalString (config.services.cron.mailto != null) ''
       MAILTO="${config.services.cron.mailto}"
     ''}
     NIX_CONF_DIR=/etc/nix
@@ -28,7 +25,7 @@ let
   };
 
   allFiles =
-    optional (config.services.cron.systemCronJobs != [ ]) systemCronJobsFile
+    lib.optional (config.services.cron.systemCronJobs != [ ]) systemCronJobsFile
     ++ config.services.cron.cronFiles;
 
 in
@@ -41,22 +38,22 @@ in
 
     services.cron = {
 
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = "Whether to enable the Vixie cron daemon.";
       };
 
-      mailto = mkOption {
-        type = types.nullOr types.str;
+      mailto = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         description = "Email address to which job output will be mailed.";
       };
 
-      systemCronJobs = mkOption {
-        type = types.listOf types.str;
+      systemCronJobs = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ ];
-        example = literalExpression ''
+        example = lib.literalExpression ''
           [ "* * * * *  test   ls -l / > /tmp/cronout 2>&1"
             "* * * * *  eelco  echo Hello World > /home/eelco/cronout"
           ]
@@ -77,8 +74,8 @@ in
         '';
       };
 
-      cronFiles = mkOption {
-        type = types.listOf types.path;
+      cronFiles = lib.mkOption {
+        type = lib.types.listOf lib.types.path;
         default = [ ];
         description = ''
           A list of extra crontab files that will be read and appended to the main
@@ -92,10 +89,10 @@ in
 
   ###### implementation
 
-  config = mkMerge [
+  config = lib.mkMerge [
 
-    { services.cron.enable = mkDefault (allFiles != [ ]); }
-    (mkIf (config.services.cron.enable) {
+    { services.cron.enable = lib.mkDefault (allFiles != [ ]); }
+    (lib.mkIf (config.services.cron.enable) {
       security.wrappers.crontab = {
         setuid = true;
         owner = "root";
