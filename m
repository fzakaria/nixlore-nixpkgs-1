From: "rowan amber-jones" <roarch@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] fix test, fix backup
Date: Tue, 15 Apr 2025 13:49:49 +0000
Message-ID: <398871.patch.934b9d819831@nixpkgs.nixlore.dev>
In-Reply-To: <398871@nixpkgs.nixlore.dev>
References: <398871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398871/commits/934b9d8198310969fd7f3610a1cba59cc61862a5
X-GitHub-Login: mushrowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/restic.nix | 41 ++++++++++++------------
 nixos/tests/restic.nix                   |  7 ++++
 2 files changed, 27 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index bba8b76702b7..89d29f5001e1 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -361,22 +361,23 @@ in
   };
 
   config = {
-    assertions = lib.mapAttrsToList (name: backup: [
-      {
-        assertion = (backup.repository == null) != (backup.repositoryFile == null);
-        message = "services.restic.backups.${name}: exactly one of repository or repositoryFile should be set";
-
-      }
-      {
-        assertion =
-          let
-            fileBackup = (backup.paths != null && backup.paths != [ ]) || backup.dynamicFilesFrom != null;
-            commandBackup = backup.command != [ ];
-          in
-          !(fileBackup && commandBackup);
-        message = "services.restic.backups.${name}: cannot do both a command backup and a file backup at the same time.";
-      }
-    ]) config.services.restic.backups;
+    assertions = lib.flatten (
+      lib.mapAttrsToList (name: backup: [
+        {
+          assertion = (backup.repository == null) != (backup.repositoryFile == null);
+          message = "services.restic.backups.${name}: exactly one of repository or repositoryFile should be set";
+        }
+        {
+          assertion =
+            let
+              fileBackup = (backup.paths != null && backup.paths != [ ]) || backup.dynamicFilesFrom != null;
+              commandBackup = backup.command != [ ];
+            in
+            !(fileBackup && commandBackup);
+          message = "services.restic.backups.${name}: cannot do both a command backup and a file backup at the same time.";
+        }
+      ]) config.services.restic.backups
+    );
     systemd.services = lib.mapAttrs' (
       name: backup:
       let
@@ -473,11 +474,9 @@ in
             ${lib.optionalString (backup.paths != null && backup.paths != [ ]) ''
               cat ${pkgs.writeText "staticPaths" (lib.concatLines backup.paths)} >> ${filesFromTmpFile}
             ''}
-            ${
-              lib.optionalString backup.dynamicFilesFrom != null ''
-                ${pkgs.writeScript "dynamicFilesFromScript" backup.dynamicFilesFrom} >> ${filesFromTmpFile}
-              ''
-            }
+            ${lib.optionalString (backup.dynamicFilesFrom != null) ''
+              ${pkgs.writeScript "dynamicFilesFromScript" backup.dynamicFilesFrom} >> ${filesFromTmpFile}
+            ''}
           '';
         }
         // lib.optionalAttrs (doBackup || backup.backupCleanupCommand != null) {
diff --git a/nixos/tests/restic.nix b/nixos/tests/restic.nix
index 5426e8a71ea9..5b96fa076431 100644
--- a/nixos/tests/restic.nix
+++ b/nixos/tests/restic.nix
@@ -206,6 +206,13 @@ in
         "${pkgs.restic}/bin/restic -r ${remoteRepository} -p ${passwordFile} restore latest -t /tmp/restore-3",
         "diff -ru ${testDir} /tmp/restore-3/opt",
 
+        # test that remote-from-command-backup produces a snapshot
+        "systemctl start restic-backups-remote-from-command-backup.service",
+        'restic-backups-remote-from-command-backup snapshots --json | ${pkgs.jq}/bin/jq "length | . == 1"',
+        "mkdir /tmp/restore-4",
+        "restic-remote-from-file-backup restore latest -t /tmp/restore-4",
+        "diff -ru ${testDir} /tmp/restore-4/opt",
+
         # test that rclonebackup produces a snapshot
         "systemctl start restic-backups-rclonebackup.service",
         'restic-rclonebackup snapshots --json | ${pkgs.jq}/bin/jq "length | . == 1"',
