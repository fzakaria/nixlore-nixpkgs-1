From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/50] nixos/services.xserver.imwheel: remove `with lib;`
Date: Mon, 30 Dec 2024 15:16:05 +0000
Message-ID: <369419.patch.68590cbb863a@nixpkgs.nixlore.dev>
In-Reply-To: <369419@nixpkgs.nixlore.dev>
References: <369419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369419/commits/68590cbb863a8746780e684879dee6820586e4f8
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/imwheel.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/x11/imwheel.nix b/nixos/modules/services/x11/imwheel.nix
index 2898af201a7e..c674555a60f3 100644
--- a/nixos/modules/services/x11/imwheel.nix
+++ b/nixos/modules/services/x11/imwheel.nix
@@ -4,17 +4,16 @@
   pkgs,
   ...
 }:
-with lib;
 let
   cfg = config.services.xserver.imwheel;
 in
 {
   options = {
     services.xserver.imwheel = {
-      enable = mkEnableOption "IMWheel service";
+      enable = lib.mkEnableOption "IMWheel service";
 
-      extraOptions = mkOption {
-        type = types.listOf types.str;
+      extraOptions = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ "--buttons=45" ];
         example = [ "--debug" ];
         description = ''
@@ -23,10 +22,10 @@ in
         '';
       };
 
-      rules = mkOption {
-        type = types.attrsOf types.str;
+      rules = lib.mkOption {
+        type = lib.types.attrsOf lib.types.str;
         default = { };
-        example = literalExpression ''
+        example = lib.literalExpression ''
           {
             ".*" = '''
               None,      Up,   Button4, 8
@@ -49,11 +48,11 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     environment.systemPackages = [ pkgs.imwheel ];
 
     environment.etc."X11/imwheel/imwheelrc".source = pkgs.writeText "imwheelrc" (
-      concatStringsSep "\n\n" (mapAttrsToList (rule: conf: "\"${rule}\"\n${conf}") cfg.rules)
+      lib.concatStringsSep "\n\n" (lib.mapAttrsToList (rule: conf: "\"${rule}\"\n${conf}") cfg.rules)
     );
 
     systemd.user.services.imwheel = {
@@ -63,7 +62,7 @@ in
       serviceConfig = {
         ExecStart =
           "${pkgs.imwheel}/bin/imwheel "
-          + escapeShellArgs (
+          + lib.escapeShellArgs (
             [
               "--detach"
               "--kill"
