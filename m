From: "Maroka-chan" <64618598+Maroka-chan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/prometheus-restic-exporter: add repositoryFile option
Date: Sat, 28 Sep 2024 01:13:45 +0000
Message-ID: <344983.patch.ac80f2cc333c@nixpkgs.nixlore.dev>
In-Reply-To: <344983@nixpkgs.nixlore.dev>
References: <344983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344983/commits/ac80f2cc333c8c8a73289199d0c21959a9d880b7
X-GitHub-Login: Maroka-chan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit makes it possible to keep the backup repository for restic
secret by using a file outside the nix store. The restic module has an
equivalent option `services.restic.backups.<name>.repositoryFile`, which
is rendered pointless when using the cleartext `repository` option for
this exporter.
---
 .../prometheus/exporters/restic.nix           | 23 ++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/restic.nix b/nixos/modules/services/monitoring/prometheus/exporters/restic.nix
index ef44803ba053..2eeb76f6f12b 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/restic.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/restic.nix
@@ -10,6 +10,7 @@ let
     mapAttrs'
     splitString
     toUpper
+    optional
     optionalAttrs
     nameValuePair
     ;
@@ -18,13 +19,22 @@ in
   port = 9753;
   extraOpts = {
     repository = mkOption {
-      type = types.str;
+      type = with lib.types; nullOr str;
+      default = null;
       description = ''
         URI pointing to the repository to monitor.
       '';
       example = "sftp:backup@192.168.1.100:/backups/example";
     };
 
+    repositoryFile = mkOption {
+      type = with lib.types; nullOr path;
+      default = null;
+      description = ''
+        Path to the file containing the URI for the repository to monitor.
+      '';
+    };
+
     passwordFile = mkOption {
       type = types.path;
       description = ''
@@ -103,13 +113,21 @@ in
 
   serviceOpts = {
     script = ''
+      export RESTIC_REPOSITORY=${
+        if cfg.repositoryFile != null
+        then "$(cat $CREDENTIALS_DIRECTORY/RESTIC_REPOSITORY)"
+        else "${cfg.repository}"
+      }
       export RESTIC_PASSWORD_FILE=$CREDENTIALS_DIRECTORY/RESTIC_PASSWORD_FILE
       ${pkgs.prometheus-restic-exporter}/bin/restic-exporter.py \
         ${concatStringsSep " \\\n  " cfg.extraFlags}
     '';
     serviceConfig = {
       EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
-      LoadCredential = [ "RESTIC_PASSWORD_FILE:${cfg.passwordFile}" ];
+      LoadCredential =
+        [ "RESTIC_PASSWORD_FILE:${cfg.passwordFile}" ]
+        ++ optional (cfg.repositoryFile != null)
+          [ "RESTIC_REPOSITORY:${cfg.repositoryFile}" ];
     };
     environment =
       let
@@ -119,7 +137,6 @@ in
         toRcloneVal = v: if lib.isBool v then lib.boolToString v else v;
       in
       {
-        RESTIC_REPOSITORY = cfg.repository;
         LISTEN_ADDRESS = cfg.listenAddress;
         LISTEN_PORT = toString cfg.port;
         REFRESH_INTERVAL = toString cfg.refreshInterval;
