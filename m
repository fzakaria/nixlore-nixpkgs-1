From: "rowan amber-jones" <roarch@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] refactor?
Date: Tue, 15 Apr 2025 13:49:44 +0000
Message-ID: <398871.patch.aa997e6ce986@nixpkgs.nixlore.dev>
In-Reply-To: <398871@nixpkgs.nixlore.dev>
References: <398871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398871/commits/aa997e6ce986b9611ad14a593e5c6915cd345592
X-GitHub-Login: mushrowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/restic.nix | 30 +++++++++++-------------
 1 file changed, 14 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index 45dedc2cf6eb..ca0947cfa134 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -361,26 +361,22 @@ in
   };
 
   config = {
-    assertions = [
+    assertions = lib.mapAttrsToList (name: backup: [
       {
-        assertion = lib.all (backup: with backup; (repository == null) != (repositoryFile == null)) (
-          lib.attrValues config.services.restic.backups
-        );
-        message = "services.restic.backups.<name>: exactly one of repository or repositoryFile should be set";
+        assertion = (backup.repository == null) != (backup.repositoryFile == null);
+        message = "services.restic.backups.${name}: exactly one of repository or repositoryFile should be set";
+
       }
       {
         assertion =
           let
-            fileBackup =
-              b: (b.paths != null && b.paths != [ ]) || (b.dynamicFilesFrom != null && b.dynamicFilesFrom != [ ]);
-            commandBackup = b: (b.command != [ ]);
+            fileBackup = (backup.paths != null && backup.paths != [ ]) || backup.dynamicFilesFrom != null;
+            commandBackup = backup.command != [ ];
           in
-          !lib.any (backup: (fileBackup backup && commandBackup backup)) (
-            lib.attrValues config.services.restic.backups
-          );
-        message = "services.restic.backups.<name>: command is mutually exclusive with paths and dynamicFilesFrom";
+          !(fileBackup && commandBackup);
+        message = "services.restic.backups.${name}: cannot do both a command backup and a file backup at the same time.";
       }
-    ];
+    ]) config.services.restic.backups;
     systemd.services = lib.mapAttrs' (
       name: backup:
       let
@@ -479,9 +475,11 @@ in
             ${lib.optionalString (backup.paths != null && backup.paths != [ ]) ''
               cat ${pkgs.writeText "staticPaths" (lib.concatLines backup.paths)} >> ${filesFromTmpFile}
             ''}
-            ${lib.optionalString (backup.dynamicFilesFrom != null && backup.dynamicFilesFrom != [ ]) ''
-              ${pkgs.writeScript "dynamicFilesFromScript" backup.dynamicFilesFrom} >> ${filesFromTmpFile}
-            ''}
+            ${
+              lib.optionalString backup.dynamicFilesFrom != null ''
+                ${pkgs.writeScript "dynamicFilesFromScript" backup.dynamicFilesFrom} >> ${filesFromTmpFile}
+              ''
+            }
           '';
         }
         // lib.optionalAttrs (doBackup || backup.backupCleanupCommand != null) {
