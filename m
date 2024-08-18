From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] nixos/services.matrix-conduit: remove `with lib;`
Date: Sun, 18 Aug 2024 14:19:16 +0000
Message-ID: <335618.patch.24edb420661d@nixpkgs.nixlore.dev>
In-Reply-To: <335618@nixpkgs.nixlore.dev>
References: <335618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335618/commits/24edb420661deaac2545a5462dba84a33299bfd0
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/conduit.nix | 63 +++++++++++------------
 1 file changed, 30 insertions(+), 33 deletions(-)

diff --git a/nixos/modules/services/matrix/conduit.nix b/nixos/modules/services/matrix/conduit.nix
index b1d9b0424295..c484f67327d8 100644
--- a/nixos/modules/services/matrix/conduit.nix
+++ b/nixos/modules/services/matrix/conduit.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.matrix-conduit;
 
@@ -9,67 +6,67 @@ let
   configFile = format.generate "conduit.toml" cfg.settings;
 in
   {
-    meta.maintainers = with maintainers; [ pstn ];
+    meta.maintainers = with lib.maintainers; [ pstn ];
     options.services.matrix-conduit = {
-      enable = mkEnableOption "matrix-conduit";
+      enable = lib.mkEnableOption "matrix-conduit";
 
-      extraEnvironment = mkOption {
-        type = types.attrsOf types.str;
+      extraEnvironment = lib.mkOption {
+        type = lib.types.attrsOf lib.types.str;
         description = "Extra Environment variables to pass to the conduit server.";
         default = {};
         example = { RUST_BACKTRACE="yes"; };
       };
 
-      package = mkPackageOption pkgs "matrix-conduit" { };
+      package = lib.mkPackageOption pkgs "matrix-conduit" { };
 
-      settings = mkOption {
-        type = types.submodule {
+      settings = lib.mkOption {
+        type = lib.types.submodule {
           freeformType = format.type;
           options = {
-            global.server_name = mkOption {
-              type = types.str;
+            global.server_name = lib.mkOption {
+              type = lib.types.str;
               example = "example.com";
               description = "The server_name is the name of this server. It is used as a suffix for user # and room ids.";
             };
-            global.port = mkOption {
-              type = types.port;
+            global.port = lib.mkOption {
+              type = lib.types.port;
               default = 6167;
               description = "The port Conduit will be running on. You need to set up a reverse proxy in your web server (e.g. apache or nginx), so all requests to /_matrix on port 443 and 8448 will be forwarded to the Conduit instance running on this port";
             };
-            global.max_request_size = mkOption {
-              type = types.ints.positive;
+            global.max_request_size = lib.mkOption {
+              type = lib.types.ints.positive;
               default = 20000000;
               description = "Max request size in bytes. Don't forget to also change it in the proxy.";
             };
-            global.allow_registration = mkOption {
-              type = types.bool;
+            global.allow_registration = lib.mkOption {
+              type = lib.types.bool;
               default = false;
               description = "Whether new users can register on this server.";
             };
-            global.allow_encryption = mkOption {
-              type = types.bool;
+            global.allow_encryption = lib.mkOption {
+              type = lib.types.bool;
               default = true;
               description = "Whether new encrypted rooms can be created. Note: existing rooms will continue to work.";
             };
-            global.allow_federation = mkOption {
-              type = types.bool;
+            global.allow_federation = lib.mkOption {
+              type = lib.types.bool;
               default = true;
               description = ''
                 Whether this server federates with other servers.
               '';
             };
-            global.trusted_servers = mkOption {
-              type = types.listOf types.str;
+            global.trusted_servers = lib.mkOption {
+              type = lib.types.listOf lib.types.str;
               default = [ "matrix.org" ];
               description = "Servers trusted with signing server keys.";
             };
-            global.address = mkOption {
-              type = types.str;
+            global.address = lib.mkOption {
+              type = lib.types.str;
               default = "::1";
               description = "Address to listen on for connections by the reverse proxy/tls terminator.";
             };
-            global.database_path = mkOption {
-              type = types.str;
+            global.database_path = lib.mkOption {
+              type = lib.types.str;
               default = "/var/lib/matrix-conduit/";
               readOnly = true;
               description = ''
@@ -78,8 +75,8 @@ in
                 and is set to be read only.
               '';
             };
-            global.database_backend = mkOption {
-              type = types.enum [ "sqlite" "rocksdb" ];
+            global.database_backend = lib.mkOption {
+              type = lib.types.enum [ "sqlite" "rocksdb" ];
               default = "sqlite";
               example = "rocksdb";
               description = ''
@@ -87,8 +84,8 @@ in
                 instance will require manual migration of data.
               '';
             };
-            global.allow_check_for_updates = mkOption {
-              type = types.bool;
+            global.allow_check_for_updates = lib.mkOption {
+              type = lib.types.bool;
               default = false;
               description = ''
                 Whether to allow Conduit to automatically contact
@@ -109,7 +106,7 @@ in
       };
     };
 
-    config = mkIf cfg.enable {
+    config = lib.mkIf cfg.enable {
       systemd.services.conduit = {
         description = "Conduit Matrix Server";
         documentation = [ "https://gitlab.com/famedly/conduit/" ];
