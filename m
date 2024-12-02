From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/53] nixos/services.morty: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:21 +0000
Message-ID: <361256.patch.ff353e10478b@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/ff353e10478b0857fa984b633fdabdf57437b537
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/morty.nix | 33 ++++++++++-----------
 1 file changed, 15 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/networking/morty.nix b/nixos/modules/services/networking/morty.nix
index 8f672162a3c4..6665e2bdb767 100644
--- a/nixos/modules/services/networking/morty.nix
+++ b/nixos/modules/services/networking/morty.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
 
   cfg = config.services.morty;
@@ -21,16 +18,16 @@ in
 
     services.morty = {
 
-      enable = mkEnableOption "Morty proxy server. See https://github.com/asciimoo/morty";
+      enable = lib.mkEnableOption "Morty proxy server. See https://github.com/asciimoo/morty";
 
-      ipv6 = mkOption {
-        type = types.bool;
+      ipv6 = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = "Allow IPv6 HTTP requests?";
       };
 
-      key = mkOption {
-        type = types.str;
+      key = lib.mkOption {
+        type = lib.types.str;
         default = "";
         description = ''
           HMAC url validation key (hexadecimal encoded).
@@ -40,22 +37,22 @@ in
         '';
       };
 
-      timeout = mkOption {
-        type = types.int;
+      timeout = lib.mkOption {
+        type = lib.types.int;
         default = 2;
         description = "Request timeout in seconds.";
       };
 
-      package = mkPackageOption pkgs "morty" { };
+      package = lib.mkPackageOption pkgs "morty" { };
 
-      port = mkOption {
-        type = types.port;
+      port = lib.mkOption {
+        type = lib.types.port;
         default = 3000;
         description = "Listing port";
       };
 
-      listenAddress = mkOption {
-        type = types.str;
+      listenAddress = lib.mkOption {
+        type = lib.types.str;
         default = "127.0.0.1";
         description = "The address on which the service listens";
       };
@@ -66,7 +63,7 @@ in
 
   ###### Service definition
 
-  config = mkIf config.services.morty.enable {
+  config = lib.mkIf config.services.morty.enable {
 
     users.users.morty = {
       description = "Morty user";
@@ -86,8 +83,8 @@ in
         ExecStart = ''
           ${cfg.package}/bin/morty              \
                       -listen ${cfg.listenAddress}:${toString cfg.port} \
-                      ${optionalString cfg.ipv6 "-ipv6"}                \
-                      ${optionalString (cfg.key != "") "-key " + cfg.key} \
+                      ${lib.optionalString cfg.ipv6 "-ipv6"}                \
+                      ${lib.optionalString (cfg.key != "") "-key " + cfg.key} \
         '';
       };
     };
