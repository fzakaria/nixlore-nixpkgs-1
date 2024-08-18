From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/44] nixos/services.buildbot-worker: remove `with lib;`
Date: Sun, 18 Aug 2024 17:18:14 +0000
Message-ID: <335647.patch.5ee4c4b0a127@nixpkgs.nixlore.dev>
In-Reply-To: <335647@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647/commits/5ee4c4b0a127c297a08d41ef409d93784fbd4709
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../buildbot/worker.nix                       | 78 +++++++++----------
 1 file changed, 37 insertions(+), 41 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/buildbot/worker.nix b/nixos/modules/services/continuous-integration/buildbot/worker.nix
index 1534ca6f5785..62b38d2829aa 100644
--- a/nixos/modules/services/continuous-integration/buildbot/worker.nix
+++ b/nixos/modules/services/continuous-integration/buildbot/worker.nix
@@ -1,9 +1,5 @@
 # NixOS module for Buildbot Worker.
-
 { config, lib, options, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.buildbot-worker;
   opt = options.services.buildbot-worker;
@@ -47,106 +43,106 @@ in {
   options = {
     services.buildbot-worker = {
 
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = "Whether to enable the Buildbot Worker.";
       };
 
-      user = mkOption {
+      user = lib.mkOption {
         default = "bbworker";
-        type = types.str;
+        type = lib.types.str;
         description = "User the buildbot Worker should execute under.";
       };
 
-      group = mkOption {
+      group = lib.mkOption {
         default = "bbworker";
-        type = types.str;
+        type = lib.types.str;
         description = "Primary group of buildbot Worker user.";
       };
 
-      extraGroups = mkOption {
-        type = types.listOf types.str;
+      extraGroups = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [];
         description = "List of extra groups that the Buildbot Worker user should be a part of.";
       };
 
-      home = mkOption {
+      home = lib.mkOption {
         default = "/home/bbworker";
-        type = types.path;
+        type = lib.types.path;
         description = "Buildbot home directory.";
       };
 
-      buildbotDir = mkOption {
+      buildbotDir = lib.mkOption {
         default = "${cfg.home}/worker";
-        defaultText = literalExpression ''"''${config.${opt.home}}/worker"'';
-        type = types.path;
+        defaultText = lib.literalExpression ''"''${config.${opt.home}}/worker"'';
+        type = lib.types.path;
         description = "Specifies the Buildbot directory.";
       };
 
-      workerUser = mkOption {
+      workerUser = lib.mkOption {
         default = "example-worker";
-        type = types.str;
+        type = lib.types.str;
         description = "Specifies the Buildbot Worker user.";
       };
 
-      workerPass = mkOption {
+      workerPass = lib.mkOption {
         default = "pass";
-        type = types.str;
+        type = lib.types.str;
         description = "Specifies the Buildbot Worker password.";
       };
 
-      workerPassFile = mkOption {
-        type = types.path;
+      workerPassFile = lib.mkOption {
+        type = lib.types.path;
         description = "File used to store the Buildbot Worker password";
       };
 
-      hostMessage = mkOption {
+      hostMessage = lib.mkOption {
         default = null;
-        type = types.nullOr types.str;
+        type = lib.types.nullOr lib.types.str;
         description = "Description of this worker";
       };
 
-      adminMessage = mkOption {
+      adminMessage = lib.mkOption {
         default = null;
-        type = types.nullOr types.str;
+        type = lib.types.nullOr lib.types.str;
         description = "Name of the administrator of this worker";
       };
 
-      masterUrl = mkOption {
+      masterUrl = lib.mkOption {
         default = "localhost:9989";
-        type = types.str;
+        type = lib.types.str;
         description = "Specifies the Buildbot Worker connection string.";
       };
 
-      keepalive = mkOption {
+      keepalive = lib.mkOption {
         default = 600;
-        type = types.int;
+        type = lib.types.int;
         description = ''
           This is a number that indicates how frequently keepalive messages should be sent
           from the worker to the buildmaster, expressed in seconds.
         '';
       };
 
-      package = mkPackageOption pkgs "buildbot-worker" { };
+      package = lib.mkPackageOption pkgs "buildbot-worker" { };
 
-      packages = mkOption {
+      packages = lib.mkOption {
         default = with pkgs; [ git ];
-        defaultText = literalExpression "[ pkgs.git ]";
-        type = types.listOf types.package;
+        defaultText = lib.literalExpression "[ pkgs.git ]";
+        type = lib.types.listOf lib.types.package;
         description = "Packages to add to PATH for the buildbot process.";
       };
     };
   };
 
-  config = mkIf cfg.enable {
-    services.buildbot-worker.workerPassFile = mkDefault (pkgs.writeText "buildbot-worker-password" cfg.workerPass);
+  config = lib.mkIf cfg.enable {
+    services.buildbot-worker.workerPassFile = lib.mkDefault (pkgs.writeText "buildbot-worker-password" cfg.workerPass);
 
-    users.groups = optionalAttrs (cfg.group == "bbworker") {
+    users.groups = lib.optionalAttrs (cfg.group == "bbworker") {
       bbworker = { };
     };
 
-    users.users = optionalAttrs (cfg.user == "bbworker") {
+    users.users = lib.optionalAttrs (cfg.user == "bbworker") {
       bbworker = {
         description = "Buildbot Worker User.";
         isNormalUser = true;
@@ -167,10 +163,10 @@ in {
 
       preStart = ''
         mkdir -vp "${cfg.buildbotDir}/info"
-        ${optionalString (cfg.hostMessage != null) ''
+        ${lib.optionalString (cfg.hostMessage != null) ''
           ln -sf "${pkgs.writeText "buildbot-worker-host" cfg.hostMessage}" "${cfg.buildbotDir}/info/host"
         ''}
-        ${optionalString (cfg.adminMessage != null) ''
+        ${lib.optionalString (cfg.adminMessage != null) ''
           ln -sf "${pkgs.writeText "buildbot-worker-admin" cfg.adminMessage}" "${cfg.buildbotDir}/info/admin"
         ''}
       '';
