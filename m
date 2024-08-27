From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/56] nixos/services.openntpd: remove `with lib;`
Date: Tue, 27 Aug 2024 19:58:33 +0000
Message-ID: <337780.patch.1a8a4ff06151@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/1a8a4ff06151abe0a4477bc6ce9a704fdbb92216
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/ntp/openntpd.nix      | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/networking/ntp/openntpd.nix b/nixos/modules/services/networking/ntp/openntpd.nix
index c4ad630826b5..8f5cfb2dc115 100644
--- a/nixos/modules/services/networking/ntp/openntpd.nix
+++ b/nixos/modules/services/networking/ntp/openntpd.nix
@@ -5,16 +5,13 @@
   options,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.openntpd;
 
   package = pkgs.openntpd_nixos;
 
   configFile = ''
-    ${concatStringsSep "\n" (map (s: "server ${s}") cfg.servers)}
+    ${lib.concatStringsSep "\n" (map (s: "server ${s}") cfg.servers)}
     ${cfg.extraConfig}
   '';
 
@@ -25,17 +22,17 @@ in
   ###### interface
 
   options.services.openntpd = {
-    enable = mkEnableOption "OpenNTP time synchronization server";
+    enable = lib.mkEnableOption "OpenNTP time synchronization server";
 
-    servers = mkOption {
+    servers = lib.mkOption {
       default = config.services.ntp.servers;
-      defaultText = literalExpression "config.services.ntp.servers";
-      type = types.listOf types.str;
+      defaultText = lib.literalExpression "config.services.ntp.servers";
+      type = lib.types.listOf lib.types.str;
       inherit (options.services.ntp.servers) description;
     };
 
-    extraConfig = mkOption {
-      type = with types; lines;
+    extraConfig = lib.mkOption {
+      type = with lib.types; lines;
       default = "";
       example = ''
         listen on 127.0.0.1
@@ -46,8 +43,8 @@ in
       '';
     };
 
-    extraOptions = mkOption {
-      type = with types; separatedString " ";
+    extraOptions = lib.mkOption {
+      type = with lib.types; separatedString " ";
       default = "";
       example = "-s";
       description = ''
@@ -58,9 +55,9 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     meta.maintainers = with lib.maintainers; [ thoughtpolice ];
-    services.timesyncd.enable = mkForce false;
+    services.timesyncd.enable = lib.mkForce false;
 
     # Add ntpctl to the environment for status checking
     environment.systemPackages = [ package ];
