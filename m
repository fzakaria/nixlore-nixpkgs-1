From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/44] nixos/services.bloop: remove `with lib;`
Date: Sun, 18 Aug 2024 17:18:29 +0000
Message-ID: <335647.patch.2a63acaac6b4@nixpkgs.nixlore.dev>
In-Reply-To: <335647@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647/commits/2a63acaac6b4fe73845aaf4011bfd0da03ada6b7
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/development/bloop.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/development/bloop.nix b/nixos/modules/services/development/bloop.nix
index 5796b1148b9f..b61f543f5713 100644
--- a/nixos/modules/services/development/bloop.nix
+++ b/nixos/modules/services/development/bloop.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
 
   cfg = config.services.bloop;
@@ -9,8 +6,8 @@ let
 in {
 
   options.services.bloop = {
-    extraOptions = mkOption {
-      type = types.listOf types.str;
+    extraOptions = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
       default = [ ];
       example = [
         "-J-Xmx2G"
@@ -23,8 +20,8 @@ in {
       '';
     };
 
-    install = mkOption {
-      type = types.bool;
+    install = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Whether to install a user service for the Bloop server.
@@ -35,12 +32,12 @@ in {
     };
   };
 
-  config = mkIf (cfg.install) {
+  config = lib.mkIf (cfg.install) {
     systemd.user.services.bloop = {
       description = "Bloop Scala build server";
 
       environment = {
-        PATH = mkForce "${makeBinPath [ config.programs.java.package ]}";
+        PATH = lib.mkForce "${lib.makeBinPath [ config.programs.java.package ]}";
       };
       serviceConfig = {
         Type        = "forking";
