From: "rowan amber-jones" <roarch@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] allow --stdin-from-command as a restic flag
Date: Tue, 15 Apr 2025 13:49:33 +0000
Message-ID: <398871.patch.a81a579503b8@nixpkgs.nixlore.dev>
In-Reply-To: <398871@nixpkgs.nixlore.dev>
References: <398871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398871/commits/a81a579503b8a60c51e2bf879b504bf8dbdf704f
X-GitHub-Login: mushrowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/restic.nix | 335 +++++++++++++----------
 1 file changed, 187 insertions(+), 148 deletions(-)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index 69df4f60d8de..c81e9d43b951 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -4,20 +4,18 @@
   pkgs,
   utils,
   ...
-}:
-let
+}: let
   # Type for a valid systemd unit option. Needed for correctly passing "timerConfig" to "systemd.timers"
   inherit (utils.systemdUtils.unitOptions) unitOption;
-in
-{
+  inherit (config.services.restic) backups;
+in {
   options.services.restic.backups = lib.mkOption {
     description = ''
       Periodic backups to create with Restic.
     '';
     type = lib.types.attrsOf (
       lib.types.submodule (
-        { name, ... }:
-        {
+        {name, ...}: {
           options = {
             passwordFile = lib.mkOption {
               type = lib.types.str;
@@ -37,8 +35,7 @@ in
             };
 
             rcloneOptions = lib.mkOption {
-              type =
-                with lib.types;
+              type = with lib.types;
                 nullOr (
                   attrsOf (oneOf [
                     str
@@ -61,8 +58,7 @@ in
             };
 
             rcloneConfig = lib.mkOption {
-              type =
-                with lib.types;
+              type = with lib.types;
                 nullOr (
                   attrsOf (oneOf [
                     str
@@ -133,7 +129,7 @@ in
               # This is nullable for legacy reasons only. We should consider making it a pure listOf
               # after some time has passed since this comment was added.
               type = lib.types.nullOr (lib.types.listOf lib.types.str);
-              default = [ ];
+              default = [];
               description = ''
                 Which paths to backup, in addition to ones specified via
                 `dynamicFilesFrom`.  If null or an empty array and
@@ -146,9 +142,22 @@ in
               ];
             };
 
+            command = lib.mkOption {
+              type = lib.types.listOf lib.types.str;
+              default = [];
+              description = ''
+                Command to pass to --stdin-from-command. If null or an empty array, and `paths`/`dynamicFilesFrom`
+                are also null, no backup command will be run.
+              '';
+              example = [
+                "sudo -u postgres pg_dumpall"
+                "/home/user/backup"
+              ];
+            };
+
             exclude = lib.mkOption {
               type = lib.types.listOf lib.types.str;
-              default = [ ];
+              default = [];
               description = ''
                 Patterns to exclude when backing up. See
                 https://restic.readthedocs.io/en/latest/040_backup.html#excluding-files for
@@ -190,7 +199,7 @@ in
 
             extraBackupArgs = lib.mkOption {
               type = lib.types.listOf lib.types.str;
-              default = [ ];
+              default = [];
               description = ''
                 Extra arguments passed to restic backup.
               '';
@@ -202,7 +211,7 @@ in
 
             extraOptions = lib.mkOption {
               type = lib.types.listOf lib.types.str;
-              default = [ ];
+              default = [];
               description = ''
                 Extra extended options to be passed to the restic --option flag.
               '';
@@ -221,7 +230,7 @@ in
 
             pruneOpts = lib.mkOption {
               type = lib.types.listOf lib.types.str;
-              default = [ ];
+              default = [];
               description = ''
                 A list of options (--keep-\* et al.) for 'restic forget
                 --prune', to automatically prune old snapshots.  The
@@ -238,7 +247,7 @@ in
 
             runCheck = lib.mkOption {
               type = lib.types.bool;
-              default = (builtins.length config.services.restic.backups.${name}.checkOpts > 0);
+              default = builtins.length config.services.restic.backups.${name}.checkOpts > 0;
               defaultText = lib.literalExpression ''builtins.length config.services.backups.${name}.checkOpts > 0'';
               description = "Whether to run the `check` command with the provided `checkOpts` options.";
               example = true;
@@ -246,7 +255,7 @@ in
 
             checkOpts = lib.mkOption {
               type = lib.types.listOf lib.types.str;
-              default = [ ];
+              default = [];
               description = ''
                 A list of options for 'restic check'.
               '';
@@ -282,7 +291,7 @@ in
               '';
             };
 
-            package = lib.mkPackageOption pkgs "restic" { };
+            package = lib.mkPackageOption pkgs "restic" {};
 
             createWrapper = lib.mkOption {
               type = lib.types.bool;
@@ -306,17 +315,17 @@ in
         }
       )
     );
-    default = { };
+    default = {};
     example = {
       localbackup = {
-        paths = [ "/home" ];
-        exclude = [ "/home/*/.cache" ];
+        paths = ["/home"];
+        exclude = ["/home/*/.cache"];
         repository = "/mnt/backup-hdd";
         passwordFile = "/etc/nixos/secrets/restic-password";
         initialize = true;
       };
       remotebackup = {
-        paths = [ "/home" ];
+        paths = ["/home"];
         repository = "sftp:backup@host:/backups/home";
         passwordFile = "/etc/nixos/secrets/restic-password";
         extraOptions = [
@@ -331,147 +340,177 @@ in
   };
 
   config = {
-    assertions = lib.mapAttrsToList (n: v: {
-      assertion = (v.repository == null) != (v.repositoryFile == null);
-      message = "services.restic.backups.${n}: exactly one of repository or repositoryFile should be set";
-    }) config.services.restic.backups;
-    systemd.services = lib.mapAttrs' (
-      name: backup:
-      let
-        extraOptions = lib.concatMapStrings (arg: " -o ${arg}") backup.extraOptions;
-        inhibitCmd = lib.concatStringsSep " " [
-          "${pkgs.systemd}/bin/systemd-inhibit"
-          "--mode='block'"
-          "--who='restic'"
-          "--what='sleep'"
-          "--why=${lib.escapeShellArg "Scheduled backup ${name}"} "
-        ];
-        resticCmd = "${lib.optionalString backup.inhibitsSleep inhibitCmd}${lib.getExe backup.package}${extraOptions}";
-        excludeFlags = lib.optional (
-          backup.exclude != [ ]
-        ) "--exclude-file=${pkgs.writeText "exclude-patterns" (lib.concatStringsSep "\n" backup.exclude)}";
-        filesFromTmpFile = "/run/restic-backups-${name}/includes";
-        doBackup = (backup.dynamicFilesFrom != null) || (backup.paths != null && backup.paths != [ ]);
-        pruneCmd = lib.optionals (builtins.length backup.pruneOpts > 0) [
-          (resticCmd + " unlock")
-          (resticCmd + " forget --prune " + (lib.concatStringsSep " " backup.pruneOpts))
-        ];
-        checkCmd = lib.optionals backup.runCheck [
-          (resticCmd + " check " + (lib.concatStringsSep " " backup.checkOpts))
-        ];
-        # Helper functions for rclone remotes
-        rcloneRemoteName = builtins.elemAt (lib.splitString ":" backup.repository) 1;
-        rcloneAttrToOpt = v: "RCLONE_" + lib.toUpper (builtins.replaceStrings [ "-" ] [ "_" ] v);
-        rcloneAttrToConf = v: "RCLONE_CONFIG_" + lib.toUpper (rcloneRemoteName + "_" + v);
-        toRcloneVal = v: if lib.isBool v then lib.boolToString v else v;
-      in
-      lib.nameValuePair "restic-backups-${name}" (
-        {
-          environment =
+    assertions = [
+      {
+        assertion = lib.all (backup: with backup; (repository == null) != (repositoryFile == null)) (lib.attrValues backups);
+        message = "services.restic.backups.<name>: exactly one of repository or repositoryFile should be set";
+      }
+      {
+        assertion =
+          lib.all (
+            backup:
+            with backup;
+              lib.count [
+                (path
+                  != null
+                  || path != []
+                  || extraBackupArgs != null
+                  || extraBackupArgs != [])
+                (command != [])
+              ]
+              <= 1
+          )
+          (lib.attrValues backups);
+        message = "services.restic.backups.<name>: command is mutually exclusive with path and  or repositoryFile should be set";
+      }
+    ];
+    systemd.services =
+      lib.mapAttrs' (
+        name: backup: let
+          extraOptions = lib.concatMapStrings (arg: " -o ${arg}") backup.extraOptions;
+          stdinFromCommand =
+            if backup.command != []
+            then " --stdin-from-command=true -- ${lib.concatStringsSep " " backup.command}"
+            else "";
+          inhibitCmd = lib.concatStringsSep " " [
+            "${pkgs.systemd}/bin/systemd-inhibit"
+            "--mode='block'"
+            "--who='restic'"
+            "--what='sleep'"
+            "--why=${lib.escapeShellArg "Scheduled backup ${name}"} "
+          ];
+          resticCmd = "${lib.optionalString backup.inhibitsSleep inhibitCmd}${lib.getExe backup.package}${extraOptions}${stdinFromCommand}";
+          excludeFlags = lib.optional (
+            backup.exclude != []
+          ) "--exclude-file=${pkgs.writeText "exclude-patterns" (lib.concatStringsSep "\n" backup.exclude)}";
+          filesFromTmpFile = "/run/restic-backups-${name}/includes";
+          fileBackup = (backup.dynamicFilesFrom != null) || (backup.paths != null && backup.paths != []);
+          doBackup = fileBackup || backup.command != [];
+          pruneCmd = lib.optionals (builtins.length backup.pruneOpts > 0) [
+            (resticCmd + " unlock")
+            (resticCmd + " forget --prune " + (lib.concatStringsSep " " backup.pruneOpts))
+          ];
+          checkCmd = lib.optionals backup.runCheck [
+            (resticCmd + " check " + (lib.concatStringsSep " " backup.checkOpts))
+          ];
+          # Helper functions for rclone remotes
+          rcloneRemoteName = builtins.elemAt (lib.splitString ":" backup.repository) 1;
+          rcloneAttrToOpt = v: "RCLONE_" + lib.toUpper (builtins.replaceStrings ["-"] ["_"] v);
+          rcloneAttrToConf = v: "RCLONE_CONFIG_" + lib.toUpper (rcloneRemoteName + "_" + v);
+          toRcloneVal = v:
+            if lib.isBool v
+            then lib.boolToString v
+            else v;
+        in
+          lib.nameValuePair "restic-backups-${name}" (
             {
-              # not %C, because that wouldn't work in the wrapper script
-              RESTIC_CACHE_DIR = "/var/cache/restic-backups-${name}";
-              RESTIC_PASSWORD_FILE = backup.passwordFile;
-              RESTIC_REPOSITORY = backup.repository;
-              RESTIC_REPOSITORY_FILE = backup.repositoryFile;
+              environment =
+                {
+                  # not %C, because that wouldn't work in the wrapper script
+                  RESTIC_CACHE_DIR = "/var/cache/restic-backups-${name}";
+                  RESTIC_PASSWORD_FILE = backup.passwordFile;
+                  RESTIC_REPOSITORY = backup.repository;
+                  RESTIC_REPOSITORY_FILE = backup.repositoryFile;
+                }
+                // lib.optionalAttrs (backup.rcloneOptions != null) (
+                  lib.mapAttrs' (
+                    name: value: lib.nameValuePair (rcloneAttrToOpt name) (toRcloneVal value)
+                  )
+                  backup.rcloneOptions
+                )
+                // lib.optionalAttrs (backup.rcloneConfigFile != null) {
+                  RCLONE_CONFIG = backup.rcloneConfigFile;
+                }
+                // lib.optionalAttrs (backup.rcloneConfig != null) (
+                  lib.mapAttrs' (
+                    name: value: lib.nameValuePair (rcloneAttrToConf name) (toRcloneVal value)
+                  )
+                  backup.rcloneConfig
+                )
+                // lib.optionalAttrs (backup.progressFps != null) {
+                  RESTIC_PROGRESS_FPS = toString backup.progressFps;
+                };
+              path = [config.programs.ssh.package];
+              restartIfChanged = false;
+              wants = ["network-online.target"];
+              after = ["network-online.target"];
+              serviceConfig =
+                {
+                  Type = "oneshot";
+                  ExecStart =
+                    (lib.optionals doBackup [
+                      "${resticCmd} backup ${
+                        lib.concatStringsSep " " (backup.extraBackupArgs ++ excludeFlags)
+                      } --files-from=${filesFromTmpFile}"
+                    ])
+                    ++ pruneCmd
+                    ++ checkCmd;
+                  User = backup.user;
+                  RuntimeDirectory = "restic-backups-${name}";
+                  CacheDirectory = "restic-backups-${name}";
+                  CacheDirectoryMode = "0700";
+                  PrivateTmp = true;
+                }
+                // lib.optionalAttrs (backup.environmentFile != null) {
+                  EnvironmentFile = backup.environmentFile;
+                };
             }
-            // lib.optionalAttrs (backup.rcloneOptions != null) (
-              lib.mapAttrs' (
-                name: value: lib.nameValuePair (rcloneAttrToOpt name) (toRcloneVal value)
-              ) backup.rcloneOptions
-            )
-            // lib.optionalAttrs (backup.rcloneConfigFile != null) {
-              RCLONE_CONFIG = backup.rcloneConfigFile;
+            // lib.optionalAttrs (backup.initialize || doBackup || backup.backupPrepareCommand != null) {
+              preStart = ''
+                ${lib.optionalString (backup.backupPrepareCommand != null) ''
+                  ${pkgs.writeScript "backupPrepareCommand" backup.backupPrepareCommand}
+                ''}
+                ${lib.optionalString (backup.initialize) ''
+                  ${resticCmd} cat config > /dev/null || ${resticCmd} init
+                ''}
+                ${lib.optionalString (backup.paths != null && backup.paths != []) ''
+                  cat ${pkgs.writeText "staticPaths" (lib.concatLines backup.paths)} >> ${filesFromTmpFile}
+                ''}
+                ${lib.optionalString (backup.dynamicFilesFrom != null) ''
+                  ${pkgs.writeScript "dynamicFilesFromScript" backup.dynamicFilesFrom} >> ${filesFromTmpFile}
+                ''}
+              '';
             }
-            // lib.optionalAttrs (backup.rcloneConfig != null) (
-              lib.mapAttrs' (
-                name: value: lib.nameValuePair (rcloneAttrToConf name) (toRcloneVal value)
-              ) backup.rcloneConfig
-            )
-            // lib.optionalAttrs (backup.progressFps != null) {
-              RESTIC_PROGRESS_FPS = toString backup.progressFps;
-            };
-          path = [ config.programs.ssh.package ];
-          restartIfChanged = false;
-          wants = [ "network-online.target" ];
-          after = [ "network-online.target" ];
-          serviceConfig =
-            {
-              Type = "oneshot";
-              ExecStart =
-                (lib.optionals doBackup [
-                  "${resticCmd} backup ${
-                    lib.concatStringsSep " " (backup.extraBackupArgs ++ excludeFlags)
-                  } --files-from=${filesFromTmpFile}"
-                ])
-                ++ pruneCmd
-                ++ checkCmd;
-              User = backup.user;
-              RuntimeDirectory = "restic-backups-${name}";
-              CacheDirectory = "restic-backups-${name}";
-              CacheDirectoryMode = "0700";
-              PrivateTmp = true;
+            // lib.optionalAttrs (doBackup || backup.backupCleanupCommand != null) {
+              postStop = ''
+                ${lib.optionalString (backup.backupCleanupCommand != null) ''
+                  ${pkgs.writeScript "backupCleanupCommand" backup.backupCleanupCommand}
+                ''}
+                ${lib.optionalString doBackup ''
+                  rm ${filesFromTmpFile}
+                ''}
+              '';
             }
-            // lib.optionalAttrs (backup.environmentFile != null) {
-              EnvironmentFile = backup.environmentFile;
-            };
-        }
-        // lib.optionalAttrs (backup.initialize || doBackup || backup.backupPrepareCommand != null) {
-          preStart = ''
-            ${lib.optionalString (backup.backupPrepareCommand != null) ''
-              ${pkgs.writeScript "backupPrepareCommand" backup.backupPrepareCommand}
-            ''}
-            ${lib.optionalString (backup.initialize) ''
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
-            ${lib.optionalString doBackup ''
-              rm ${filesFromTmpFile}
-            ''}
-          '';
-        }
+          )
       )
-    ) config.services.restic.backups;
+      config.services.restic.backups;
     systemd.timers = lib.mapAttrs' (
       name: backup:
-      lib.nameValuePair "restic-backups-${name}" {
-        wantedBy = [ "timers.target" ];
-        timerConfig = backup.timerConfig;
-      }
+        lib.nameValuePair "restic-backups-${name}" {
+          wantedBy = ["timers.target"];
+          timerConfig = backup.timerConfig;
+        }
     ) (lib.filterAttrs (_: backup: backup.timerConfig != null) config.services.restic.backups);
 
     # generate wrapper scripts, as described in the createWrapper option
     environment.systemPackages = lib.mapAttrsToList (
-      name: backup:
-      let
+      name: backup: let
         extraOptions = lib.concatMapStrings (arg: " -o ${arg}") backup.extraOptions;
         resticCmd = "${lib.getExe backup.package}${extraOptions}";
       in
-      pkgs.writeShellScriptBin "restic-${name}" ''
-        set -a  # automatically export variables
-        ${lib.optionalString (backup.environmentFile != null) "source ${backup.environmentFile}"}
-        # set same environment variables as the systemd service
-        ${lib.pipe config.systemd.services."restic-backups-${name}".environment [
-          (lib.filterAttrs (n: v: v != null && n != "PATH"))
-          (lib.mapAttrs (_: v: "${v}"))
-          (lib.toShellVars)
-        ]}
-        PATH=${config.systemd.services."restic-backups-${name}".environment.PATH}:$PATH
+        pkgs.writeShellScriptBin "restic-${name}" ''
+          set -a  # automatically export variables
+          ${lib.optionalString (backup.environmentFile != null) "source ${backup.environmentFile}"}
+          # set same environment variables as the systemd service
+          ${lib.pipe config.systemd.services."restic-backups-${name}".environment [
+            (lib.filterAttrs (n: v: v != null && n != "PATH"))
+            (lib.mapAttrs (_: v: "${v}"))
+            (lib.toShellVars)
+          ]}
+          PATH=${config.systemd.services."restic-backups-${name}".environment.PATH}:$PATH
 
-        exec ${resticCmd} "$@"
-      ''
+          exec ${resticCmd} "$@"
+        ''
     ) (lib.filterAttrs (_: v: v.createWrapper) config.services.restic.backups);
   };
 }
