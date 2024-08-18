From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] nixos/services.acpid: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:43 +0000
Message-ID: <335603.patch.f8305b629b8a@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/f8305b629b8a9e602dd7a63a31d669a8f47a6ec0
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/acpid.nix | 43 +++++++++++------------
 1 file changed, 20 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/services/hardware/acpid.nix b/nixos/modules/services/hardware/acpid.nix
index 581b6cb40136..357f692801b4 100644
--- a/nixos/modules/services/hardware/acpid.nix
+++ b/nixos/modules/services/hardware/acpid.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.acpid;
 
@@ -34,7 +31,7 @@ let
             echo "event=${handler.event}" > $fn
             echo "action=${pkgs.writeShellScriptBin "${name}.sh" handler.action }/bin/${name}.sh '%e'" >> $fn
           '';
-        in concatStringsSep "\n" (mapAttrsToList f (canonicalHandlers // cfg.handlers))
+        in lib.concatStringsSep "\n" (lib.mapAttrsToList f (canonicalHandlers // cfg.handlers))
       }
     '';
 
@@ -48,25 +45,25 @@ in
 
     services.acpid = {
 
-      enable = mkEnableOption "the ACPI daemon";
+      enable = lib.mkEnableOption "the ACPI daemon";
 
-      logEvents = mkOption {
-        type = types.bool;
+      logEvents = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = "Log all event activity.";
       };
 
-      handlers = mkOption {
-        type = types.attrsOf (types.submodule {
+      handlers = lib.mkOption {
+        type = lib.types.attrsOf (lib.types.submodule {
           options = {
-            event = mkOption {
-              type = types.str;
-              example = literalExpression ''"button/power.*" "button/lid.*" "ac_adapter.*" "button/mute.*" "button/volumedown.*" "cd/play.*" "cd/next.*"'';
+            event = lib.mkOption {
+              type = lib.types.str;
+              example = lib.literalExpression ''"button/power.*" "button/lid.*" "ac_adapter.*" "button/mute.*" "button/volumedown.*" "cd/play.*" "cd/next.*"'';
               description = "Event type.";
             };
 
-            action = mkOption {
-              type = types.lines;
+            action = lib.mkOption {
+              type = lib.types.lines;
               description = "Shell commands to execute when the event is triggered.";
             };
           };
@@ -101,20 +98,20 @@ in
         };
       };
 
-      powerEventCommands = mkOption {
-        type = types.lines;
+      powerEventCommands = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         description = "Shell commands to execute on a button/power.* event.";
       };
 
-      lidEventCommands = mkOption {
-        type = types.lines;
+      lidEventCommands = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         description = "Shell commands to execute on a button/lid.* event.";
       };
 
-      acEventCommands = mkOption {
-        type = types.lines;
+      acEventCommands = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         description = "Shell commands to execute on an ac_adapter.* event.";
       };
@@ -126,7 +123,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     systemd.services.acpid = {
       description = "ACPI Daemon";
@@ -135,12 +132,12 @@ in
       wantedBy = [ "multi-user.target" ];
 
       serviceConfig = {
-        ExecStart = escapeShellArgs
+        ExecStart = lib.escapeShellArgs
           ([ "${pkgs.acpid}/bin/acpid"
              "--foreground"
              "--netlink"
              "--confdir" "${acpiConfDir}"
-           ] ++ optional cfg.logEvents "--logevents"
+           ] ++ lib.optional cfg.logEvents "--logevents"
           );
       };
       unitConfig = {
