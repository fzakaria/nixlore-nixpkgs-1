From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/53] nixos/services.pdnsd: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:56 +0000
Message-ID: <361256.patch.0044cc4e0187@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/0044cc4e018738526db3149580a5751eab80df66
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pdnsd.nix | 23 +++++++++------------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/networking/pdnsd.nix b/nixos/modules/services/networking/pdnsd.nix
index cda55cc2a7e8..942ced815290 100644
--- a/nixos/modules/services/networking/pdnsd.nix
+++ b/nixos/modules/services/networking/pdnsd.nix
@@ -4,9 +4,6 @@
   lib,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.pdnsd;
   pdnsd = pkgs.pdnsd;
@@ -29,16 +26,16 @@ in
 {
   options = {
     services.pdnsd = {
-      enable = mkEnableOption "pdnsd";
+      enable = lib.mkEnableOption "pdnsd";
 
-      cacheDir = mkOption {
-        type = types.str;
+      cacheDir = lib.mkOption {
+        type = lib.types.str;
         default = "/var/cache/pdnsd";
         description = "Directory holding the pdnsd cache";
       };
 
-      globalConfig = mkOption {
-        type = types.lines;
+      globalConfig = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         description = ''
           Global configuration that should be added to the global directory
@@ -46,8 +43,8 @@ in
         '';
       };
 
-      serverConfig = mkOption {
-        type = types.lines;
+      serverConfig = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         description = ''
           Server configuration that should be added to the server directory
@@ -55,8 +52,8 @@ in
         '';
       };
 
-      extraConfig = mkOption {
-        type = types.lines;
+      extraConfig = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         description = ''
           Extra configuration directives that should be added to
@@ -66,7 +63,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     users.users.${pdnsdUser} = {
       uid = config.ids.uids.pdnsd;
       group = pdnsdGroup;
