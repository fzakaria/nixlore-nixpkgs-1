From: "KFears" <kfearsoff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/restic: refactor for RFC42
Date: Thu, 17 Oct 2024 16:13:36 +0000
Message-ID: <349314.patch.b58941d24b1f@nixpkgs.nixlore.dev>
In-Reply-To: <349314@nixpkgs.nixlore.dev>
References: <349314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349314/commits/b58941d24b1f0e2f48cea84580260270a28bce57
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RFC42-ifies `restic` module, as much as Restic currently allows.
See #144575.

Due to a limitation of Nixpkgs submodule system, this is a breaking
change. `mkRenamedOptionModule` can't be used with `attrsOf` submodules,
so assertions are used instead, which throws. See #96006.
---
 .../manual/release-notes/rl-2511.section.md   |  17 ++
 nixos/modules/services/backup/restic.nix      | 255 ++++++++++--------
 nixos/tests/restic.nix                        |  75 ++++--
 3 files changed, 209 insertions(+), 138 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index ede6b54dbd7b..29028be9f369 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -176,6 +176,23 @@
 
 - The systemd target `kbrequest.target` is now unset by default, instead of being forcibly symlinked to `rescue.target`. In case you were relying on this behavior (Alt + ArrowUp on the tty causing the current target to be changed to `rescue.target`), you can restore it by setting `systemd.targets.rescue.aliases = [ "kbrequest.target" ];` in your configuration.
 
+- The NixOS `services.restic` module has received an overhaul to fit [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md). Most of Restic is configurable with environment variables, so now you can specify those environment variables verbatim in `settings` option.
+
+Most Restic-related options can be configured via `settings`, but no all of them. In particular, things like backup `paths` and `exclude` patterns can't be specified in `settings` due to a limitation in Restic. Also, extended options that can be specified with `extraOptions` don't have corresponding environment variables; for that reason, they are untouched.
+
+Due to a technical limitation in Nixpkgs, automatic migration is not possible. You will have to migrate manually. The migration path looks like this:
+
+- `services.restic.backups.foo.passwordFile -> services.restic.backups.foo.settings.RESTIC_PASSWORD_FILE`
+- `services.restic.backups.foo.repository -> services.restic.backups.foo.settings.RESTIC_REPOSITORY`
+- `services.restic.backups.foo.repositoryFile -> services.restic.backups.foo.settings.RESTIC_REPOSITORY_FILE`
+- `services.restic.backups.foo.progressFps -> services.restic.backups.foo.settings.RESTIC_PROGRESS_FPS`
+
+Rclone subsystem is also now configured via `settings`. Here's the migration path:
+
+- `services.restic.backups.foo.rcloneOptions -> services.restic.backups.foo.settings`. `rcloneOptions` can be converted to `settings` by replacing `-` with `_`, making all letters uppercase and prefixing them with `RCLONE_`. For example, `rcloneOptions.drive-use-trash = "true"` becomes `settings.RCLONE_DRIVE_USE_TRASH = "true"`.
+- `services.restic.backups.foo.rcloneConfig -> services.restic.backups.foo.settings`. `rcloneConfig` can be converted to `settings` by making all letters uppercase and prefixing them with `RCLONE_`. For example, `rcloneOptions.hard_delete = true` becomes `settings.RCLONE_HARD_DELETE = "true"`.
+- `services.restic.backups.foo.rcloneConfigFile -> services.restic.backups.foo.settings.RCLONE_CONFIG`
+
 ## Other Notable Changes {#sec-release-25.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index 85bb1cd0bf41..2f6a58f19bfd 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -8,6 +8,37 @@
 let
   # Type for a valid systemd unit option. Needed for correctly passing "timerConfig" to "systemd.timers"
   inherit (utils.systemdUtils.unitOptions) unitOption;
