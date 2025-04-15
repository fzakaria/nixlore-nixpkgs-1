From: "rowan amber-jones" <roarch@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] run nixfmt
Date: Tue, 15 Apr 2025 13:49:46 +0000
Message-ID: <398871.patch.bb0df6dd0b6a@nixpkgs.nixlore.dev>
In-Reply-To: <398871@nixpkgs.nixlore.dev>
References: <398871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398871/commits/bb0df6dd0b6afbe785a36cbe51643d50264ae103
X-GitHub-Login: mushrowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/restic.nix | 47 ++++++++++++------------
 1 file changed, 23 insertions(+), 24 deletions(-)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index 91142cb7e41b..bba8b76702b7 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -438,30 +438,29 @@ in
           restartIfChanged = false;
           wants = [ "network-online.target" ];
           after = [ "network-online.target" ];
-          serviceConfig =
-            {
-              Type = "oneshot";
-              ExecStart =
-                lib.optionals doBackup [
-                  "${resticCmd} backup ${
-                    lib.concatStringsSep " " (
-                      backup.extraBackupArgs
-                      ++ lib.optionals fileBackup (excludeFlags ++ [ "--files-from=${filesFromTmpFile}" ])
-                      ++ lib.optionals commandBackup ([ "--stdin-from-command=true --" ] ++ backup.command)
-                    )
-                  }"
-                ]
-                ++ pruneCmd
-                ++ checkCmd;
-              User = backup.user;
-              RuntimeDirectory = "restic-backups-${name}";
-              CacheDirectory = "restic-backups-${name}";
-              CacheDirectoryMode = "0700";
-              PrivateTmp = true;
-            }
-            // lib.optionalAttrs (backup.environmentFile != null) {
-              EnvironmentFile = backup.environmentFile;
-            };
+          serviceConfig = {
+            Type = "oneshot";
+            ExecStart =
+              lib.optionals doBackup [
+                "${resticCmd} backup ${
+                  lib.concatStringsSep " " (
+                    backup.extraBackupArgs
+                    ++ lib.optionals fileBackup (excludeFlags ++ [ "--files-from=${filesFromTmpFile}" ])
+                    ++ lib.optionals commandBackup ([ "--stdin-from-command=true --" ] ++ backup.command)
+                  )
+                }"
+              ]
+              ++ pruneCmd
+              ++ checkCmd;
+            User = backup.user;
+            RuntimeDirectory = "restic-backups-${name}";
+            CacheDirectory = "restic-backups-${name}";
+            CacheDirectoryMode = "0700";
+            PrivateTmp = true;
+          }
+          // lib.optionalAttrs (backup.environmentFile != null) {
+            EnvironmentFile = backup.environmentFile;
+          };
         }
         // lib.optionalAttrs (backup.initialize || doBackup || backup.backupPrepareCommand != null) {
           preStart = ''
