From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/53] nixos/networking.openconnect: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:50 +0000
Message-ID: <361256.patch.785e2c91aad5@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/785e2c91aad5849c288cc6942141923a40ccc5ec
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/openconnect.nix       | 63 +++++++++----------
 1 file changed, 31 insertions(+), 32 deletions(-)

diff --git a/nixos/modules/services/networking/openconnect.nix b/nixos/modules/services/networking/openconnect.nix
index 6660e769f48a..f592e855cac7 100644
--- a/nixos/modules/services/networking/openconnect.nix
+++ b/nixos/modules/services/networking/openconnect.nix
@@ -5,32 +5,31 @@
   pkgs,
   ...
 }:
-with lib;
 let
   cfg = config.networking.openconnect;
   openconnect = cfg.package;
-  pkcs11 = types.strMatching "pkcs11:.+" // {
+  pkcs11 = lib.types.strMatching "pkcs11:.+" // {
     name = "pkcs11";
     description = "PKCS#11 URI";
   };
   interfaceOptions = {
     options = {
-      autoStart = mkOption {
+      autoStart = lib.mkOption {
         default = true;
         description = "Whether this VPN connection should be started automatically.";
-        type = types.bool;
+        type = lib.types.bool;
       };
 
-      gateway = mkOption {
+      gateway = lib.mkOption {
         description = "Gateway server to connect to.";
         example = "gateway.example.com";
-        type = types.str;
+        type = lib.types.str;
       };
 
-      protocol = mkOption {
+      protocol = lib.mkOption {
         description = "Protocol to use.";
         example = "anyconnect";
-        type = types.enum [
+        type = lib.types.enum [
           "anyconnect"
           "array"
           "nc"
@@ -41,17 +40,17 @@ let
         ];
       };
 
-      user = mkOption {
+      user = lib.mkOption {
         description = "Username to authenticate with.";
         example = "example-user";
-        type = types.nullOr types.str;
+        type = lib.types.nullOr lib.types.str;
         default = null;
       };
 
       # Note: It does not make sense to provide a way to declaratively
       # set an authentication cookie, because they have to be requested
       # for every new connection and would only work once.
-      passwordFile = mkOption {
+      passwordFile = lib.mkOption {
         description = ''
           File containing the password to authenticate with. This
           is passed to `openconnect` via the
@@ -59,24 +58,24 @@ let
         '';
         default = null;
         example = "/var/lib/secrets/openconnect-passwd";
-        type = types.nullOr types.path;
+        type = lib.types.nullOr lib.types.path;
       };
 
-      certificate = mkOption {
+      certificate = lib.mkOption {
         description = "Certificate to authenticate with.";
         default = null;
         example = "/var/lib/secrets/openconnect_certificate.pem";
-        type = with types; nullOr (either path pkcs11);
+        type = with lib.types; nullOr (either path pkcs11);
       };
 
-      privateKey = mkOption {
+      privateKey = lib.mkOption {
         description = "Private key to authenticate with.";
         example = "/var/lib/secrets/openconnect_private_key.pem";
         default = null;
-        type = with types; nullOr (either path pkcs11);
+        type = with lib.types; nullOr (either path pkcs11);
       };
 
-      extraOptions = mkOption {
+      extraOptions = lib.mkOption {
         description = ''
           Extra config to be appended to the interface config. It should
           contain long-format options as would be accepted on the command
@@ -92,26 +91,26 @@ let
           no-http-keepalive = true;
           no-dtls = true;
         };
-        type = with types; attrsOf (either str bool);
+        type = with lib.types; attrsOf (either str bool);
       };
     };
   };
   generateExtraConfig =
     extra_cfg:
-    strings.concatStringsSep "\n" (
-      attrsets.mapAttrsToList (name: value: if (value == true) then name else "${name}=${value}") (
-        attrsets.filterAttrs (_: value: value != false) extra_cfg
+    lib.strings.concatStringsSep "\n" (
+      lib.attrsets.mapAttrsToList (name: value: if (value == true) then name else "${name}=${value}") (
+        lib.attrsets.filterAttrs (_: value: value != false) extra_cfg
       )
     );
   generateConfig =
     name: icfg:
     pkgs.writeText "config" ''
       interface=${name}
-      ${optionalString (icfg.protocol != null) "protocol=${icfg.protocol}"}
-      ${optionalString (icfg.user != null) "user=${icfg.user}"}
-      ${optionalString (icfg.passwordFile != null) "passwd-on-stdin"}
-      ${optionalString (icfg.certificate != null) "certificate=${icfg.certificate}"}
-      ${optionalString (icfg.privateKey != null) "sslkey=${icfg.privateKey}"}
+      ${lib.optionalString (icfg.protocol != null) "protocol=${icfg.protocol}"}
+      ${lib.optionalString (icfg.user != null) "user=${icfg.user}"}
+      ${lib.optionalString (icfg.passwordFile != null) "passwd-on-stdin"}
+      ${lib.optionalString (icfg.certificate != null) "certificate=${icfg.certificate}"}
+      ${lib.optionalString (icfg.privateKey != null) "sslkey=${icfg.privateKey}"}
 
       ${generateExtraConfig icfg.extraOptions}
     '';
@@ -122,7 +121,7 @@ let
       "network.target"
       "network-online.target"
     ];
-    wantedBy = optional icfg.autoStart "multi-user.target";
+    wantedBy = lib.optional icfg.autoStart "multi-user.target";
 
     serviceConfig = {
       Type = "simple";
@@ -135,9 +134,9 @@ let
 in
 {
   options.networking.openconnect = {
-    package = mkPackageOption pkgs "openconnect" { };
+    package = lib.mkPackageOption pkgs "openconnect" { };
 
-    interfaces = mkOption {
+    interfaces = lib.mkOption {
       description = "OpenConnect interfaces.";
       default = { };
       example = {
@@ -148,16 +147,16 @@ in
           passwordFile = "/var/lib/secrets/openconnect-passwd";
         };
       };
-      type = with types; attrsOf (submodule interfaceOptions);
+      type = with lib.types; attrsOf (submodule interfaceOptions);
     };
   };
 
   config = {
-    systemd.services = mapAttrs' (name: value: {
+    systemd.services = lib.mapAttrs' (name: value: {
       name = "openconnect-${name}";
       value = generateUnit name value;
     }) cfg.interfaces;
   };
 
-  meta.maintainers = with maintainers; [ alyaeanyx ];
+  meta.maintainers = with lib.maintainers; [ alyaeanyx ];
 }