+  passwordFileBase = lib.mkOption {
+    type = lib.types.str;
+    default = "";
+    description = ''
+      Read the repository password from a file.
+    '';
+    example = "/etc/nixos/restic-password";
+  };
+  repositoryBase = lib.mkOption {
+    type = with lib.types; nullOr str;
+    default = null;
+    description = ''
+      repository to backup to.
+    '';
+    example = "sftp:backup@192.168.1.100:/backups/my-backup";
+  };
+  repositoryFileBase = lib.mkOption {
+    type = with lib.types; nullOr path;
+    default = null;
+    description = ''
+      Path to the file containing the repository location to backup to.
+    '';
+  };
+  progressFpsBase = lib.mkOption {
+    type = with lib.types; nullOr numbers.nonnegative;
+    default = null;
+    description = ''
+      Controls the frequency of progress reporting.
+    '';
+    example = 0.1;
+  };
 in
 {
   options.services.restic.backups = lib.mkOption {
@@ -19,13 +50,14 @@ in
         { name, ... }:
         {
           options = {
-            passwordFile = lib.mkOption {
-              type = with lib.types; nullOr str;
-              default = null;
-              description = ''
-                Read the repository password from a file.
-              '';
-              example = "/etc/nixos/restic-password";
+            passwordFile = passwordFileBase // {
+              internal = true;
+            };
+            repository = repositoryBase // {
+              internal = true;
+            };
+            repositoryFile = repositoryFileBase // {
+              internal = true;
             };
 
             environmentFile = lib.mkOption {
@@ -47,18 +79,7 @@ in
                   ])
                 );
               default = null;
-              description = ''
-                Options to pass to rclone to control its behavior.
-                See <https://rclone.org/docs/#options> for
-                available options. When specifying option names, strip the
-                leading `--`. To set a flag such as
-                `--drive-use-trash`, which does not take a value,
-                set the value to the Boolean `true`.
-              '';
-              example = {
-                bwlimit = "10M";
-                drive-use-trash = "true";
-              };
+              internal = true;
             };
 
             rcloneConfig = lib.mkOption {
@@ -71,37 +92,13 @@ in
                   ])
                 );
               default = null;
-              description = ''
-                Configuration for the rclone remote being used for backup.
-                See the remote's specific options under rclone's docs at
-                <https://rclone.org/docs/>. When specifying
-                option names, use the "config" name specified in the docs.
-                For example, to set `--b2-hard-delete` for a B2
-                remote, use `hard_delete = true` in the
-                attribute set.
-                Warning: Secrets set in here will be world-readable in the Nix
-                store! Consider using the `rcloneConfigFile`
-                option instead to specify secret values separately. Note that
-                options set here will override those set in the config file.
-              '';
-              example = {
-                type = "b2";
-                account = "xxx";
-                key = "xxx";
-                hard_delete = true;
-              };
+              internal = true;
             };
 
             rcloneConfigFile = lib.mkOption {
               type = with lib.types; nullOr path;
               default = null;
-              description = ''
-                Path to the file containing rclone configuration. This file
-                must contain configuration for the remote specified in this backup
-                set and also must be readable by root. Options set in
-                `rcloneConfig` will override those set in this
-                file.
-              '';
+              internal = true;
             };
 
             inhibitsSleep = lib.mkOption {
@@ -113,23 +110,6 @@ in
               '';
             };
 
-            repository = lib.mkOption {
-              type = with lib.types; nullOr str;
-              default = null;
-              description = ''
-                repository to backup to.
-              '';
-              example = "sftp:backup@192.168.1.100:/backups/${name}";
-            };
-
-            repositoryFile = lib.mkOption {
-              type = with lib.types; nullOr path;
-              default = null;
-              description = ''
-                Path to the file containing the repository location to backup to.
-              '';
-            };
-
             paths = lib.mkOption {
               # This is nullable for legacy reasons only. We should consider making it a pure listOf
               # after some time has passed since this comment was added.
@@ -310,13 +290,66 @@ in
               '';
             };
 
