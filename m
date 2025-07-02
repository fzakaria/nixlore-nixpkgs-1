From: "jason" <jason@whydoesnothing.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/ocis: add ACME support and initialization service
Date: Wed, 02 Jul 2025 00:12:38 +0000
Message-ID: <421643.patch.503f95019aee@nixpkgs.nixlore.dev>
In-Reply-To: <421643@nixpkgs.nixlore.dev>
References: <421643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421643/commits/503f95019aeeffaf78c5811896f0e16aaf54ebf5
X-GitHub-Login: jason-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add useACMEHost option for existing ACME certificates
- Add initialization script and systemd service
- Ensures oCIS is properly initialized before main service starts
---
 nixos/modules/services/web-apps/ocis.md  |  10 +-
 nixos/modules/services/web-apps/ocis.nix | 119 ++++++++++++-----------
 2 files changed, 68 insertions(+), 61 deletions(-)

diff --git a/nixos/modules/services/web-apps/ocis.md b/nixos/modules/services/web-apps/ocis.md
index 00564db8ab14..4d16b9667ce9 100644
--- a/nixos/modules/services/web-apps/ocis.md
+++ b/nixos/modules/services/web-apps/ocis.md
@@ -33,17 +33,17 @@ A very basic configuration may look like this:
 
 This will start the oCIS server and make it available at `https://0.0.0.0:9200`
 
-The oCIS will automatically initialize the oCIS server and generate a temporary admin 
+The oCIS will automatically initialize the oCIS server and generate a temporary admin
 password on first use, the password will be displayed in the journal for the service.
 
 `$ systemctl status ocis-setup` or `$ journalctl -u ocis-setup`
 
-the initialization routine will not run as long as the ocis.yaml exists in the 
+the initialization routine will not run as long as the ocis.yaml exists in the
 `services.ocis.configDir` to re-initialize oCIS simply remove the ocis.yaml file from that folder.
 
 You may need to pass `--insecure true` or provide the `OCIS_INSECURE = true;` to
 [`services.ocis.environment`][mod-envFile], if TLS certificates are generated
-and managed externally (e.g. if you are using oCIS behind reverse proxy). 
+and managed externally (e.g. if you are using oCIS behind reverse proxy).
 
 support for ACME Certificates is available via `ocis.useACMEHost = 'your.host.name';`
 
@@ -108,8 +108,8 @@ Configuration in (`services.ocis.environment`)[mod-env] overrides those from
 [`services.ocis.environmentFile`][mod-envFile] and will have highest
 precedence
 
-the `services.ocis.insecure` value will always override any value set since it is passed directly 
-as a CLI argument to the oCIS binary 
+the `services.ocis.insecure` value will always override any value set since it is passed directly
+as a CLI argument to the oCIS binary
 
 [mod-env]: #opt-services.ocis.environment
 [mod-envFile]: #opt-services.ocis.environmentFile
diff --git a/nixos/modules/services/web-apps/ocis.nix b/nixos/modules/services/web-apps/ocis.nix
index c75e566fb2b2..059e4f8f2422 100644
--- a/nixos/modules/services/web-apps/ocis.nix
+++ b/nixos/modules/services/web-apps/ocis.nix
@@ -1,4 +1,9 @@
-{ config, lib, pkgs, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 
 with lib;
 
@@ -6,21 +11,22 @@ let
   cfg = config.services.ocis;
 
   # Generate environment file content only if environment variables are defined
-  envFile = if cfg.environment != null then
-    pkgs.writeText "ocis.env" (concatStringsSep "\n"
-      (mapAttrsToList (name: value: "${name}=${toString value}")
-        cfg.environment))
-  else
-    null;
+  envFile =
+    if cfg.environment != null then
+      pkgs.writeText "ocis.env" (
+        concatStringsSep "\n" (mapAttrsToList (name: value: "${name}=${toString value}") cfg.environment)
+      )
+    else
+      null;
 
   # Setup script that runs once after package installation
   setupScript = pkgs.writeShellScript "ocis-setup" ''
     set -euo pipefail
 
     echo "Setting up ocis..."
-    # doesnt run if the config file has already been initialized 
-    if [[ -f "${cfg.stateDir}/config/ocis.yaml" ]]; then
-      echo "Config file ${cfg.stateDir}/config/ocis.yaml already exists, skipping setup"
+    # doesnt run if the config file has already been initialized
+    if [[ -f "${cfg.configDir}/ocis.yaml" ]]; then
+      echo "Config file ${cfg.configDir}/ocis.yaml already exists, skipping setup"
       exit 0
     fi
 
@@ -38,9 +44,7 @@ let
       export PROXY_TRANSPORT_TLS_CERT="${
         config.security.acme.certs.${cfg.useACMEHost}.directory
       }/fullchain.pem"
