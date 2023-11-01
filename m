From: "Patrick Steinhardt" <ps@pks.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/restic: extract logic writing static paths file
Date: Wed, 01 Nov 2023 17:34:44 +0000
Message-ID: <264849.patch.ab4b9a6d4bf1@nixpkgs.nixlore.dev>
In-Reply-To: <264849@nixpkgs.nixlore.dev>
References: <264849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264849/commits/ab4b9a6d4bf13f810d00da01c9ed25f57ab72081
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extract the logic that writes static paths into the Nix store into a
separate variable. This will make a subsequent change more obviously
correct.
---
 nixos/modules/services/backup/restic.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index 49a55d056014..a5ed427a8aaa 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -299,7 +299,13 @@ in
             extraOptions = concatMapStrings (arg: " -o ${arg}") backup.extraOptions;
             resticCmd = "${backup.package}/bin/restic${extraOptions}";
             excludeFlags = optional (backup.exclude != []) "--exclude-file=${pkgs.writeText "exclude-patterns" (concatStringsSep "\n" backup.exclude)}";
+
+            filesFromStaticPaths =
+              if (backup.paths != null && backup.paths != [])
+              then (pkgs.writeText "staticPaths" (concatStringsSep "\n" backup.paths))
+              else null;
             filesFromTmpFile = "/run/restic-backups-${name}/includes";
+
             doBackup = (backup.dynamicFilesFrom != null) || (backup.paths != null && backup.paths != []);
             pruneCmd = optionals (builtins.length backup.pruneOpts > 0) [
               (resticCmd + " forget --prune " + (concatStringsSep " " backup.pruneOpts))
@@ -353,8 +359,8 @@ in
               ${optionalString (backup.initialize) ''
                 ${resticCmd} snapshots || ${resticCmd} init
               ''}
-              ${optionalString (backup.paths != null && backup.paths != []) ''
-                cat ${pkgs.writeText "staticPaths" (concatStringsSep "\n" backup.paths)} >> ${filesFromTmpFile}
+              ${optionalString (filesFromStaticPaths != null) ''
+                cat ${filesFromStaticPaths} >> ${filesFromTmpFile}
               ''}
               ${optionalString (backup.dynamicFilesFrom != null) ''
                 ${pkgs.writeScript "dynamicFilesFromScript" backup.dynamicFilesFrom} >> ${filesFromTmpFile}