-            progressFps = lib.mkOption {
-              type = with lib.types; nullOr numbers.nonnegative;
-              default = null;
+            progressFps = progressFpsBase // {
+              internal = true;
+            };
+
+            settings = lib.mkOption {
               description = ''
-                Controls the frequency of progress reporting.
+                Restic settings. They are provided as environment variables. They should be provided in upper snake
+                case (e.g. {env}`RESTIC_PASSWORD_FILE`). See
+                <https://restic.readthedocs.io/en/stable/040_backup.html#environment-variables> for supported options.
+
+                This option can also take rclone settings, also as environment variables. They should be provided in
+                upper snake case (e.g. {env}`RCLONE_SKIP_LINKS`). See <https://rclone.org/docs/#options> for supported
+                options. Restic will automatically supply the remote type and name for you. To provide secrets to the
+                backend, it's recommended to create rclone config file yourself, and use {env}`RCLONE_CONFIG` option
+                to point to it. It is also recommended to use a separate config file if you care about
+                case-sensitivity for your remote name.
+              '';
+              type = lib.types.submodule {
+                freeformType = with lib.types; attrsOf str;
+
+                options = {
+                  RESTIC_PASSWORD_FILE = passwordFileBase;
+                  RESTIC_REPOSITORY = repositoryBase;
+                  RESTIC_REPOSITORY_FILE = repositoryFileBase;
+                  RESTIC_PROGRESS_FPS = progressFpsBase;
+
+                  # not %C, because that wouldn't work in the wrapper script
+                  RESTIC_CACHE_DIR = lib.mkOption {
+                    type = with lib.types; nullOr path;
+                    default = "/var/cache/restic-backups-${name}";
+                    description = ''
+                      Location of the cache directory.
+                    '';
+                  };
+
+                  RCLONE_CONFIG = lib.mkOption {
+                    type =
+                      with lib.types;
+                      nullOr (oneOf [
+                        str
+                        path
+                      ]);
+                    default = null;
+                    description = ''
+                      Location of the rclone configuration file.
+                    '';
+                  };
+                };
+              };
+              example = lib.literalExpression ''
+                RESTIC_PASSWORD_FILE = "/secrets/password-file";
+                RESTIC_REPOSITORY = "s3:s3.us-east-1.amazonaws.com/bucket_name/restic";
+                AWS_ACCESS_KEY_ID = "XXXX";
+                AWS_SECRET_ACCESS_KEY = "YYYY";
+                RCLONE_BWLIMIT = "10M";
+                RCLONE_HARD_DELETE = "true";
+                # RCLONE_S3_PROVIDER = "AWS";
+                # RCLONE_CONFIG_MYS3_ACCESS_KEY_ID = "XXXX";
+                # RCLONE_CONFIG = "/my/config/file";
               '';
-              example = 0.1;
             };
           };
         }
