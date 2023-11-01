From: "Patrick Steinhardt" <ps@pks.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/restic: fix static paths when not using dynamic parts
Date: Wed, 01 Nov 2023 17:34:45 +0000
Message-ID: <264849.patch.377e79bfcf59@nixpkgs.nixlore.dev>
In-Reply-To: <264849@nixpkgs.nixlore.dev>
References: <264849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264849/commits/377e79bfcf59582026a33b30c7e907a2b2a26e74
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When all of the following conditions are true:

    - `backup.initialize` is not true, so the backup repository shall
      not be initialized.

    - `backup.dynamicFilesFrom` is unset, so that we only back up static
      paths.

    - `backup.backupPrepareCommand` is unset, so that there is no
      preparatory logic.

Then we won't use a pre-start command in the generated Restic service
unit at all. This results in a bug though in case the backup is only
configured to use static paths, because the pre-start command is also
used to write the static paths into a temporary file that Restic will
then use via `--files-from=/run/restic-backups-name/includes`. The
result is that the service will fail:

```
systemd[1]: Starting restic-backups-name.service...
restic[1181]: open /run/restic-backups-name/includes: no such file or directory
systemd[1]: restic-backups-name.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: restic-backups-name.service: Failed with result 'exit-code'.
systemd[1]: Failed to start restic-backups-name.service.
```

Fix this bug by using the static paths file written to the Nix store
directly in case we're not using dynamic paths. Add a test to verify
that this works.
---
 nixos/modules/services/backup/restic.nix |  6 +++++-
 nixos/tests/restic.nix                   | 15 +++++++++++++++
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index a5ed427a8aaa..702e051a32de 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -305,6 +305,10 @@ in
               then (pkgs.writeText "staticPaths" (concatStringsSep "\n" backup.paths))
               else null;
             filesFromTmpFile = "/run/restic-backups-${name}/includes";
+            filesFromFile =
+              if (backup.dynamicFilesFrom != null)
+              then filesFromTmpFile
+              else filesFromStaticPaths;
 
             doBackup = (backup.dynamicFilesFrom != null) || (backup.paths != null && backup.paths != []);
             pruneCmd = optionals (builtins.length backup.pruneOpts > 0) [
@@ -341,7 +345,7 @@ in
             after = [ "network-online.target" ];
             serviceConfig = {
               Type = "oneshot";
-              ExecStart = (optionals doBackup [ "${resticCmd} backup ${concatStringsSep " " (backup.extraBackupArgs ++ excludeFlags)} --files-from=${filesFromTmpFile}" ])
+              ExecStart = (optionals doBackup [ "${resticCmd} backup ${concatStringsSep " " (backup.extraBackupArgs ++ excludeFlags)} --files-from=${filesFromFile}" ])
                 ++ pruneCmd;
               User = backup.user;
               RuntimeDirectory = "restic-backups-${name}";
diff --git a/nixos/tests/restic.nix b/nixos/tests/restic.nix
index 54fdc1d3995c..34fd5d2647c9 100644
--- a/nixos/tests/restic.nix
+++ b/nixos/tests/restic.nix
@@ -5,6 +5,7 @@ import ./make-test-python.nix (
     remoteRepository = "/root/restic-backup";
     remoteFromFileRepository = "/root/restic-backup-from-file";
     rcloneRepository = "rclone:local:/root/restic-rclone-backup";
+    uninitializedRepository = "/root/uninitialized";
 
     backupPrepareCommand = ''
       touch /root/backupPrepareCommand
@@ -94,6 +95,11 @@ import ./make-test-python.nix (
               pruneOpts = [ "--keep-last 1" ];
               checkOpts = [ "--some-check-option" ];
             };
+            uninitialized = {
+              inherit passwordFile paths exclude;
+              initialize = false;
+              repository = uninitializedRepository;
+            };
           };
 
           environment.sessionVariables.RCLONE_CONFIG_LOCAL_TYPE = "local";
@@ -108,6 +114,9 @@ import ./make-test-python.nix (
           'restic-remote-from-file-backup snapshots"',
           "restic-rclonebackup snapshots",
           "grep 'backup.* /opt' /root/fake-restic.log",
+          # test that the service fails with missing repo and `initialize = false`
+          "systemctl start restic-backups-uninitialized.service",
+          "restic-uninitialized snapshots",
       )
       server.succeed(
           # set up
@@ -177,6 +186,12 @@ import ./make-test-python.nix (
           "systemctl start restic-backups-remoteprune.service",
           'restic-remotebackup snapshots --json | ${pkgs.jq}/bin/jq "length | . == 1"',
 
+          # test that restic-backups-uninitialized works with a manually initialized repository
+          "restic-uninitialized init",
+          "systemctl start restic-backups-uninitialized.service",
+          "mkdir /tmp/restore-uninitialized",
+          "restic-uninitialized restore latest -t /tmp/restore-uninitialized",
+          "diff -ru ${testDir} /tmp/restore-uninitialized/opt",
       )
     '';
   }
