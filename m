From: "rowan amber-jones" <roarch@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] fix
Date: Tue, 15 Apr 2025 13:49:34 +0000
Message-ID: <398871.patch.5f892610771a@nixpkgs.nixlore.dev>
In-Reply-To: <398871@nixpkgs.nixlore.dev>
References: <398871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398871/commits/5f892610771a414206df82ade36337b3df0e08fe
X-GitHub-Login: mushrowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/restic.nix | 38 +++++++++++++++---------
 1 file changed, 24 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index c81e9d43b951..3a23b81f0d92 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -349,19 +349,19 @@ in {
         assertion =
           lib.all (
             backup:
-            with backup;
-              lib.count [
-                (path
-                  != null
-                  || path != []
-                  || extraBackupArgs != null
-                  || extraBackupArgs != [])
-                (command != [])
-              ]
-              <= 1
+              with backup;
+                lib.count [
+                  (path
+                    != null
+                    || path != []
+                    || dynamicFilesFrom != null
+                    || dynamicFilesFrom != [])
+                  (command != [])
+                ]
+                <= 1
           )
           (lib.attrValues backups);
-        message = "services.restic.backups.<name>: command is mutually exclusive with path and  or repositoryFile should be set";
+        message = "services.restic.backups.<name>: command is mutually exclusive with path and dynamicFilesFrom";
       }
     ];
     systemd.services =
@@ -379,13 +379,14 @@ in {
             "--what='sleep'"
             "--why=${lib.escapeShellArg "Scheduled backup ${name}"} "
           ];
-          resticCmd = "${lib.optionalString backup.inhibitsSleep inhibitCmd}${lib.getExe backup.package}${extraOptions}${stdinFromCommand}";
+          resticCmd = "${lib.optionalString backup.inhibitsSleep inhibitCmd}${lib.getExe backup.package}${extraOptions}";
           excludeFlags = lib.optional (
             backup.exclude != []
           ) "--exclude-file=${pkgs.writeText "exclude-patterns" (lib.concatStringsSep "\n" backup.exclude)}";
           filesFromTmpFile = "/run/restic-backups-${name}/includes";
           fileBackup = (backup.dynamicFilesFrom != null) || (backup.paths != null && backup.paths != []);
-          doBackup = fileBackup || backup.command != [];
+          commandBackup = backup.command != [];
+          doBackup = fileBackup || commandBackup;
           pruneCmd = lib.optionals (builtins.length backup.pruneOpts > 0) [
             (resticCmd + " unlock")
             (resticCmd + " forget --prune " + (lib.concatStringsSep " " backup.pruneOpts))
@@ -438,11 +439,20 @@ in {
                 {
                   Type = "oneshot";
                   ExecStart =
-                    (lib.optionals doBackup [
+                    (lib.optionals fileBackup [
                       "${resticCmd} backup ${
                         lib.concatStringsSep " " (backup.extraBackupArgs ++ excludeFlags)
                       } --files-from=${filesFromTmpFile}"
                     ])
+                    ++ (lib.optionals commandBackup [
+                      "${resticCmd} backup
+                        ${lib.concatStringsSep " " (
+                        backup.extraBackupArgs
+                        ++ excludeFlags
+                        ++ [" --stdin-from-command=true --"]
+                        ++ backup.command
+                      )}"
+                    ])
                     ++ pruneCmd
                     ++ checkCmd;
                   User = backup.user;
