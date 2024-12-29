From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/47] nixos/services.ethercalc: remove `with lib;`
Date: Sun, 29 Dec 2024 20:55:31 +0000
Message-ID: <369234.patch.88fc43ffc14b@nixpkgs.nixlore.dev>
In-Reply-To: <369234@nixpkgs.nixlore.dev>
References: <369234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369234/commits/88fc43ffc14b2bbf441d23eb5b1e29aedb13ff97
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/ethercalc.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/web-apps/ethercalc.nix b/nixos/modules/services/web-apps/ethercalc.nix
index e9bd924041a5..375804c4c449 100644
--- a/nixos/modules/services/web-apps/ethercalc.nix
+++ b/nixos/modules/services/web-apps/ethercalc.nix
@@ -4,18 +4,15 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.ethercalc;
 in
 {
   options = {
     services.ethercalc = {
-      enable = mkOption {
+      enable = lib.mkOption {
         default = false;
-        type = types.bool;
+        type = lib.types.bool;
         description = ''
           ethercalc, an online collaborative spreadsheet server.
 
@@ -30,23 +27,23 @@ in
         '';
       };
 
-      package = mkPackageOption pkgs "ethercalc" { };
+      package = lib.mkPackageOption pkgs "ethercalc" { };
 
-      host = mkOption {
-        type = types.str;
+      host = lib.mkOption {
+        type = lib.types.str;
         default = "0.0.0.0";
         description = "Address to listen on (use 0.0.0.0 to allow access from any address).";
       };
 
-      port = mkOption {
-        type = types.port;
+      port = lib.mkOption {
+        type = lib.types.port;
         default = 8000;
         description = "Port to bind to.";
       };
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services.ethercalc = {
       description = "Ethercalc service";
       wantedBy = [ "multi-user.target" ];
