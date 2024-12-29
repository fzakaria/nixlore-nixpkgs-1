From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/47] nixos/services.cage: remove `with lib;`
Date: Sun, 29 Dec 2024 20:55:18 +0000
Message-ID: <369234.patch.8d3f01e8f765@nixpkgs.nixlore.dev>
In-Reply-To: <369234@nixpkgs.nixlore.dev>
References: <369234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369234/commits/8d3f01e8f765c721d335c5b6286a81f2f9a361cd
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/wayland/cage.nix | 33 +++++++++++--------------
 1 file changed, 15 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/wayland/cage.nix b/nixos/modules/services/wayland/cage.nix
index 954cfd8faaa8..438f706e0717 100644
--- a/nixos/modules/services/wayland/cage.nix
+++ b/nixos/modules/services/wayland/cage.nix
@@ -4,33 +4,30 @@
   lib,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.cage;
 in
 {
-  options.services.cage.enable = mkEnableOption "cage kiosk service";
+  options.services.cage.enable = lib.mkEnableOption "cage kiosk service";
 
-  options.services.cage.user = mkOption {
-    type = types.str;
+  options.services.cage.user = lib.mkOption {
+    type = lib.types.str;
     default = "demo";
     description = ''
       User to log-in as.
     '';
   };
 
-  options.services.cage.extraArguments = mkOption {
-    type = types.listOf types.str;
+  options.services.cage.extraArguments = lib.mkOption {
+    type = lib.types.listOf lib.types.str;
     default = [ ];
-    defaultText = literalExpression "[]";
+    defaultText = lib.literalExpression "[]";
     description = "Additional command line arguments to pass to Cage.";
     example = [ "-d" ];
   };
 
-  options.services.cage.environment = mkOption {
-    type = types.attrsOf types.str;
+  options.services.cage.environment = lib.mkOption {
+    type = lib.types.attrsOf lib.types.str;
     default = { };
     example = {
       WLR_LIBINPUT_NO_DEVICES = "1";
@@ -38,18 +35,18 @@ in
     description = "Additional environment variables to pass to Cage.";
   };
 
-  options.services.cage.program = mkOption {
-    type = types.path;
+  options.services.cage.program = lib.mkOption {
+    type = lib.types.path;
     default = "${pkgs.xterm}/bin/xterm";
-    defaultText = literalExpression ''"''${pkgs.xterm}/bin/xterm"'';
+    defaultText = lib.literalExpression ''"''${pkgs.xterm}/bin/xterm"'';
     description = ''
       Program to run in cage.
     '';
   };
 
-  options.services.cage.package = mkPackageOption pkgs "cage" { };
+  options.services.cage.package = lib.mkPackageOption pkgs "cage" { };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     # The service is partially based off of the one provided in the
     # cage wiki at
@@ -77,7 +74,7 @@ in
       serviceConfig = {
         ExecStart = ''
           ${cfg.package}/bin/cage \
-            ${escapeShellArgs cfg.extraArguments} \
+            ${lib.escapeShellArgs cfg.extraArguments} \
             -- ${cfg.program}
         '';
         User = cfg.user;
@@ -113,7 +110,7 @@ in
       session required ${config.systemd.package}/lib/security/pam_systemd.so
     '';
 
-    hardware.graphics.enable = mkDefault true;
+    hardware.graphics.enable = lib.mkDefault true;
 
     systemd.targets.graphical.wants = [ "cage-tty1.service" ];
 
