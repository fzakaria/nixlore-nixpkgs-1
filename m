From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/56] nixos/services.strongswan-swanctl: fmt
Date: Tue, 27 Aug 2024 19:58:40 +0000
Message-ID: <337780.patch.7b4f0fd17738@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/7b4f0fd177388707c28fbfd0874b2954849b0916
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/strongswan-swanctl/module.nix  | 62 +++++++++++--------
 .../strongswan-swanctl/param-constructors.nix |  3 +-
 .../strongswan-swanctl/param-lib.nix          |  6 +-
 3 files changed, 42 insertions(+), 29 deletions(-)

diff --git a/nixos/modules/services/networking/strongswan-swanctl/module.nix b/nixos/modules/services/networking/strongswan-swanctl/module.nix
index 42fa70ffe882..3fa1cf8efad2 100644
--- a/nixos/modules/services/networking/strongswan-swanctl/module.nix
+++ b/nixos/modules/services/networking/strongswan-swanctl/module.nix
@@ -1,13 +1,19 @@
-{ config, lib, pkgs, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 with (import ./param-lib.nix lib);
 
 let
   cfg = config.services.strongswan-swanctl;
-  configFile = pkgs.writeText "swanctl.conf"
-      ( (paramsToConf cfg.swanctl swanctlParams)
-      + (concatMapStrings (i: "\ninclude ${i}") cfg.includes));
+  configFile = pkgs.writeText "swanctl.conf" (
+    (paramsToConf cfg.swanctl swanctlParams) + (concatMapStrings (i: "\ninclude ${i}") cfg.includes)
+  );
   swanctlParams = import ./swanctl-params.nix lib;
-in  {
+in
+{
   options.services.strongswan-swanctl = {
     enable = lib.mkEnableOption "strongswan-swanctl service";
 
@@ -24,7 +30,7 @@ in  {
     swanctl = paramsToOptions swanctlParams;
     includes = lib.mkOption {
       type = lib.types.listOf lib.types.path;
-      default = [];
+      default = [ ];
       description = ''
         Extra configuration files to include in the swanctl configuration. This can be used to provide secret values from outside the nix store.
       '';
@@ -34,7 +40,8 @@ in  {
   config = lib.mkIf cfg.enable {
 
     assertions = [
-      { assertion = !config.services.strongswan.enable;
+      {
+        assertion = !config.services.strongswan.enable;
         message = "cannot enable both services.strongswan and services.strongswan-swanctl. Choose either one.";
       }
     ];
@@ -44,27 +51,32 @@ in  {
     # The swanctl command complains when the following directories don't exist:
     # See: https://wiki.strongswan.org/projects/strongswan/wiki/Swanctldirectory
     systemd.tmpfiles.rules = [
-      "d /etc/swanctl/x509 -"     # Trusted X.509 end entity certificates
-      "d /etc/swanctl/x509ca -"   # Trusted X.509 Certificate Authority certificates
+      "d /etc/swanctl/x509 -" # Trusted X.509 end entity certificates
+      "d /etc/swanctl/x509ca -" # Trusted X.509 Certificate Authority certificates
       "d /etc/swanctl/x509ocsp -"
-      "d /etc/swanctl/x509aa -"   # Trusted X.509 Attribute Authority certificates
-      "d /etc/swanctl/x509ac -"   # Attribute Certificates
-      "d /etc/swanctl/x509crl -"  # Certificate Revocation Lists
-      "d /etc/swanctl/pubkey -"   # Raw public keys
-      "d /etc/swanctl/private -"  # Private keys in any format
-      "d /etc/swanctl/rsa -"      # PKCS#1 encoded RSA private keys
-      "d /etc/swanctl/ecdsa -"    # Plain ECDSA private keys
+      "d /etc/swanctl/x509aa -" # Trusted X.509 Attribute Authority certificates
+      "d /etc/swanctl/x509ac -" # Attribute Certificates
+      "d /etc/swanctl/x509crl -" # Certificate Revocation Lists
+      "d /etc/swanctl/pubkey -" # Raw public keys
+      "d /etc/swanctl/private -" # Private keys in any format
+      "d /etc/swanctl/rsa -" # PKCS#1 encoded RSA private keys
+      "d /etc/swanctl/ecdsa -" # Plain ECDSA private keys
       "d /etc/swanctl/bliss -"
-      "d /etc/swanctl/pkcs8 -"    # PKCS#8 encoded private keys of any type
-      "d /etc/swanctl/pkcs12 -"   # PKCS#12 containers
+      "d /etc/swanctl/pkcs8 -" # PKCS#8 encoded private keys of any type
+      "d /etc/swanctl/pkcs12 -" # PKCS#12 containers
     ];
 
     systemd.services.strongswan-swanctl = {
       description = "strongSwan IPsec IKEv1/IKEv2 daemon using swanctl";
       wantedBy = [ "multi-user.target" ];
-      wants    = [ "network-online.target" ];
-      after    = [ "network-online.target" ];
-      path     = with pkgs; [ kmod iproute2 iptables util-linux ];
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+      path = with pkgs; [
+        kmod
+        iproute2
+        iptables
+        util-linux
+      ];
       environment = {
         STRONGSWAN_CONF = pkgs.writeTextFile {
           name = "strongswan.conf";
@@ -74,11 +86,11 @@ in  {
       };
       restartTriggers = [ config.environment.etc."swanctl/swanctl.conf".source ];
       serviceConfig = {
-        ExecStart     = "${cfg.package}/sbin/charon-systemd";
-        Type          = "notify";
+        ExecStart = "${cfg.package}/sbin/charon-systemd";
+        Type = "notify";
         ExecStartPost = "${cfg.package}/sbin/swanctl --load-all --noprompt";
-        ExecReload    = "${cfg.package}/sbin/swanctl --reload";
-        Restart       = "on-abnormal";
+        ExecReload = "${cfg.package}/sbin/swanctl --reload";
+        Restart = "on-abnormal";
       };
     };
   };
diff --git a/nixos/modules/services/networking/strongswan-swanctl/param-constructors.nix b/nixos/modules/services/networking/strongswan-swanctl/param-constructors.nix
index 6793a87943a8..ab38178804c8 100644
--- a/nixos/modules/services/networking/strongswan-swanctl/param-constructors.nix
+++ b/nixos/modules/services/networking/strongswan-swanctl/param-constructors.nix
@@ -112,7 +112,8 @@ rec {
     render = single (value: concatStringsSep sep value);
   };
 
-  mkAttrsOfParams = params: mkAttrsOf params (lib.types.submodule { options = paramsToOptions params; });
+  mkAttrsOfParams =
+    params: mkAttrsOf params (lib.types.submodule { options = paramsToOptions params; });
 
   mkAttrsOfParam = param: mkAttrsOf param param.option.type;
 
diff --git a/nixos/modules/services/networking/strongswan-swanctl/param-lib.nix b/nixos/modules/services/networking/strongswan-swanctl/param-lib.nix
index 8c7d7bf65f41..5d7cf0a57677 100644
--- a/nixos/modules/services/networking/strongswan-swanctl/param-lib.nix
+++ b/nixos/modules/services/networking/strongswan-swanctl/param-lib.nix
@@ -1,5 +1,4 @@
-lib:
-rec {
+lib: rec {
   paramsToConf = cfg: ps: mkConf 0 (paramsToRenderedStrings cfg ps);
 
   # mkConf takes an indentation level (which usually starts at 0) and a nested
@@ -86,7 +85,8 @@ rec {
     in
     recurse [ ] set;
 
-  mapAttrs'' = f: set: lib.foldl' (a: b: a // b) { } (map (attr: f attr set.${attr}) (lib.attrNames set));
+  mapAttrs'' =
+    f: set: lib.foldl' (a: b: a // b) { } (map (attr: f attr set.${attr}) (lib.attrNames set));
 
   # Extract the options from the given set of parameters.
   paramsToOptions = ps: mapParamsRecursive (_path: name: param: { ${name} = param.option; }) ps;
