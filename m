From: "rowan amber-jones" <roarch@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] finally works!
Date: Tue, 15 Apr 2025 13:49:35 +0000
Message-ID: <398871.patch.5f03c4a21296@nixpkgs.nixlore.dev>
In-Reply-To: <398871@nixpkgs.nixlore.dev>
References: <398871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398871/commits/5f03c4a2129639b64b366f3f380b9d3f7e178108
X-GitHub-Login: mushrowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/restic.nix | 38 ++++++++++--------------
 1 file changed, 15 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index 3a23b81f0d92..87d5f753937c 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -346,22 +346,13 @@ in {
         message = "services.restic.backups.<name>: exactly one of repository or repositoryFile should be set";
       }
       {
-        assertion =
-          lib.all (
-            backup:
-              with backup;
-                lib.count [
-                  (path
-                    != null
-                    || path != []
-                    || dynamicFilesFrom != null
-                    || dynamicFilesFrom != [])
-                  (command != [])
-                ]
-                <= 1
-          )
+        assertion = let
+          fileBackup = b: (b.paths != null && b.paths != []) || (b.dynamicFilesFrom != null && b.dynamicFilesFrom != []);
+          commandBackup = b: (b.command != []);
+        in
+          !lib.any (backup: (fileBackup backup && commandBackup backup))
           (lib.attrValues backups);
-        message = "services.restic.backups.<name>: command is mutually exclusive with path and dynamicFilesFrom";
+        message = "services.restic.backups.<name>: command is mutually exclusive with paths and dynamicFilesFrom";
       }
     ];
     systemd.services =
@@ -445,13 +436,14 @@ in {
                       } --files-from=${filesFromTmpFile}"
                     ])
                     ++ (lib.optionals commandBackup [
-                      "${resticCmd} backup
-                        ${lib.concatStringsSep " " (
-                        backup.extraBackupArgs
-                        ++ excludeFlags
-                        ++ [" --stdin-from-command=true --"]
-                        ++ backup.command
-                      )}"
+                      "${resticCmd} backup ${
+                        lib.concatStringsSep " " (
+                          backup.extraBackupArgs
+                          ++ excludeFlags
+                          ++ [" --stdin-from-command=true --"]
+                          ++ backup.command
+                        )
+                      }"
                     ])
                     ++ pruneCmd
                     ++ checkCmd;
@@ -486,7 +478,7 @@ in {
                 ${lib.optionalString (backup.backupCleanupCommand != null) ''
                   ${pkgs.writeScript "backupCleanupCommand" backup.backupCleanupCommand}
                 ''}
-                ${lib.optionalString doBackup ''
+                ${lib.optionalString fileBackup ''
                   rm ${filesFromTmpFile}
                 ''}
               '';
