From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/48] nixos/services.spiped: remove `with lib;`
Date: Mon, 02 Dec 2024 23:49:02 +0000
Message-ID: <361257.patch.7eba6efe6dad@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/7eba6efe6dade5de77f760abf0e71fc5823ffed0
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/spiped.nix | 75 ++++++++++----------
 1 file changed, 36 insertions(+), 39 deletions(-)

diff --git a/nixos/modules/services/networking/spiped.nix b/nixos/modules/services/networking/spiped.nix
index 09d8156d1c51..e6a9fc8db8b2 100644
--- a/nixos/modules/services/networking/spiped.nix
+++ b/nixos/modules/services/networking/spiped.nix
@@ -1,25 +1,22 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.spiped;
 in
 {
   options = {
     services.spiped = {
-      enable = mkOption {
-        type        = types.bool;
+      enable = lib.mkOption {
+        type        = lib.types.bool;
         default     = false;
         description = "Enable the spiped service module.";
       };
 
-      config = mkOption {
-        type = types.attrsOf (types.submodule (
+      config = lib.mkOption {
+        type = lib.types.attrsOf (lib.types.submodule (
           {
             options = {
-              encrypt = mkOption {
-                type    = types.bool;
+              encrypt = lib.mkOption {
+                type    = lib.types.bool;
                 default = false;
                 description = ''
                   Take unencrypted connections from the
@@ -28,8 +25,8 @@ in
                 '';
               };
 
-              decrypt = mkOption {
-                type    = types.bool;
+              decrypt = lib.mkOption {
+                type    = lib.types.bool;
                 default = false;
                 description = ''
                   Take encrypted connections from the
@@ -38,8 +35,8 @@ in
                 '';
               };
 
-              source = mkOption {
-                type    = types.str;
+              source = lib.mkOption {
+                type    = lib.types.str;
                 description = ''
                   Address on which spiped should listen for incoming
                   connections.  Must be in one of the following formats:
@@ -54,13 +51,13 @@ in
                 '';
               };
 
-              target = mkOption {
-                type    = types.str;
+              target = lib.mkOption {
+                type    = lib.types.str;
                 description = "Address to which spiped should connect.";
               };
 
-              keyfile = mkOption {
-                type    = types.path;
+              keyfile = lib.mkOption {
+                type    = lib.types.path;
                 description = ''
                   Name of a file containing the spiped key.
                   As the daemon runs as the `spiped` user,
@@ -70,8 +67,8 @@ in
                 '';
               };
 
-              timeout = mkOption {
-                type = types.int;
+              timeout = lib.mkOption {
+                type = lib.types.int;
                 default = 5;
                 description = ''
                   Timeout, in seconds, after which an attempt to connect to
@@ -80,16 +77,16 @@ in
                 '';
               };
 
-              maxConns = mkOption {
-                type = types.int;
+              maxConns = lib.mkOption {
+                type = lib.types.int;
                 default = 100;
                 description = ''
                   Limit on the number of simultaneous connections allowed.
                 '';
               };
 
-              waitForDNS = mkOption {
-                type = types.bool;
+              waitForDNS = lib.mkOption {
+                type = lib.types.bool;
                 default = false;
                 description = ''
                   Wait for DNS. Normally when `spiped` is
@@ -103,14 +100,14 @@ in
                 '';
               };
 
-              disableKeepalives = mkOption {
-                type = types.bool;
+              disableKeepalives = lib.mkOption {
+                type = lib.types.bool;
                 default = false;
                 description = "Disable transport layer keep-alives.";
               };
 
-              weakHandshake = mkOption {
-                type = types.bool;
+              weakHandshake = lib.mkOption {
+                type = lib.types.bool;
                 default = false;
                 description = ''
                   Use fast/weak handshaking: This reduces the CPU time spent
@@ -119,16 +116,16 @@ in
                 '';
               };
 
-              resolveRefresh = mkOption {
-                type = types.int;
+              resolveRefresh = lib.mkOption {
+                type = lib.types.int;
                 default = 60;
                 description = ''
                   Resolution refresh time for the target socket, in seconds.
                 '';
               };
 
-              disableReresolution = mkOption {
-                type = types.bool;
+              disableReresolution = lib.mkOption {
+                type = lib.types.bool;
                 default = false;
                 description = "Disable target address re-resolution.";
               };
@@ -138,7 +135,7 @@ in
 
         default = {};
 
-        example = literalExpression ''
+        example = lib.literalExpression ''
           {
             pipe1 =
               { keyfile = "/var/lib/spiped/pipe1.key";
@@ -165,8 +162,8 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
-    assertions = mapAttrsToList (name: c: {
+  config = lib.mkIf cfg.enable {
+    assertions = lib.mapAttrsToList (name: c: {
       assertion = (c.encrypt -> !c.decrypt) || (c.decrypt -> c.encrypt);
       message   = "A pipe must either encrypt or decrypt";
     }) cfg.config;
@@ -193,17 +190,17 @@ in
     };
 
     # Setup spiped config files
-    environment.etc = mapAttrs' (name: cfg: nameValuePair "spiped/${name}.spec"
-      { text = concatStringsSep " "
+    environment.etc = lib.mapAttrs' (name: cfg: lib.nameValuePair "spiped/${name}.spec"
+      { text = lib.concatStringsSep " "
           [ (if cfg.encrypt then "-e" else "-d")        # Mode
             "-s ${cfg.source}"                          # Source
             "-t ${cfg.target}"                          # Target
             "-k ${cfg.keyfile}"                         # Keyfile
             "-n ${toString cfg.maxConns}"               # Max number of conns
             "-o ${toString cfg.timeout}"                # Timeout
-            (optionalString cfg.waitForDNS "-D")        # Wait for DNS
-            (optionalString cfg.weakHandshake "-f")     # No PFS
-            (optionalString cfg.disableKeepalives "-j") # Keepalives
+            (lib.optionalString cfg.waitForDNS "-D")        # Wait for DNS
+            (lib.optionalString cfg.weakHandshake "-f")     # No PFS
+            (lib.optionalString cfg.disableKeepalives "-j") # Keepalives
             (if cfg.disableReresolution then "-R"
               else "-r ${toString cfg.resolveRefresh}")
           ];
