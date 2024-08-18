From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/44] nixos/security.sudo: remove `with lib;`
Date: Sun, 18 Aug 2024 17:18:03 +0000
Message-ID: <335647.patch.5c7e172a284b@nixpkgs.nixlore.dev>
In-Reply-To: <335647@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647/commits/5c7e172a284b50c5aa513c5bc5c40810813c2742
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/sudo.nix | 81 ++++++++++++++++-----------------
 1 file changed, 39 insertions(+), 42 deletions(-)

diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
index 2959efd05091..57d1e42ca80c 100644
--- a/nixos/modules/security/sudo.nix
+++ b/nixos/modules/security/sudo.nix
@@ -1,21 +1,18 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
 
   cfg = config.security.sudo;
 
-  toUserString = user: if (isInt user) then "#${toString user}" else "${user}";
-  toGroupString = group: if (isInt group) then "%#${toString group}" else "%${group}";
+  toUserString = user: if (lib.isInt user) then "#${toString user}" else "${user}";
+  toGroupString = group: if (lib.isInt group) then "%#${toString group}" else "%${group}";
 
   toCommandOptionsString = options:
-    "${concatStringsSep ":" options}${optionalString (length options != 0) ":"} ";
+    "${lib.concatStringsSep ":" options}${lib.optionalString (lib.length options != 0) ":"} ";
 
   toCommandsString = commands:
