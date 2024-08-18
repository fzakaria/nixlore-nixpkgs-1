From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] nixos/services.infinoted: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:35 +0000
Message-ID: <335603.patch.fe2d014a0968@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/fe2d014a096812a673c64226c9fa8d05fbbcc6fc
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/editors/infinoted.nix | 67 ++++++++++----------
 1 file changed, 32 insertions(+), 35 deletions(-)

diff --git a/nixos/modules/services/editors/infinoted.nix b/nixos/modules/services/editors/infinoted.nix
index 2a7f1d45c2d8..b6e353b637e8 100644
--- a/nixos/modules/services/editors/infinoted.nix
+++ b/nixos/modules/services/editors/infinoted.nix
@@ -1,33 +1,30 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.infinoted;
 in {
   options.services.infinoted = {
-    enable = mkEnableOption "infinoted";
+    enable = lib.mkEnableOption "infinoted";
 
-    package = mkPackageOption pkgs "libinfinity" { };
+    package = lib.mkPackageOption pkgs "libinfinity" { };
 
-    keyFile = mkOption {
-      type = types.nullOr types.path;
+    keyFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
       default = null;
       description = ''
         Private key to use for TLS
       '';
     };
 
-    certificateFile = mkOption {
-      type = types.nullOr types.path;
+    certificateFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
       default = null;
       description = ''
         Server certificate to use for TLS
       '';
     };
 
-    certificateChain = mkOption {
-      type = types.nullOr types.path;
+    certificateChain = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
       default = null;
       description = ''
         Chain of CA-certificates to which our `certificateFile` is relative.
@@ -35,48 +32,48 @@ in {
       '';
     };
 
-    securityPolicy = mkOption {
-      type = types.enum ["no-tls" "allow-tls" "require-tls"];
+    securityPolicy = lib.mkOption {
+      type = lib.types.enum ["no-tls" "allow-tls" "require-tls"];
       default = "require-tls";
       description = ''
         How strictly to enforce clients connection with TLS.
       '';
     };
 
-    port = mkOption {
-      type = types.port;
+    port = lib.mkOption {
+      type = lib.types.port;
       default = 6523;
       description = ''
         Port to listen on
       '';
     };
 
-    rootDirectory = mkOption {
-      type = types.path;
+    rootDirectory = lib.mkOption {
+      type = lib.types.path;
       default = "/var/lib/infinoted/documents/";
       description = ''
         Root of the directory structure to serve
       '';
     };
 
-    plugins = mkOption {
-      type = types.listOf types.str;
+    plugins = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
       default = [ "note-text" "note-chat" "logging" "autosave" ];
       description = ''
         Plugins to enable
       '';
     };
 
-    passwordFile = mkOption {
-      type = types.nullOr types.path;
+    passwordFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
       default = null;
       description = ''
         File to read server-wide password from
       '';
     };
 
-    extraConfig = mkOption {
-      type = types.lines;
+    extraConfig = lib.mkOption {
+      type = lib.types.lines;
       default = ''
         [autosave]
         interval=10
@@ -86,16 +83,16 @@ in {
       '';
     };
 
-    user = mkOption {
-      type = types.str;
+    user = lib.mkOption {
+      type = lib.types.str;
       default = "infinoted";
       description = ''
         What to call the dedicated user under which infinoted is run
       '';
     };
 
-    group = mkOption {
-      type = types.str;
+    group = lib.mkOption {
+      type = lib.types.str;
       default = "infinoted";
       description = ''
         What to call the primary group of the dedicated user under which infinoted is run
@@ -103,15 +100,15 @@ in {
     };
   };
 
-  config = mkIf (cfg.enable) {
-    users.users = optionalAttrs (cfg.user == "infinoted")
+  config = lib.mkIf (cfg.enable) {
+    users.users = lib.optionalAttrs (cfg.user == "infinoted")
       { infinoted = {
           description = "Infinoted user";
           group = cfg.group;
           isSystemUser = true;
         };
       };
-    users.groups = optionalAttrs (cfg.group == "infinoted")
+    users.groups = lib.optionalAttrs (cfg.group == "infinoted")
       { infinoted = { };
       };
 
@@ -134,14 +131,14 @@ in {
           install -o ${cfg.user} -g ${cfg.group} -m 0600 /dev/null /var/lib/infinoted/infinoted.conf
           cat >>/var/lib/infinoted/infinoted.conf <<EOF
           [infinoted]
-          ${optionalString (cfg.keyFile != null) "key-file=${cfg.keyFile}"}
-          ${optionalString (cfg.certificateFile != null) "certificate-file=${cfg.certificateFile}"}
-          ${optionalString (cfg.certificateChain != null) "certificate-chain=${cfg.certificateChain}"}
+          ${lib.optionalString (cfg.keyFile != null) "key-file=${cfg.keyFile}"}
+          ${lib.optionalString (cfg.certificateFile != null) "certificate-file=${cfg.certificateFile}"}
+          ${lib.optionalString (cfg.certificateChain != null) "certificate-chain=${cfg.certificateChain}"}
           port=${toString cfg.port}
           security-policy=${cfg.securityPolicy}
           root-directory=${cfg.rootDirectory}
-          plugins=${concatStringsSep ";" cfg.plugins}
-          ${optionalString (cfg.passwordFile != null) "password=$(head -n 1 ${cfg.passwordFile})"}
+          plugins=${lib.concatStringsSep ";" cfg.plugins}
+          ${lib.optionalString (cfg.passwordFile != null) "password=$(head -n 1 ${cfg.passwordFile})"}
 
           ${cfg.extraConfig}
           EOF
