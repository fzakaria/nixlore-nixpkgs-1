From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] restic: add unitConfig option
Date: Thu, 26 Dec 2024 02:18:45 +0000
Message-ID: <368234.patch.21fb5a168039@nixpkgs.nixlore.dev>
In-Reply-To: <368234@nixpkgs.nixlore.dev>
References: <368234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368234/commits/21fb5a168039e7dc2867915ce08b1a0f78416c6b
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #367359

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/services/backup/restic.nix | 169 ++++++++++++-----------
 nixos/tests/restic.nix                   |  16 +++
 2 files changed, 108 insertions(+), 77 deletions(-)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index b7d6424fe424..9bcff301abef 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -177,6 +177,17 @@ in
               ];
             };
 
+            unitConfig = lib.mkOption {
+              type = lib.types.attrsOf unitOption;
+              default = { };
+              description = ''
+                Configuration for the systemd unit.
+              '';
+              example = {
+                OnFailure = "notify-restic-failure.service";
+              };
+            };
+
             timerConfig = lib.mkOption {
               type = lib.types.nullOr (lib.types.attrsOf unitOption);
               default = {
@@ -420,85 +431,89 @@ in
         toRcloneVal = v: if lib.isBool v then lib.boolToString v else v;
       in
       lib.nameValuePair "restic-backups-${name}" (
-        {
-          environment = {
-            # not %C, because that wouldn't work in the wrapper script
-            RESTIC_CACHE_DIR = "/var/cache/restic-backups-${name}";
-            RESTIC_PASSWORD_FILE = backup.passwordFile;
-            RESTIC_REPOSITORY = backup.repository;
-            RESTIC_REPOSITORY_FILE = backup.repositoryFile;
-          }
-          // lib.optionalAttrs (backup.rcloneOptions != null) (
-            lib.mapAttrs' (
-              name: value: lib.nameValuePair (rcloneAttrToOpt name) (toRcloneVal value)
-            ) backup.rcloneOptions
-          )
-          // lib.optionalAttrs (backup.rcloneConfigFile != null) {
-            RCLONE_CONFIG = backup.rcloneConfigFile;
-          }
-          // lib.optionalAttrs (backup.rcloneConfig != null) (
-            lib.mapAttrs' (
-              name: value: lib.nameValuePair (rcloneAttrToConf name) (toRcloneVal value)
-            ) backup.rcloneConfig
-          )
-          // lib.optionalAttrs (backup.progressFps != null) {
-            RESTIC_PROGRESS_FPS = toString backup.progressFps;
-          };
-          path = [ config.programs.ssh.package ];
-          restartIfChanged = false;
-          wants = [ "network-online.target" ];
-          after = [ "network-online.target" ];
-          serviceConfig = {
-            Type = "oneshot";
-            ExecStart =
-              lib.optionals doBackup [
-                "${resticCmd} backup ${
-                  lib.concatStringsSep " " (
-                    backup.extraBackupArgs
-                    ++ lib.optionals fileBackup (excludeFlags ++ [ "--files-from=${filesFromTmpFile}" ])
-                    ++ lib.optionals commandBackup ([ "--stdin-from-command=true --" ] ++ backup.command)
-                  )
-                }"
-              ]
-              ++ pruneCmd
-              ++ checkCmd;
-            User = backup.user;
-            RuntimeDirectory = "restic-backups-${name}";
-            CacheDirectory = "restic-backups-${name}";
-            CacheDirectoryMode = "0700";
-            PrivateTmp = true;
+        lib.mkMerge [
+          {
+            environment = {
+              # not %C, because that wouldn't work in the wrapper script
+              RESTIC_CACHE_DIR = "/var/cache/restic-backups-${name}";
+              RESTIC_PASSWORD_FILE = backup.passwordFile;
+              RESTIC_REPOSITORY = backup.repository;
+              RESTIC_REPOSITORY_FILE = backup.repositoryFile;
+            }
+            // lib.optionalAttrs (backup.rcloneOptions != null) (
+              lib.mapAttrs' (
+                name: value: lib.nameValuePair (rcloneAttrToOpt name) (toRcloneVal value)
+              ) backup.rcloneOptions
+            )
+            // lib.optionalAttrs (backup.rcloneConfigFile != null) {
+              RCLONE_CONFIG = backup.rcloneConfigFile;
+            }
+            // lib.optionalAttrs (backup.rcloneConfig != null) (
+              lib.mapAttrs' (
+                name: value: lib.nameValuePair (rcloneAttrToConf name) (toRcloneVal value)
+              ) backup.rcloneConfig
+            )
+            // lib.optionalAttrs (backup.progressFps != null) {
+              RESTIC_PROGRESS_FPS = toString backup.progressFps;
+            };
+            path = [ config.programs.ssh.package ];
+            restartIfChanged = false;
+            wants = [ "network-online.target" ];
+            after = [ "network-online.target" ];
+            serviceConfig = {
+              Type = "oneshot";
+              ExecStart =
+                lib.optionals doBackup [
+                  "${resticCmd} backup ${
+                    lib.concatStringsSep " " (
+                      backup.extraBackupArgs
+                      ++ lib.optionals fileBackup (excludeFlags ++ [ "--files-from=${filesFromTmpFile}" ])
+                      ++ lib.optionals commandBackup ([ "--stdin-from-command=true --" ] ++ backup.command)
+                    )
+                  }"
+                ]
+                ++ pruneCmd
+                ++ checkCmd;
+              User = backup.user;
+              RuntimeDirectory = "restic-backups-${name}";
+              CacheDirectory = "restic-backups-${name}";
+              CacheDirectoryMode = "0700";
+              PrivateTmp = true;
+            }
+            // lib.optionalAttrs (backup.environmentFile != null) {
+              EnvironmentFile = backup.environmentFile;
+            };
           }
