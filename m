From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/48] nixos/services.shellhub-agent: remove `with lib;`
Date: Mon, 02 Dec 2024 23:48:53 +0000
Message-ID: <361257.patch.7e7c504db7c6@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/7e7c504db7c6084d5276954d1670ea9a5bfbf082
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/shellhub-agent.nix    | 29 +++++++++----------
 1 file changed, 13 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/networking/shellhub-agent.nix b/nixos/modules/services/networking/shellhub-agent.nix
index 57825945d9f7..2f20ef5031be 100644
--- a/nixos/modules/services/networking/shellhub-agent.nix
+++ b/nixos/modules/services/networking/shellhub-agent.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.shellhub-agent;
 in
@@ -12,12 +9,12 @@ in
 
     services.shellhub-agent = {
 
-      enable = mkEnableOption "ShellHub Agent daemon";
+      enable = lib.mkEnableOption "ShellHub Agent daemon";
 
-      package = mkPackageOption pkgs "shellhub-agent" { };
+      package = lib.mkPackageOption pkgs "shellhub-agent" { };
 
-      preferredHostname = mkOption {
-        type = types.str;
+      preferredHostname = lib.mkOption {
+        type = lib.types.str;
         default = "";
         description = ''
           Set the device preferred hostname. This provides a hint to
@@ -25,8 +22,8 @@ in
         '';
       };
 
-      keepAliveInterval = mkOption {
-        type = types.int;
+      keepAliveInterval = lib.mkOption {
+        type = lib.types.int;
         default = 30;
         description = ''
           Determine the interval to send the keep alive message to
@@ -35,8 +32,8 @@ in
         '';
       };
 
-      tenantId = mkOption {
-        type = types.str;
+      tenantId = lib.mkOption {
+        type = lib.types.str;
         example = "ba0a880c-2ada-11eb-a35e-17266ef329d6";
         description = ''
           The tenant ID to use when connecting to the ShellHub
@@ -44,16 +41,16 @@ in
         '';
       };
 
-      server = mkOption {
-        type = types.str;
+      server = lib.mkOption {
+        type = lib.types.str;
         default = "https://cloud.shellhub.io";
         description = ''
           Server address of ShellHub Gateway to connect.
         '';
       };
 
-      privateKey = mkOption {
-        type = types.path;
+      privateKey = lib.mkOption {
+        type = lib.types.path;
         default = "/var/lib/shellhub-agent/private.key";
         description = ''
           Location where to store the ShellHub Agent private
@@ -65,7 +62,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     systemd.services.shellhub-agent = {
       description = "ShellHub Agent";
