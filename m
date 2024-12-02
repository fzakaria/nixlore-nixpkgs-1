From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/53] nixos/services.pptpd: remove `with lib;`
Date: Mon, 02 Dec 2024 23:42:03 +0000
Message-ID: <361256.patch.9b9839ad48f6@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/9b9839ad48f6d948190af0326ac6b4d0dec71cde
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pptpd.nix | 27 +++++++++------------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/networking/pptpd.nix b/nixos/modules/services/networking/pptpd.nix
index a065709efe64..6d6a24051f99 100644
--- a/nixos/modules/services/networking/pptpd.nix
+++ b/nixos/modules/services/networking/pptpd.nix
@@ -4,40 +4,37 @@
   lib,
   ...
 }:
-
-with lib;
-
 {
   options = {
     services.pptpd = {
-      enable = mkEnableOption "pptpd, the Point-to-Point Tunneling Protocol daemon";
+      enable = lib.mkEnableOption "pptpd, the Point-to-Point Tunneling Protocol daemon";
 
-      serverIp = mkOption {
-        type = types.str;
+      serverIp = lib.mkOption {
+        type = lib.types.str;
         description = "The server-side IP address.";
         default = "10.124.124.1";
       };
 
-      clientIpRange = mkOption {
-        type = types.str;
+      clientIpRange = lib.mkOption {
+        type = lib.types.str;
         description = "The range from which client IPs are drawn.";
         default = "10.124.124.2-11";
       };
 
-      maxClients = mkOption {
-        type = types.int;
+      maxClients = lib.mkOption {
+        type = lib.types.int;
         description = "The maximum number of simultaneous connections.";
         default = 10;
       };
 
-      extraPptpdOptions = mkOption {
-        type = types.lines;
+      extraPptpdOptions = lib.mkOption {
+        type = lib.types.lines;
         description = "Adds extra lines to the pptpd configuration file.";
         default = "";
       };
 
-      extraPppdOptions = mkOption {
-        type = types.lines;
+      extraPppdOptions = lib.mkOption {
+        type = lib.types.lines;
         description = "Adds extra lines to the pppd options file.";
         default = "";
         example = ''
@@ -48,7 +45,7 @@ with lib;
     };
   };
 
-  config = mkIf config.services.pptpd.enable {
+  config = lib.mkIf config.services.pptpd.enable {
     systemd.services.pptpd =
       let
         cfg = config.services.pptpd;
