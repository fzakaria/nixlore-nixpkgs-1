From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/47] nixos/services.getty: remove `with lib;`
Date: Sun, 29 Dec 2024 20:55:15 +0000
Message-ID: <369234.patch.a8aea58bbcd9@nixpkgs.nixlore.dev>
In-Reply-To: <369234@nixpkgs.nixlore.dev>
References: <369234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369234/commits/a8aea58bbcd9b409e39e0d8748720eceee60cf58
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/ttys/getty.nix | 53 +++++++++++++--------------
 1 file changed, 25 insertions(+), 28 deletions(-)

diff --git a/nixos/modules/services/ttys/getty.nix b/nixos/modules/services/ttys/getty.nix
index fd9bd7aca019..41b70a1f428f 100644
--- a/nixos/modules/services/ttys/getty.nix
+++ b/nixos/modules/services/ttys/getty.nix
@@ -1,20 +1,17 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.getty;
 
   baseArgs = [
     "--login-program" "${cfg.loginProgram}"
-  ] ++ optionals (cfg.autologinUser != null && !cfg.autologinOnce) [
+  ] ++ lib.optionals (cfg.autologinUser != null && !cfg.autologinOnce) [
     "--autologin" cfg.autologinUser
-  ] ++ optionals (cfg.loginOptions != null) [
+  ] ++ lib.optionals (cfg.loginOptions != null) [
     "--login-options" cfg.loginOptions
   ] ++ cfg.extraArgs;
 
   gettyCmd = args:
-    "${lib.getExe' pkgs.util-linux "agetty"} ${escapeShellArgs baseArgs} ${args}";
+    "${lib.getExe' pkgs.util-linux "agetty"} ${lib.escapeShellArgs baseArgs} ${args}";
 
   autologinScript = ''
     otherArgs="--noclear --keep-baud $TTY 115200,38400,9600 $TERM";
@@ -35,16 +32,16 @@ in
   ###### interface
 
   imports = [
-    (mkRenamedOptionModule [ "services" "mingetty" ] [ "services" "getty" ])
-    (mkRemovedOptionModule [ "services" "getty" "serialSpeed" ] ''set non-standard baudrates with `boot.kernelParams` i.e. boot.kernelParams = ["console=ttyS2,1500000"];'')
+    (lib.mkRenamedOptionModule [ "services" "mingetty" ] [ "services" "getty" ])
+    (lib.mkRemovedOptionModule [ "services" "getty" "serialSpeed" ] ''set non-standard baudrates with `boot.kernelParams` i.e. boot.kernelParams = ["console=ttyS2,1500000"];'')
   ];
 
   options = {
 
     services.getty = {
 
-      autologinUser = mkOption {
-        type = types.nullOr types.str;
+      autologinUser = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         description = ''
           Username of the account that will be automatically logged in at the console.
@@ -52,8 +49,8 @@ in
         '';
       };
 
-      autologinOnce = mkOption {
-        type = types.bool;
+      autologinOnce = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           If enabled the automatic login will only happen in the first tty
@@ -62,17 +59,17 @@ in
         '';
       };
 
-      loginProgram = mkOption {
-        type = types.path;
+      loginProgram = lib.mkOption {
+        type = lib.types.path;
         default = "${pkgs.shadow}/bin/login";
-        defaultText = literalExpression ''"''${pkgs.shadow}/bin/login"'';
+        defaultText = lib.literalExpression ''"''${pkgs.shadow}/bin/login"'';
         description = ''
           Path to the login binary executed by agetty.
         '';
       };
 
-      loginOptions = mkOption {
-        type = types.nullOr types.str;
+      loginOptions = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         description = ''
           Template for arguments to be passed to
@@ -86,8 +83,8 @@ in
         example = "-h darkstar -- \\u";
       };
 
-      extraArgs = mkOption {
-        type = types.listOf types.str;
+      extraArgs = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         description = ''
           Additional arguments passed to agetty.
@@ -95,16 +92,16 @@ in
         example = [ "--nohostname" ];
       };
 
-      greetingLine = mkOption {
-        type = types.str;
+      greetingLine = lib.mkOption {
+        type = lib.types.str;
         description = ''
           Welcome line printed by agetty.
           The default shows current NixOS version label, machine type and tty.
         '';
       };
 
-      helpLine = mkOption {
-        type = types.lines;
+      helpLine = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         description = ''
           Help line printed by agetty below the welcome line.
@@ -123,8 +120,8 @@ in
   config = {
     # Note: this is set here rather than up there so that changing
     # nixos.label would not rebuild manual pages
-    services.getty.greetingLine = mkDefault ''<<< Welcome to ${config.system.nixos.distroName} ${config.system.nixos.label} (\m) - \l >>>'';
-    services.getty.helpLine = mkIf (config.documentation.nixos.enable && config.documentation.doc.enable) "\nRun 'nixos-help' for the NixOS manual.";
+    services.getty.greetingLine = lib.mkDefault ''<<< Welcome to ${config.system.nixos.distroName} ${config.system.nixos.label} (\m) - \l >>>'';
+    services.getty.helpLine = lib.mkIf (config.documentation.nixos.enable && config.documentation.doc.enable) "\nRun 'nixos-help' for the NixOS manual.";
 
     systemd.services."getty@" =
       { serviceConfig.ExecStart = [
@@ -167,10 +164,10 @@ in
         ];
         serviceConfig.Restart = "always";
         restartIfChanged = false;
-        enable = mkDefault config.boot.isContainer;
+        enable = lib.mkDefault config.boot.isContainer;
       };
 
-    environment.etc.issue = mkDefault
+    environment.etc.issue = lib.mkDefault
       { # Friendly greeting on the virtual consoles.
         source = pkgs.writeText "issue" ''
 
@@ -182,5 +179,5 @@ in
 
   };
 
-  meta.maintainers = with maintainers; [ RossComputerGuy ];
+  meta.maintainers = with lib.maintainers; [ RossComputerGuy ];
 }
