From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/48] nixos/services.toxBootstrapd: remove `with lib;`
Date: Mon, 02 Dec 2024 23:49:21 +0000
Message-ID: <361257.patch.fc3d4637c900@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/fc3d4637c90061fcddbbcf364dc9e8a3153a4812
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/tox-bootstrapd.nix    | 21 ++++++++-----------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/networking/tox-bootstrapd.nix b/nixos/modules/services/networking/tox-bootstrapd.nix
index 2c505fa3dcb7..13a135c965b6 100644
--- a/nixos/modules/services/networking/tox-bootstrapd.nix
+++ b/nixos/modules/services/networking/tox-bootstrapd.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   WorkingDirectory = "/var/lib/tox-bootstrapd";
   PIDFile = "${WorkingDirectory}/pid";
@@ -19,28 +16,28 @@ in
 {
   options =
     { services.toxBootstrapd =
-        { enable = mkOption {
-            type = types.bool;
+        { enable = lib.mkOption {
+            type = lib.types.bool;
             default = false;
             description = ''
                 Whether to enable the Tox DHT bootstrap daemon.
               '';
           };
 
-          port = mkOption {
-            type = types.port;
+          port = lib.mkOption {
+            type = lib.types.port;
             default = 33445;
             description = "Listening port (UDP).";
           };
 
-          keysFile = mkOption {
-            type = types.str;
+          keysFile = lib.mkOption {
+            type = lib.types.str;
             default = "${WorkingDirectory}/keys";
             description = "Node key file.";
           };
 
-          extraConfig = mkOption {
-            type = types.lines;
+          extraConfig = lib.mkOption {
+            type = lib.types.lines;
             default = "";
             description = ''
                 Configuration for bootstrap daemon.
@@ -52,7 +49,7 @@ in
 
     };
 
-  config = mkIf config.services.toxBootstrapd.enable {
+  config = lib.mkIf config.services.toxBootstrapd.enable {
 
     systemd.services.tox-bootstrapd = {
       description = "Tox DHT bootstrap daemon";