-    concatStringsSep ", " (
+    lib.concatStringsSep ", " (
       map (command:
-        if (isString command) then
+        if (lib.isString command) then
           command
         else
           "${toCommandOptionsString command.options}${command.command}"
@@ -30,8 +27,8 @@ in
 
   options.security.sudo = {
 
-    defaultOptions = mkOption {
-      type = with types; listOf str;
+    defaultOptions = lib.mkOption {
+      type = with lib.types; listOf str;
       default = [ "SETENV" ];
       description = ''
         Options used for the default rules, granting `root` and the
@@ -39,8 +36,8 @@ in
       '';
     };
 
-    enable = mkOption {
-      type = types.bool;
+    enable = lib.mkOption {
+      type = lib.types.bool;
       default = true;
       description = ''
           Whether to enable the {command}`sudo` command, which
@@ -48,10 +45,10 @@ in
         '';
     };
 
-    package = mkPackageOption pkgs "sudo" { };
+    package = lib.mkPackageOption pkgs "sudo" { };
 
-    wheelNeedsPassword = mkOption {
-      type = types.bool;
+    wheelNeedsPassword = lib.mkOption {
+      type = lib.types.bool;
       default = true;
       description = ''
         Whether users of the `wheel` group must
@@ -59,8 +56,8 @@ in
       '';
       };
 
-    execWheelOnly = mkOption {
-      type = types.bool;
+    execWheelOnly = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Only allow members of the `wheel` group to execute sudo by
@@ -70,8 +67,8 @@ in
       '';
     };
 
-    configFile = mkOption {
-      type = types.lines;
+    configFile = lib.mkOption {
+      type = lib.types.lines;
       # Note: if syntax errors are detected in this file, the NixOS
       # configuration will fail to build.
       description = ''
@@ -80,7 +77,7 @@ in
       '';
     };
 
-    extraRules = mkOption {
+    extraRules = lib.mkOption {
       description = ''
         Define specific rules to be in the {file}`sudoers` file.
         More specific rules should come after more general ones in order to
@@ -88,7 +85,7 @@ in
         this is the case when configuration options are merged.
       '';
       default = [];
-      example = literalExpression ''
+      example = lib.literalExpression ''
         [
           # Allow execution of any command by all users in group sudo,
           # requiring a password.
@@ -107,9 +104,9 @@ in
                   { command = '''/home/baz/cmd2.sh ""'''; options = [ "SETENV" ]; } ]; }
         ]
       '';
-      type = with types; listOf (submodule {
+      type = with lib.types; listOf (submodule {
         options = {
-          users = mkOption {
+          users = lib.mkOption {
             type = with types; listOf (either str int);
             description = ''
               The usernames / UIDs this rule should apply for.
@@ -117,7 +114,7 @@ in
             default = [];
           };
 
-          groups = mkOption {
+          groups = lib.mkOption {
             type = with types; listOf (either str int);
             description = ''
               The groups / GIDs this rule should apply for.
@@ -125,7 +122,7 @@ in
             default = [];
           };
 
-          host = mkOption {
+          host = lib.mkOption {
             type = types.str;
             default = "ALL";
             description = ''
@@ -133,7 +130,7 @@ in
             '';
           };
 
-          runAs = mkOption {
+          runAs = lib.mkOption {
             type = with types; str;
             default = "ALL:ALL";
             description = ''
@@ -145,14 +142,14 @@ in
             '';
           };
 
-          commands = mkOption {
+          commands = lib.mkOption {
             description = ''
               The commands for which the rule should apply.
             '';
             type = with types; listOf (either str (submodule {
 
               options = {
-                command = mkOption {
+                command = lib.mkOption {
                   type = with types; str;
                   description = ''
                     A command being either just a path to a binary to allow any arguments,
@@ -161,7 +158,7 @@ in
                   '';
                 };
 
-                options = mkOption {
+                options = lib.mkOption {
                   type = with types; listOf (enum [ "NOPASSWD" "PASSWD" "NOEXEC" "EXEC" "SETENV" "NOSETENV" "LOG_INPUT" "NOLOG_INPUT" "LOG_OUTPUT" "NOLOG_OUTPUT" "MAIL" "NOMAIL" "FOLLOW" "NOFLLOW" "INTERCEPT" "NOINTERCEPT"]);
                   description = ''
                     Options for running the command. Refer to the [sudo manual](https://www.sudo.ws/docs/man/1.9.15/sudoers.man/#Tag_Spec).
@@ -176,8 +173,8 @@ in
       });
     };
 
-    extraConfig = mkOption {
-      type = types.lines;
+    extraConfig = lib.mkOption {
+      type = lib.types.lines;
       default = "";
       description = ''
         Extra configuration text appended to {file}`sudoers`.
@@ -188,7 +185,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     assertions = [ {
       assertion = cfg.package.pname != "sudo-rs";
       message = ''
@@ -205,35 +202,35 @@ in
             options = opts ++ cfg.defaultOptions;
           } ];
         } ];
-      in mkMerge [
+      in lib.mkMerge [
         # This is ordered before users' `mkBefore` rules,
         # so as not to introduce unexpected changes.
-        (mkOrder 400 (defaultRule { users = [ "root" ]; }))
+        (lib.mkOrder 400 (defaultRule { users = [ "root" ]; }))
 
         # This is ordered to show before (most) other rules, but
         # late-enough for a user to `mkBefore` it.
-        (mkOrder 600 (defaultRule {
+        (lib.mkOrder 600 (defaultRule {
           groups = [ "wheel" ];
-          opts = (optional (!cfg.wheelNeedsPassword) "NOPASSWD");
+          opts = (lib.optional (!cfg.wheelNeedsPassword) "NOPASSWD");
         }))
       ];
 
-    security.sudo.configFile = concatStringsSep "\n" (filter (s: s != "") [
+    security.sudo.configFile = lib.concatStringsSep "\n" (lib.filter (s: s != "") [
       ''
         # Don't edit this file. Set the NixOS options ‘security.sudo.configFile’
         # or ‘security.sudo.extraRules’ instead.
       ''
-      (pipe cfg.extraRules [
-        (filter (rule: length rule.commands != 0))
+      (lib.pipe cfg.extraRules [
+        (lib.filter (rule: lib.length rule.commands != 0))
         (map (rule: [
           (map (user: "${toUserString user}     ${rule.host}=(${rule.runAs})    ${toCommandsString rule.commands}") rule.users)
           (map (group: "${toGroupString group}  ${rule.host}=(${rule.runAs})    ${toCommandsString rule.commands}") rule.groups)
         ]))
-        flatten
-        (concatStringsSep "\n")
+        lib.flatten
+        (lib.concatStringsSep "\n")
       ])
       "\n"
-      (optionalString (cfg.extraConfig != "") ''
+      (lib.optionalString (cfg.extraConfig != "") ''
         # extraConfig
         ${cfg.extraConfig}
       '')
