From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/44] nixos/services.aerospike: remove `with lib;`
Date: Sun, 18 Aug 2024 17:18:17 +0000
Message-ID: <335647.patch.f6ebc4cfe0d5@nixpkgs.nixlore.dev>
In-Reply-To: <335647@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647/commits/f6ebc4cfe0d5725a7629030ac7cef9b97a169231
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/databases/aerospike.nix  | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/databases/aerospike.nix b/nixos/modules/services/databases/aerospike.nix
index 676341084acb..6608d105a339 100644
--- a/nixos/modules/services/databases/aerospike.nix
+++ b/nixos/modules/services/databases/aerospike.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
 
   cfg = config.services.aerospike;
@@ -39,18 +36,18 @@ in
   options = {
 
     services.aerospike = {
-      enable = mkEnableOption "Aerospike server";
+      enable = lib.mkEnableOption "Aerospike server";
 
-      package = mkPackageOption pkgs "aerospike" { };
+      package = lib.mkPackageOption pkgs "aerospike" { };
 
-      workDir = mkOption {
-        type = types.str;
+      workDir = lib.mkOption {
+        type = lib.types.str;
         default = "/var/lib/aerospike";
         description = "Location where Aerospike stores its files";
       };
 
-      networkConfig = mkOption {
-        type = types.lines;
+      networkConfig = lib.mkOption {
+        type = lib.types.lines;
         default = ''
           service {
             address any
@@ -78,8 +75,8 @@ in
         description = "network section of configuration file";
       };
 
-      extraConfig = mkOption {
-        type = types.lines;
+      extraConfig = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         example = ''
           namespace test {
@@ -98,7 +95,7 @@ in
 
   ###### implementation
 
-  config = mkIf config.services.aerospike.enable {
+  config = lib.mkIf config.services.aerospike.enable {
 
     users.users.aerospike = {
       name = "aerospike";
@@ -109,8 +106,8 @@ in
     users.groups.aerospike.gid = config.ids.gids.aerospike;
 
     boot.kernel.sysctl = {
-      "net.core.rmem_max" = mkDefault 15728640;
-      "net.core.wmem_max" = mkDefault 5242880;
+      "net.core.rmem_max" = lib.mkDefault 15728640;
+      "net.core.wmem_max" = lib.mkDefault 5242880;
     };
 
     systemd.services.aerospike = rec {
