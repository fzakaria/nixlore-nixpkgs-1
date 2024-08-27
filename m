From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/56] nixos/services.x2goserver: remove `with lib;`
Date: Tue, 27 Aug 2024 19:58:54 +0000
Message-ID: <337780.patch.2e73f2dfe297@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/2e73f2dfe2974efa5a6dc7645154af53664165fc
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/x2goserver.nix        | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/networking/x2goserver.nix b/nixos/modules/services/networking/x2goserver.nix
index 53e938d11554..1cd1998b876b 100644
--- a/nixos/modules/services/networking/x2goserver.nix
+++ b/nixos/modules/services/networking/x2goserver.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.x2goserver;
 
@@ -15,22 +12,22 @@ let
       enable = cfg.superenicer.enable;
     };
   };
-  confText = generators.toINI { } (recursiveUpdate defaults cfg.settings);
+  confText = lib.generators.toINI { } (lib.recursiveUpdate defaults cfg.settings);
   x2goServerConf = pkgs.writeText "x2goserver.conf" confText;
 
   x2goAgentOptions = pkgs.writeText "x2goagent.options" ''
     X2GO_NXOPTIONS=""
-    X2GO_NXAGENT_DEFAULT_OPTIONS="${concatStringsSep " " cfg.nxagentDefaultOptions}"
+    X2GO_NXAGENT_DEFAULT_OPTIONS="${lib.concatStringsSep " " cfg.nxagentDefaultOptions}"
   '';
 
 in
 {
   imports = [
-    (mkRenamedOptionModule [ "programs" "x2goserver" ] [ "services" "x2goserver" ])
+    (lib.mkRenamedOptionModule [ "programs" "x2goserver" ] [ "services" "x2goserver" ])
   ];
 
   options.services.x2goserver = {
-    enable = mkEnableOption "x2goserver" // {
+    enable = lib.mkEnableOption "x2goserver" // {
       description = ''
         Enables the x2goserver module.
         NOTE: This will create a good amount of symlinks in `/usr/local/bin`
@@ -38,7 +35,7 @@ in
     };
 
     superenicer = {
-      enable = mkEnableOption "superenicer" // {
+      enable = lib.mkEnableOption "superenicer" // {
         description = ''
           Enables the SupeReNicer code in x2gocleansessions, this will renice
           suspended sessions to nice level 19 and renice them to level 0 if the
@@ -47,8 +44,8 @@ in
       };
     };
 
-    nxagentDefaultOptions = mkOption {
-      type = types.listOf types.str;
+    nxagentDefaultOptions = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
       default = [
         "-extension GLX"
         "-nolisten tcp"
@@ -58,14 +55,14 @@ in
       '';
     };
 
-    settings = mkOption {
-      type = types.attrsOf types.attrs;
+    settings = lib.mkOption {
+      type = lib.types.attrsOf lib.types.attrs;
       default = { };
       description = ''
         x2goserver.conf ini configuration as nix attributes. See
         `x2goserver.conf(5)` for details
       '';
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           superenicer = {
             "enable" = "yes";
@@ -77,7 +74,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     # x2goserver can run X11 program even if "services.xserver.enable = false"
     xdg = {
