From: "rowan amber-jones" <roarch@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] format
Date: Tue, 15 Apr 2025 13:49:39 +0000
Message-ID: <398871.patch.99a90381d284@nixpkgs.nixlore.dev>
In-Reply-To: <398871@nixpkgs.nixlore.dev>
References: <398871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398871/commits/99a90381d284e9e44df5e22a034f4518616b178b
X-GitHub-Login: mushrowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/restic.nix | 323 +++++++++++------------
 1 file changed, 161 insertions(+), 162 deletions(-)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index 9debf553a63f..ceb7789f8861 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -4,18 +4,21 @@
   pkgs,
   utils,
   ...
-}: let
+}:
+let
   # Type for a valid systemd unit option. Needed for correctly passing "timerConfig" to "systemd.timers"
   inherit (utils.systemdUtils.unitOptions) unitOption;
   inherit (config.services.restic) backups;
-in {
+in
+{
   options.services.restic.backups = lib.mkOption {
     description = ''
       Periodic backups to create with Restic.
     '';
     type = lib.types.attrsOf (
       lib.types.submodule (
-        {name, ...}: {
+        { name, ... }:
+        {
           options = {
             passwordFile = lib.mkOption {
               type = lib.types.str;
@@ -35,7 +38,8 @@ in {
             };
 
             rcloneOptions = lib.mkOption {
-              type = with lib.types;
+              type =
+                with lib.types;
                 nullOr (
                   attrsOf (oneOf [
                     str
@@ -58,7 +62,8 @@ in {
             };
 
             rcloneConfig = lib.mkOption {
-              type = with lib.types;
+              type =
+                with lib.types;
                 nullOr (
                   attrsOf (oneOf [
                     str
@@ -129,7 +134,7 @@ in {
               # This is nullable for legacy reasons only. We should consider making it a pure listOf
               # after some time has passed since this comment was added.
               type = lib.types.nullOr (lib.types.listOf lib.types.str);
-              default = [];
+              default = [ ];
               description = ''
                 Which paths to backup, in addition to ones specified via
                 `dynamicFilesFrom`.  If null or an empty array and
@@ -144,7 +149,7 @@ in {
 
             command = lib.mkOption {
               type = lib.types.listOf lib.types.str;
-              default = [];
+              default = [ ];
               description = ''
                 Command to pass to --stdin-from-command. If null or an empty array, and `paths`/`dynamicFilesFrom`
                 are also null, no backup command will be run.
@@ -157,7 +162,7 @@ in {
 
             exclude = lib.mkOption {
               type = lib.types.listOf lib.types.str;
-              default = [];
+              default = [ ];
               description = ''
                 Patterns to exclude when backing up. See
                 https://restic.readthedocs.io/en/latest/040_backup.html#excluding-files for
@@ -199,7 +204,7 @@ in {
 
             extraBackupArgs = lib.mkOption {
               type = lib.types.listOf lib.types.str;
-              default = [];
+              default = [ ];
               description = ''
                 Extra arguments passed to restic backup.
               '';
@@ -211,7 +216,7 @@ in {
 
             extraOptions = lib.mkOption {
               type = lib.types.listOf lib.types.str;
-              default = [];
+              default = [ ];
               description = ''
                 Extra extended options to be passed to the restic --option flag.
               '';
@@ -230,7 +235,7 @@ in {
 
             pruneOpts = lib.mkOption {
               type = lib.types.listOf lib.types.str;
-              default = [];
+              default = [ ];
               description = ''
                 A list of options (--keep-\* et al.) for 'restic forget
                 --prune', to automatically prune old snapshots.  The
@@ -255,7 +260,7 @@ in {
 
             checkOpts = lib.mkOption {
               type = lib.types.listOf lib.types.str;
-              default = [];
+              default = [ ];
               description = ''
                 A list of options for 'restic check'.
               '';
@@ -291,7 +296,7 @@ in {
               '';
             };
 
-            package = lib.mkPackageOption pkgs "restic" {};
+            package = lib.mkPackageOption pkgs "restic" { };
 
             createWrapper = lib.mkOption {
               type = lib.types.bool;
@@ -315,17 +320,17 @@ in {
         }
       )
     );
-    default = {};
+    default = { };
     example = {
       localbackup = {
-        paths = ["/home"];
-        exclude = ["/home/*/.cache"];
+        paths = [ "/home" ];
+        exclude = [ "/home/*/.cache" ];
         repository = "/mnt/backup-hdd";
         passwordFile = "/etc/nixos/secrets/restic-password";
         initialize = true;
       };
       remotebackup = {
-        paths = ["/home"];
+        paths = [ "/home" ];
         repository = "sftp:backup@host:/backups/home";
         passwordFile = "/etc/nixos/secrets/restic-password";
         extraOptions = [
@@ -342,7 +347,7 @@ in {
           "-u postgres"
           "\${pkgs.postgresql}/bin/pg_dumpall"
         ];
-        extraBackupArgs = ["--tag database"];
+        extraBackupArgs = [ "--tag database" ];
         repository = "s3:example.com/mybucket";
         passwordFile = "/etc/nixos/secrets/restic-password";
         environmentFile = "/etc/nixos/secrets/restic-environment";
@@ -359,171 +364,165 @@ in {
   config = {
     assertions = [
       {
-        assertion = lib.all (backup: with backup; (repository == null) != (repositoryFile == null)) (lib.attrValues backups);
+        assertion = lib.all (backup: with backup; (repository == null) != (repositoryFile == null)) (
+          lib.attrValues backups
+        );
         message = "services.restic.backups.<name>: exactly one of repository or repositoryFile should be set";
       }
       {
-        assertion = let
-          fileBackup = b: (b.paths != null && b.paths != []) || (b.dynamicFilesFrom != null && b.dynamicFilesFrom != []);
-          commandBackup = b: (b.command != []);
-        in
-          !lib.any (backup: (fileBackup backup && commandBackup backup))
-          (lib.attrValues backups);
+        assertion =
+          let
+            fileBackup =
+              b: (b.paths != null && b.paths != [ ]) || (b.dynamicFilesFrom != null && b.dynamicFilesFrom != [ ]);
+            commandBackup = b: (b.command != [ ]);
+          in
+          !lib.any (backup: (fileBackup backup && commandBackup backup)) (lib.attrValues backups);
         message = "services.restic.backups.<name>: command is mutually exclusive with paths and dynamicFilesFrom";
       }
     ];
-    systemd.services =
-      lib.mapAttrs' (
-        name: backup: let
-          extraOptions = lib.concatMapStrings (arg: " -o ${arg}") backup.extraOptions;
-          inhibitCmd = lib.concatStringsSep " " [
-            "${pkgs.systemd}/bin/systemd-inhibit"
-            "--mode='block'"
-            "--who='restic'"
-            "--what='sleep'"
-            "--why=${lib.escapeShellArg "Scheduled backup ${name}"} "
-          ];
-          resticCmd = "${lib.optionalString backup.inhibitsSleep inhibitCmd}${lib.getExe backup.package}${extraOptions}";
-          excludeFlags = lib.optional (
-            backup.exclude != []
-          ) "--exclude-file=${pkgs.writeText "exclude-patterns" (lib.concatStringsSep "\n" backup.exclude)}";
-          filesFromTmpFile = "/run/restic-backups-${name}/includes";
-          fileBackup = (backup.dynamicFilesFrom != null) || (backup.paths != null && backup.paths != []);
-          commandBackup = backup.command != [];
-          doBackup = fileBackup || commandBackup;
-          pruneCmd = lib.optionals (builtins.length backup.pruneOpts > 0) [
-            (resticCmd + " unlock")
-            (resticCmd + " forget --prune " + (lib.concatStringsSep " " backup.pruneOpts))
-          ];
-          checkCmd = lib.optionals backup.runCheck [
-            (resticCmd + " check " + (lib.concatStringsSep " " backup.checkOpts))
-          ];
-          # Helper functions for rclone remotes
-          rcloneRemoteName = builtins.elemAt (lib.splitString ":" backup.repository) 1;
-          rcloneAttrToOpt = v: "RCLONE_" + lib.toUpper (builtins.replaceStrings ["-"] ["_"] v);
-          rcloneAttrToConf = v: "RCLONE_CONFIG_" + lib.toUpper (rcloneRemoteName + "_" + v);
-          toRcloneVal = v:
-            if lib.isBool v
-            then lib.boolToString v
-            else v;
-        in
-          lib.nameValuePair "restic-backups-${name}" (
+    systemd.services = lib.mapAttrs' (
+      name: backup:
+      let
+        extraOptions = lib.concatMapStrings (arg: " -o ${arg}") backup.extraOptions;
+        inhibitCmd = lib.concatStringsSep " " [
+          "${pkgs.systemd}/bin/systemd-inhibit"
+          "--mode='block'"
+          "--who='restic'"
+          "--what='sleep'"
+          "--why=${lib.escapeShellArg "Scheduled backup ${name}"} "
+        ];
+        resticCmd = "${lib.optionalString backup.inhibitsSleep inhibitCmd}${lib.getExe backup.package}${extraOptions}";
+        excludeFlags = lib.optional (
+          backup.exclude != [ ]
+        ) "--exclude-file=${pkgs.writeText "exclude-patterns" (lib.concatStringsSep "\n" backup.exclude)}";
+        filesFromTmpFile = "/run/restic-backups-${name}/includes";
+        fileBackup = (backup.dynamicFilesFrom != null) || (backup.paths != null && backup.paths != [ ]);
+        commandBackup = backup.command != [ ];
+        doBackup = fileBackup || commandBackup;
+        pruneCmd = lib.optionals (builtins.length backup.pruneOpts > 0) [
+          (resticCmd + " unlock")
+          (resticCmd + " forget --prune " + (lib.concatStringsSep " " backup.pruneOpts))
+        ];
+        checkCmd = lib.optionals backup.runCheck [
+          (resticCmd + " check " + (lib.concatStringsSep " " backup.checkOpts))
+        ];
+        # Helper functions for rclone remotes
+        rcloneRemoteName = builtins.elemAt (lib.splitString ":" backup.repository) 1;
+        rcloneAttrToOpt = v: "RCLONE_" + lib.toUpper (builtins.replaceStrings [ "-" ] [ "_" ] v);
+        rcloneAttrToConf = v: "RCLONE_CONFIG_" + lib.toUpper (rcloneRemoteName + "_" + v);
+        toRcloneVal = v: if lib.isBool v then lib.boolToString v else v;
+      in
+      lib.nameValuePair "restic-backups-${name}" (
+        {
+          environment =
             {
-              environment =
-                {
-                  # not %C, because that wouldn't work in the wrapper script
-                  RESTIC_CACHE_DIR = "/var/cache/restic-backups-${name}";
-                  RESTIC_PASSWORD_FILE = backup.passwordFile;
-                  RESTIC_REPOSITORY = backup.repository;
-                  RESTIC_REPOSITORY_FILE = backup.repositoryFile;
-                }
-                // lib.optionalAttrs (backup.rcloneOptions != null) (
-                  lib.mapAttrs' (
-                    name: value: lib.nameValuePair (rcloneAttrToOpt name) (toRcloneVal value)
-                  )
-                  backup.rcloneOptions
-                )
-                // lib.optionalAttrs (backup.rcloneConfigFile != null) {
-                  RCLONE_CONFIG = backup.rcloneConfigFile;
-                }
-                // lib.optionalAttrs (backup.rcloneConfig != null) (
-                  lib.mapAttrs' (
-                    name: value: lib.nameValuePair (rcloneAttrToConf name) (toRcloneVal value)
-                  )
-                  backup.rcloneConfig
-                )
-                // lib.optionalAttrs (backup.progressFps != null) {
-                  RESTIC_PROGRESS_FPS = toString backup.progressFps;
-                };
-              path = [config.programs.ssh.package];
-              restartIfChanged = false;
-              wants = ["network-online.target"];
-              after = ["network-online.target"];
-              serviceConfig =
-                {
-                  Type = "oneshot";
-                  ExecStart =
-                    lib.optionals doBackup [
-                      "${resticCmd} backup ${
-                        lib.concatStringsSep " " (
-                          backup.extraBackupArgs
-                          ++ lib.optionals fileBackup (
-                            excludeFlags ++ ["--files-from=${filesFromTmpFile}"]
-                          )
-                          ++ lib.optionals commandBackup (
-                            ["--stdin-from-command=true --"] ++ backup.command
-                          )
-                        )
-                      }"
-                    ]
-                    ++ pruneCmd
-                    ++ checkCmd;
-                  User = backup.user;
-                  RuntimeDirectory = "restic-backups-${name}";
-                  CacheDirectory = "restic-backups-${name}";
-                  CacheDirectoryMode = "0700";
-                  PrivateTmp = true;
-                }
-                // lib.optionalAttrs (backup.environmentFile != null) {
-                  EnvironmentFile = backup.environmentFile;
-                };
+              # not %C, because that wouldn't work in the wrapper script
+              RESTIC_CACHE_DIR = "/var/cache/restic-backups-${name}";
+              RESTIC_PASSWORD_FILE = backup.passwordFile;
+              RESTIC_REPOSITORY = backup.repository;
+              RESTIC_REPOSITORY_FILE = backup.repositoryFile;
             }
-            // lib.optionalAttrs (backup.initialize || doBackup || backup.backupPrepareCommand != null) {
-              preStart = ''
-                ${lib.optionalString (backup.backupPrepareCommand != null) ''
-                  ${pkgs.writeScript "backupPrepareCommand" backup.backupPrepareCommand}
-                ''}
-                ${lib.optionalString backup.initialize ''
-                  ${resticCmd} cat config > /dev/null || ${resticCmd} init
-                ''}
-                ${lib.optionalString (backup.paths != null && backup.paths != []) ''
-                  cat ${pkgs.writeText "staticPaths" (lib.concatLines backup.paths)} >> ${filesFromTmpFile}
-                ''}
-                ${lib.optionalString (backup.dynamicFilesFrom != null && backup.dynamicFilesFrom != []) ''
-                  ${pkgs.writeScript "dynamicFilesFromScript" backup.dynamicFilesFrom} >> ${filesFromTmpFile}
-                ''}
-              '';
+            // lib.optionalAttrs (backup.rcloneOptions != null) (
+              lib.mapAttrs' (
+                name: value: lib.nameValuePair (rcloneAttrToOpt name) (toRcloneVal value)
+              ) backup.rcloneOptions
+            )
+            // lib.optionalAttrs (backup.rcloneConfigFile != null) {
+              RCLONE_CONFIG = backup.rcloneConfigFile;
             }
-            // lib.optionalAttrs (doBackup || backup.backupCleanupCommand != null) {
-              postStop = ''
-                ${lib.optionalString (backup.backupCleanupCommand != null) ''
-                  ${pkgs.writeScript "backupCleanupCommand" backup.backupCleanupCommand}
-                ''}
-                ${lib.optionalString fileBackup ''
-                  rm ${filesFromTmpFile}
-                ''}
-              '';
+            // lib.optionalAttrs (backup.rcloneConfig != null) (
+              lib.mapAttrs' (
+                name: value: lib.nameValuePair (rcloneAttrToConf name) (toRcloneVal value)
+              ) backup.rcloneConfig
+            )
+            // lib.optionalAttrs (backup.progressFps != null) {
+              RESTIC_PROGRESS_FPS = toString backup.progressFps;
+            };
+          path = [ config.programs.ssh.package ];
+          restartIfChanged = false;
+          wants = [ "network-online.target" ];
+          after = [ "network-online.target" ];
+          serviceConfig =
+            {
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
             }
-          )
+            // lib.optionalAttrs (backup.environmentFile != null) {
+              EnvironmentFile = backup.environmentFile;
+            };
+        }
+        // lib.optionalAttrs (backup.initialize || doBackup || backup.backupPrepareCommand != null) {
+          preStart = ''
+            ${lib.optionalString (backup.backupPrepareCommand != null) ''
+              ${pkgs.writeScript "backupPrepareCommand" backup.backupPrepareCommand}
+            ''}
+            ${lib.optionalString backup.initialize ''
+              ${resticCmd} cat config > /dev/null || ${resticCmd} init
+            ''}
+            ${lib.optionalString (backup.paths != null && backup.paths != [ ]) ''
+              cat ${pkgs.writeText "staticPaths" (lib.concatLines backup.paths)} >> ${filesFromTmpFile}
+            ''}
+            ${lib.optionalString (backup.dynamicFilesFrom != null && backup.dynamicFilesFrom != [ ]) ''
+              ${pkgs.writeScript "dynamicFilesFromScript" backup.dynamicFilesFrom} >> ${filesFromTmpFile}
+            ''}
+          '';
+        }
+        // lib.optionalAttrs (doBackup || backup.backupCleanupCommand != null) {
+          postStop = ''
+            ${lib.optionalString (backup.backupCleanupCommand != null) ''
+              ${pkgs.writeScript "backupCleanupCommand" backup.backupCleanupCommand}
+            ''}
+            ${lib.optionalString fileBackup ''
+              rm ${filesFromTmpFile}
+            ''}
+          '';
+        }
       )
-      config.services.restic.backups;
+    ) config.services.restic.backups;
     systemd.timers = lib.mapAttrs' (
       name: backup:
-        lib.nameValuePair "restic-backups-${name}" {
-          wantedBy = ["timers.target"];
-          inherit (backup) timerConfig;
-        }
+      lib.nameValuePair "restic-backups-${name}" {
+        wantedBy = [ "timers.target" ];
+        inherit (backup) timerConfig;
+      }
     ) (lib.filterAttrs (_: backup: backup.timerConfig != null) config.services.restic.backups);
 
     # generate wrapper scripts, as described in the createWrapper option
     environment.systemPackages = lib.mapAttrsToList (
-      name: backup: let
+      name: backup:
+      let
         extraOptions = lib.concatMapStrings (arg: " -o ${arg}") backup.extraOptions;
         resticCmd = "${lib.getExe backup.package}${extraOptions}";
       in
-        pkgs.writeShellScriptBin "restic-${name}" ''
-          set -a  # automatically export variables
-          ${lib.optionalString (backup.environmentFile != null) "source ${backup.environmentFile}"}
-          # set same environment variables as the systemd service
-          ${lib.pipe config.systemd.services."restic-backups-${name}".environment [
-            (lib.filterAttrs (n: v: v != null && n != "PATH"))
-            (lib.mapAttrs (_: v: "${v}"))
-            lib.toShellVars
-          ]}
-          PATH=${config.systemd.services."restic-backups-${name}".environment.PATH}:$PATH
+      pkgs.writeShellScriptBin "restic-${name}" ''
+        set -a  # automatically export variables
+        ${lib.optionalString (backup.environmentFile != null) "source ${backup.environmentFile}"}
+        # set same environment variables as the systemd service
+        ${lib.pipe config.systemd.services."restic-backups-${name}".environment [
+          (lib.filterAttrs (n: v: v != null && n != "PATH"))
+          (lib.mapAttrs (_: v: "${v}"))
+          lib.toShellVars
+        ]}
+        PATH=${config.systemd.services."restic-backups-${name}".environment.PATH}:$PATH
 
-          exec ${resticCmd} "$@"
-        ''
+        exec ${resticCmd} "$@"
+      ''
     ) (lib.filterAttrs (_: v: v.createWrapper) config.services.restic.backups);
   };
 }
