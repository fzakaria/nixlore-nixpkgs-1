From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/53] nixos/services.ostinato: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:52 +0000
Message-ID: <361256.patch.0cb9ee5eb792@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/0cb9ee5eb79269b36e384f1c53c85c7f0024bc7d
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/ostinato.nix  | 31 +++++++++----------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/networking/ostinato.nix b/nixos/modules/services/networking/ostinato.nix
index cfe7f934bf36..1c914c2f38e8 100644
--- a/nixos/modules/services/networking/ostinato.nix
+++ b/nixos/modules/services/networking/ostinato.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   pkg = pkgs.ostinato;
   cfg = config.services.ostinato;
@@ -18,8 +15,8 @@ let
     Address=${cfg.rpcServer.address}
 
     [PortList]
-    Include=${concatStringsSep "," cfg.portList.include}
-    Exclude=${concatStringsSep "," cfg.portList.exclude}
+    Include=${lib.concatStringsSep "," cfg.portList.include}
+    Exclude=${lib.concatStringsSep "," cfg.portList.exclude}
   '';
 
 in
@@ -31,18 +28,18 @@ in
 
     services.ostinato = {
 
-      enable = mkEnableOption "Ostinato agent-controller (Drone)";
+      enable = lib.mkEnableOption "Ostinato agent-controller (Drone)";
 
-      port = mkOption {
-        type = types.port;
+      port = lib.mkOption {
+        type = lib.types.port;
         default = 7878;
         description = ''
           Port to listen on.
         '';
       };
 
-      rateAccuracy = mkOption {
-        type = types.enum [
+      rateAccuracy = lib.mkOption {
+        type = lib.types.enum [
           "High"
           "Low"
         ];
@@ -57,8 +54,8 @@ in
       };
 
       rpcServer = {
-        address = mkOption {
-          type = types.str;
+        address = lib.mkOption {
+          type = lib.types.str;
           default = "0.0.0.0";
           description = ''
             By default, the Drone RPC server will listen on all interfaces and
@@ -70,8 +67,8 @@ in
       };
 
       portList = {
-        include = mkOption {
-          type = types.listOf types.str;
+        include = lib.mkOption {
+          type = lib.types.listOf lib.types.str;
           default = [ ];
           example = [
             "eth*"
@@ -82,8 +79,8 @@ in
             by drone, it be allowed by this include list.
           '';
         };
-        exclude = mkOption {
-          type = types.listOf types.str;
+        exclude = lib.mkOption {
+          type = lib.types.listOf lib.types.str;
           default = [ ];
           example = [
             "usbmon*"
@@ -101,7 +98,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     environment.systemPackages = [ pkg ];
 