-          // lib.optionalAttrs (backup.environmentFile != null) {
-            EnvironmentFile = backup.environmentFile;
-          };
-        }
-        // lib.optionalAttrs (backup.initialize || doBackup || backup.backupPrepareCommand != null) {
-          preStart = ''
-            ${lib.optionalString (backup.backupPrepareCommand != null) ''
-              ${pkgs.writeScript "backupPrepareCommand" backup.backupPrepareCommand}
-            ''}
-            ${lib.optionalString backup.initialize ''
-              ${resticCmd} cat config > /dev/null || ${resticCmd} init
-            ''}
-            ${lib.optionalString (backup.paths != null && backup.paths != [ ]) ''
-              cat ${pkgs.writeText "staticPaths" (lib.concatLines backup.paths)} >> ${filesFromTmpFile}
-            ''}
-            ${lib.optionalString (backup.dynamicFilesFrom != null) ''
-              ${pkgs.writeScript "dynamicFilesFromScript" backup.dynamicFilesFrom} >> ${filesFromTmpFile}
-            ''}
-          '';
-        }
-        // lib.optionalAttrs (doBackup || backup.backupCleanupCommand != null) {
-          postStop = ''
-            ${lib.optionalString (backup.backupCleanupCommand != null) ''
-              ${pkgs.writeScript "backupCleanupCommand" backup.backupCleanupCommand}
-            ''}
-            ${lib.optionalString fileBackup ''
-              rm -f ${filesFromTmpFile}
-            ''}
-          '';
-        }
+          (lib.mkIf (backup.initialize || doBackup || backup.backupPrepareCommand != null) {
+            preStart = ''
+              ${lib.optionalString (backup.backupPrepareCommand != null) ''
+                ${pkgs.writeScript "backupPrepareCommand" backup.backupPrepareCommand}
+              ''}
+              ${lib.optionalString backup.initialize ''
+                ${resticCmd} cat config > /dev/null || ${resticCmd} init
+              ''}
+              ${lib.optionalString (backup.paths != null && backup.paths != [ ]) ''
+                cat ${pkgs.writeText "staticPaths" (lib.concatLines backup.paths)} >> ${filesFromTmpFile}
+              ''}
+              ${lib.optionalString (backup.dynamicFilesFrom != null) ''
+                ${pkgs.writeScript "dynamicFilesFromScript" backup.dynamicFilesFrom} >> ${filesFromTmpFile}
+              ''}
+            '';
+          })
+          (lib.mkIf (doBackup || backup.backupCleanupCommand != null) {
+            postStop = ''
+              ${lib.optionalString (backup.backupCleanupCommand != null) ''
+                ${pkgs.writeScript "backupCleanupCommand" backup.backupCleanupCommand}
+              ''}
+              ${lib.optionalString fileBackup ''
+                rm -f ${filesFromTmpFile}
+              ''}
+            '';
+          })
+          backup.unitConfig
+        ]
       )
+
     ) config.services.restic.backups;
     systemd.timers = lib.mapAttrs' (
       name: backup:
diff --git a/nixos/tests/restic.nix b/nixos/tests/restic.nix
index 3b3ef6380722..df9cda625a35 100644
--- a/nixos/tests/restic.nix
+++ b/nixos/tests/restic.nix
@@ -199,6 +199,17 @@ in
             pruneOpts = [ "--keep-last 1" ];
             checkOpts = [ "--some-check-option" ];
           };
+          customUnitConfig = {
+            inherit passwordFile paths;
+            repository = remoteRepository;
+            unitConfig = {
+              documentation = [ "custom-unit-config-was-written" ];
+              # confirm that nested attrs also merge
+              serviceConfig = {
+                ExecPreStart = "${pkgs.lib.getExe' pkgs.coreutils "echo"} works";
+              };
+            };
+          };
         };
 
         environment.sessionVariables.RCLONE_CONFIG_LOCAL_TYPE = "local";
@@ -338,6 +349,11 @@ in
         # test that remoteprune brings us back to 1 snapshot in remotebackup
         "systemctl start restic-backups-remoteprune.service",
         'restic-remotebackup snapshots --json | ${pkgs.jq}/bin/jq "length | . == 1"',
+
+        # test that custom unit config is present
+        "systemctl cat restic-backups-customUnitConfig | grep custom-unit-config-was-written",
+        # but its empty serviceConfig did not clobber the defaults
+        "systemctl cat restic-backups-customUnitConfig | grep Type=oneshot"
     )
 
     # test that the inhibit option is working
