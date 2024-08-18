From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] nixos/services.eternal-terminal: remove `with lib;`
Date: Sun, 18 Aug 2024 15:35:52 +0000
Message-ID: <335631.patch.19e88959ef54@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/19e88959ef5464e7495ae7cd8977f1e7585908d2
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/eternal-terminal.nix  | 23 ++++++++-----------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/networking/eternal-terminal.nix b/nixos/modules/services/networking/eternal-terminal.nix
index d26e26d0c195..584eafd2962c 100644
--- a/nixos/modules/services/networking/eternal-terminal.nix
+++ b/nixos/modules/services/networking/eternal-terminal.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
 
   cfg = config.services.eternal-terminal;
@@ -16,11 +13,11 @@ in
 
     services.eternal-terminal = {
 
-      enable = mkEnableOption "Eternal Terminal server";
+      enable = lib.mkEnableOption "Eternal Terminal server";
 
-      port = mkOption {
+      port = lib.mkOption {
         default = 2022;
-        type = types.port;
+        type = lib.types.port;
         description = ''
           The port the server should listen on. Will use the server's default (2022) if not specified.
 
@@ -28,25 +25,25 @@ in
         '';
       };
 
-      verbosity = mkOption {
+      verbosity = lib.mkOption {
         default = 0;
-        type = types.enum (lib.range 0 9);
+        type = lib.types.enum (lib.range 0 9);
         description = ''
           The verbosity level (0-9).
         '';
       };
 
-      silent = mkOption {
+      silent = lib.mkOption {
         default = false;
-        type = types.bool;
+        type = lib.types.bool;
         description = ''
           If enabled, disables all logging.
         '';
       };
 
-      logSize = mkOption {
+      logSize = lib.mkOption {
         default = 20971520;
-        type = types.int;
+        type = lib.types.int;
         description = ''
           The maximum log size.
         '';
@@ -56,7 +53,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     # We need to ensure the et package is fully installed because
     # the (remote) et client runs the `etterminal` binary when it