@@ -327,14 +360,18 @@ in
       localbackup = {
         paths = [ "/home" ];
         exclude = [ "/home/*/.cache" ];
-        repository = "/mnt/backup-hdd";
-        passwordFile = "/etc/nixos/secrets/restic-password";
         initialize = true;
+        settings = {
+          RESTIC_REPOSITORY = "/mnt/backup-hdd";
+          RESTIC_PASSWORD_FILE = "/etc/nixos/secrets/restic-password";
+        };
       };
       remotebackup = {
         paths = [ "/home" ];
-        repository = "sftp:backup@host:/backups/home";
-        passwordFile = "/etc/nixos/secrets/restic-password";
+        settings = {
+          RESTIC_REPOSITORY = "sftp:backup@host:/backups/home";
+          RESTIC_PASSWORD_FILE = "/etc/nixos/secrets/restic-password";
+        };
         extraOptions = [
           "sftp.command='ssh backup@host -i /etc/nixos/secrets/backup-private-key -s sftp'"
         ];
@@ -365,28 +402,55 @@ in
 
   config = {
     assertions = lib.flatten (
-      lib.mapAttrsToList (name: backup: [
+      lib.mapAttrsToList (n: v: [
         {
-          assertion =
-            ((backup.repository == null) != (backup.repositoryFile == null))
-            || (backup.environmentFile != null);
-          message = "services.restic.backups.${name}: exactly one of repository, repositoryFile or environmentFile should be set";
+          assertion = (v.settings.RESTIC_REPOSITORY == null) != (v.settings.RESTIC_REPOSITORY_FILE == null);
+          message = "services.restic.backups.${n}.settings: exactly one of RESTIC_REPOSITORY or RESTIC_REPOSITORY_FILE should be set";
         }
         {
           assertion =
             let
-              fileBackup = (backup.paths != null && backup.paths != [ ]) || backup.dynamicFilesFrom != null;
-              commandBackup = backup.command != [ ];
+              fileBackup = (v.paths != null && v.paths != [ ]) || v.dynamicFilesFrom != null;
+              commandBackup = v.command != [ ];
             in
             !(fileBackup && commandBackup);
-          message = "services.restic.backups.${name}: cannot do both a command backup and a file backup at the same time.";
+          message = "services.restic.backups.${n}: cannot do both a command backup and a file backup at the same time.";
+        }
+        # Start block of RFC42 changes. Added after 25.05 release. Ideally this would be `mkRenamedOptionModule`, but this doesn't work
+        # with `attrsOf` submodules; see #96006. For this reason, we also have to keep the old options around (`internal` flag is set to
+        # have accurate documentation).
+        {
+          assertion = (v.passwordFile == "");
+          message = "services.restic.backups.${n}.passwordFile: option was renamed to services.restic.backups.${n}.settings.RESTIC_PASSWORD_FILE";
+        }
+        {
+          assertion = (v.repository == null);
+          message = "services.restic.backups.${n}.repository: option was renamed to services.restic.backups.${n}.settings.RESTIC_REPOSITORY";
+        }
+        {
+          assertion = (v.repositoryFile == null);
+          message = "services.restic.backups.${n}.repositoryFile: option was renamed to services.restic.backups.${n}.settings.RESTIC_REPOSITORY_FILE";
+        }
+        {
+          assertion = (v.rcloneOptions == null);
+          message = "services.restic.backups.${n}.rcloneOptions: option was removed. Use services.restic.backups.${n}.settings instead. `rcloneOptions` can be converted to `settings` by replacing `-` with `_`, making all letters uppercase and prefixing them with `RCLONE_`. For example, `rcloneOptions.drive-use-trash = \"true\"` becomes `settings.RCLONE_DRIVE_USE_TRASH = \"true\"`.";
         }
         {
-          assertion = (backup.passwordFile != null) || (backup.environmentFile != null);
-          message = "services.restic.backups.${name}: passwordFile or environmentFile must be set";
+          assertion = (v.rcloneConfig == null);
+          message = "services.restic.backups.${n}.rcloneConfig: option was removed. Use services.restic.backups.${n}.settings instead. `rcloneConfig` can be converted to `settings` by making all letters uppercase and prefixing them with `RCLONE_`. For example, `rcloneOptions.hard_delete = true` becomes `settings.RCLONE_HARD_DELETE = \"true\"`.";
+        }
+        {
+          assertion = (v.rcloneConfigFile == null);
+          message = "services.restic.backups.${n}.rcloneConfigFile: option was renamed to services.restic.backups.${n}.settings.RCLONE_CONFIG";
+        }
+        {
+          assertion = (v.progressFps == null);
+          message = "services.restic.backups.${n}.progressFps: option was renamed to services.restic.backups.${n}.settings.RESTIC_PROGRESS_FPS";
         }
       ]) config.services.restic.backups
     );
+    # End block of RFC42 changes.
+
     systemd.services = lib.mapAttrs' (
       name: backup:
       let
@@ -413,37 +477,10 @@ in
         checkCmd = lib.optionals backup.runCheck [
           (resticCmd + " check " + (lib.concatStringsSep " " backup.checkOpts))
         ];
-        # Helper functions for rclone remotes
-        rcloneRemoteName = builtins.elemAt (lib.splitString ":" backup.repository) 1;
-        rcloneAttrToOpt = v: "RCLONE_" + lib.toUpper (builtins.replaceStrings [ "-" ] [ "_" ] v);
-        rcloneAttrToConf = v: "RCLONE_CONFIG_" + lib.toUpper (rcloneRemoteName + "_" + v);
-        toRcloneVal = v: if lib.isBool v then lib.boolToString v else v;
       in
       lib.nameValuePair "restic-backups-${name}" (
         {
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
+          environment = backup.settings;
           path = [ config.programs.ssh.package ];
           restartIfChanged = false;
           wants = [ "network-online.target" ];
diff --git a/nixos/tests/restic.nix b/nixos/tests/restic.nix
index 68777215c035..e27381503c88 100644
--- a/nixos/tests/restic.nix
+++ b/nixos/tests/restic.nix
@@ -96,25 +96,29 @@ in
         services.restic.backups = {
           remotebackup = {
             inherit
-              passwordFile
               paths
               exclude
               pruneOpts
               backupPrepareCommand
               backupCleanupCommand
               ;
-            repository = remoteRepository;
+            settings = {
+              RESTIC_PASSWORD_FILE = passwordFile;
+              RESTIC_REPOSITORY = remoteRepository;
+            };
             initialize = true;
             timerConfig = null; # has no effect here, just checking that it doesn't break the service
           };
           remote-sftp = {
             inherit
-              passwordFile
               paths
               exclude
               pruneOpts
               ;
-            repository = sftpRepository;
+            settings = {
+              RESTIC_PASSWORD_FILE = passwordFile;
+              RESTIC_REPOSITORY = sftpRepository;
+            };
             initialize = true;
             timerConfig = null; # has no effect here, just checking that it doesn't break the service
             extraOptions = [
@@ -122,9 +126,12 @@ in
             ];
           };
           remote-from-file-backup = {
-            inherit passwordFile exclude pruneOpts;
+            inherit exclude pruneOpts;
+            settings = {
+              RESTIC_PASSWORD_FILE = passwordFile;
+              RESTIC_REPOSITORY_FILE = pkgs.writeText "repositoryFile" remoteFromFileRepository;
+            };
             initialize = true;
-            repositoryFile = pkgs.writeText "repositoryFile" remoteFromFileRepository;
             paths = [
               "/opt/a_dir/a_file"
               "/opt/a_dir/a_file_2"
@@ -135,62 +142,74 @@ in
           };
           remote-from-command-backup = {
             inherit
-              passwordFile
               pruneOpts
               command
               ;
+            settings = {
+              RESTIC_PASSWORD_FILE = passwordFile;
+              RESTIC_REPOSITORY = remoteFromCommandRepository;
+            };
             initialize = true;
-            repository = remoteFromCommandRepository;
           };
           inhibit-test = {
             inherit
-              passwordFile
               paths
               exclude
               pruneOpts
               ;
-            repository = remoteInhibitTestRepository;
+            settings = {
+              RESTIC_PASSWORD_FILE = passwordFile;
+              RESTIC_REPOSITORY = remoteInhibitTestRepository;
+            };
             initialize = true;
             inhibitsSleep = true;
           };
           remote-noinit-backup = {
             inherit
-              passwordFile
               exclude
               pruneOpts
               paths
               ;
+            settings = {
+              RESTIC_PASSWORD_FILE = passwordFile;
+              RESTIC_REPOSITORY = remoteNoInitRepository;
+            };
             initialize = false;
-            repository = remoteNoInitRepository;
           };
           rclonebackup = {
             inherit
-              passwordFile
               paths
               exclude
               pruneOpts
               ;
-            initialize = true;
-            repository = rcloneRepository;
-            rcloneConfig = {
-              type = "local";
-              one_file_system = true;
+            settings = {
+              RESTIC_PASSWORD_FILE = passwordFile;
+              RESTIC_REPOSITORY = rcloneRepository;
+              RCLONE_TYPE = "local";
+              RCLONE_ONE_FILE_SYSTEM = "true";
+              RCLONE_CONFIG_LOCAL_TYPE = "local";
+              # This gets overridden by rcloneSettings.RCLONE_CONFIG_LOCAL_TYPE
+              RCLONE_CONFIG = pkgs.writeText "rclone.conf" ''
+                [local]
+                type=ftp
+              '';
             };
+            initialize = true;
 
-            # This gets overridden by rcloneConfig.type
-            rcloneConfigFile = pkgs.writeText "rclone.conf" ''
-              [local]
-              type=ftp
-            '';
           };
           remoteprune = {
-            inherit passwordFile;
-            repository = remoteRepository;
+            settings = {
+              RESTIC_PASSWORD_FILE = passwordFile;
+              RESTIC_REPOSITORY = remoteRepository;
+            };
             pruneOpts = [ "--keep-last 1" ];
           };
           custompackage = {
-            inherit passwordFile paths;
-            repository = "some-fake-repository";
+            inherit paths;
+            settings = {
+              RESTIC_PASSWORD_FILE = passwordFile;
+              RESTIC_REPOSITORY = "some-fake-repository";
+            };
             package = pkgs.writeShellScriptBin "restic" ''
               echo "$@" >> /root/fake-restic.log;
             '';
@@ -199,8 +218,6 @@ in
             checkOpts = [ "--some-check-option" ];
           };
         };
-
-        environment.sessionVariables.RCLONE_CONFIG_LOCAL_TYPE = "local";
       };
   };
 