-      export PROXY_TRANSPORT_TLS_KEY="${
-        config.security.acme.certs.${cfg.useACMEHost}.directory
-      }/key.pem"
+      export PROXY_TRANSPORT_TLS_KEY="${config.security.acme.certs.${cfg.useACMEHost}.directory}/key.pem"
     ''}
 
     # Source user environment variables if provided
@@ -62,14 +66,13 @@ let
     ''}
 
     # Run the ocis binary with environment variables
-    ${cfg.package}/bin/ocis init --insecure ${
-      if cfg.insecure then "true" else "false"
-    }
+    ${cfg.package}/bin/ocis init --insecure ${if cfg.insecure then "true" else "false"}
 
     echo "ocis setup completed successfully"
   '';
 
-in {
+in
+{
   options.services.ocis = {
     enable = mkEnableOption "ocis service";
 
@@ -125,7 +128,7 @@ in {
       description = ''
         Environment variables to pass to the ocis service.
         These will be written to an environment file and sourced by the service.
-        Do not include secrets or sensitive values here - use environmentFile instead.     
+        Do not include secrets or sensitive values here - use environmentFile instead.
           {
             CS3_ALLOW_INSECURE = "true";
             GATEWAY_STORAGE_USERS_MOUNT_ID = "123";
@@ -200,7 +203,7 @@ in {
 
     configDir = mkOption {
       type = types.nullOr types.path;
-      default = "${cfg.stateDir}/config";
+      default = "/etc/ocis/config";
       description = ''
         Directory where ocis configuration files are stored.
         If specified, will be set as OCIS_CONFIG_DIR environment variable.
@@ -211,12 +214,12 @@ in {
 
   config = mkIf cfg.enable {
     # Ensure ACME certificates are available if useACMEHost is set
-    assertions = [{
-      assertion = cfg.useACMEHost == null || config.security.acme.certs
-        ? ${cfg.useACMEHost};
-      message =
-        "ACME certificate for host '${cfg.useACMEHost}' is not configured.";
-    }];
+    assertions = [
+      {
+        assertion = cfg.useACMEHost == null || config.security.acme.certs ? ${cfg.useACMEHost};
+        message = "ACME certificate for host '${cfg.useACMEHost}' is not configured.";
+      }
+    ];
 
     # Create user and group
     users.users.${cfg.user} = {
@@ -225,26 +228,27 @@ in {
       home = cfg.stateDir;
       createHome = true;
       description = "ocis service user";
-      extraGroups = optional (cfg.useACMEHost != null)
-        config.security.acme.certs.${cfg.useACMEHost}.group;
+      extraGroups = optional (
+        cfg.useACMEHost != null
+      ) config.security.acme.certs.${cfg.useACMEHost}.group;
     };
 
     users.groups.${cfg.group} = { };
 
     # Create necessary directories
-    systemd.tmpfiles.rules =
-      [ "d '${cfg.stateDir}' 0750 ${cfg.user} ${cfg.group} - -" ]
-      ++ optional (cfg.configDir != null)
-      "d '${cfg.configDir}' 0750 ${cfg.user} ${cfg.group} - -";
+    systemd.tmpfiles.rules = [
+      "d '${cfg.stateDir}' 0750 ${cfg.user} ${cfg.group} - -"
+      "d '${cfg.configDir}' 0750 ${cfg.user} ${cfg.group} - -"
+    ];
 
     # Setup service that runs once
     systemd.services.ocis-setup = {
       description = "ocis Initial Setup";
       wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ]
-        ++ optional (cfg.useACMEHost != null) "acme-${cfg.useACMEHost}.service";
-      wants =
-        optional (cfg.useACMEHost != null) "acme-${cfg.useACMEHost}.service";
+      after = [
+        "network.target"
+      ] ++ optional (cfg.useACMEHost != null) "acme-${cfg.useACMEHost}.service";
+      wants = optional (cfg.useACMEHost != null) "acme-${cfg.useACMEHost}.service";
 
       serviceConfig = {
         Type = "oneshot";
@@ -259,8 +263,7 @@ in {
         PrivateTmp = true;
         ProtectHome = true;
         ProtectSystem = "strict";
-        ReadWritePaths = [ cfg.stateDir ]
-          ++ optional (cfg.configDir != null) cfg.configDir;
+        ReadWritePaths = [ cfg.stateDir ] ++ optional (cfg.configDir != null) cfg.configDir;
       };
     };
 
@@ -268,10 +271,13 @@ in {
     systemd.services.ocis = {
       description = "ocis Server";
       wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" "ocis-setup.service" ]
-        ++ optional (cfg.useACMEHost != null) "acme-${cfg.useACMEHost}.service";
-      wants = [ "ocis-setup.service" ]
-        ++ optional (cfg.useACMEHost != null) "acme-${cfg.useACMEHost}.service";
+      after = [
+        "network.target"
+        "ocis-setup.service"
+      ] ++ optional (cfg.useACMEHost != null) "acme-${cfg.useACMEHost}.service";
+      wants = [
+        "ocis-setup.service"
+      ] ++ optional (cfg.useACMEHost != null) "acme-${cfg.useACMEHost}.service";
       requires = [ "ocis-setup.service" ];
 
       serviceConfig = {
@@ -281,22 +287,20 @@ in {
         WorkingDirectory = cfg.stateDir;
 
         # Set built-in environment variables directly
-        Environment = [
-          "OCIS_URL=${cfg.url}"
-          "PROXY_HTTP_ADDR=${cfg.address}:${toString cfg.port}"
-        ] ++ optional (cfg.configDir != null)
-          [ "OCIS_CONFIG_DIR=${cfg.configDir}" ]
+        Environment =
+          [
+            "OCIS_URL=${cfg.url}"
+            "PROXY_HTTP_ADDR=${cfg.address}:${toString cfg.port}"
+          ]
+          ++ optional (cfg.configDir != null) [ "OCIS_CONFIG_DIR=${cfg.configDir}" ]
           ++ optional (cfg.useACMEHost != null) [
-            "PROXY_TRANSPORT_TLS_CERT=${
-              config.security.acme.certs.${cfg.useACMEHost}.directory
-            }/fullchain.pem"
-            "PROXY_TRANSPORT_TLS_KEY=${
-              config.security.acme.certs.${cfg.useACMEHost}.directory
-            }/key.pem"
+            "PROXY_TRANSPORT_TLS_CERT=${config.security.acme.certs.${cfg.useACMEHost}.directory}/fullchain.pem"
+            "PROXY_TRANSPORT_TLS_KEY=${config.security.acme.certs.${cfg.useACMEHost}.directory}/key.pem"
           ];
 
         # Load user-defined environment files
-        EnvironmentFile = optional (envFile != null) envFile
+        EnvironmentFile =
+          optional (envFile != null) envFile
           ++ optional (cfg.environmentFile != null) cfg.environmentFile;
 
         ExecStart = "${cfg.package}/bin/ocis server";
@@ -308,8 +312,7 @@ in {
         PrivateTmp = true;
         ProtectHome = true;
         ProtectSystem = "strict";
-        ReadWritePaths = [ cfg.stateDir ]
-          ++ optional (cfg.configDir != null) cfg.configDir;
+        ReadWritePaths = [ cfg.stateDir ] ++ optional (cfg.configDir != null) cfg.configDir;
 
         # Additional hardening
         ProtectKernelTunables = true;
@@ -323,6 +326,10 @@ in {
     };
 
   };
-  meta.maintainers = with lib.maintainers; [ bhankas danth ramblurr ];
+  meta.maintainers = with lib.maintainers; [
+    bhankas
+    danth
+    ramblurr
+  ];
 
 }
