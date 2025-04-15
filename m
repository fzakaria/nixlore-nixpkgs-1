From: "rowan amber-jones" <roarch@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] Fix execstart
Date: Tue, 15 Apr 2025 13:49:38 +0000
Message-ID: <398871.patch.617b621982c9@nixpkgs.nixlore.dev>
In-Reply-To: <398871@nixpkgs.nixlore.dev>
References: <398871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398871/commits/617b621982c9179b238f62308488c644b1dd7421
X-GitHub-Login: mushrowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/restic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index b05ae58ad340..9debf553a63f 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -443,7 +443,7 @@ in {
                 {
                   Type = "oneshot";
                   ExecStart =
-                    [
+                    lib.optionals doBackup [
                       "${resticCmd} backup ${
                         lib.concatStringsSep " " (
                           backup.extraBackupArgs
@@ -501,7 +501,7 @@ in {
       name: backup:
         lib.nameValuePair "restic-backups-${name}" {
           wantedBy = ["timers.target"];
-        inherit (backup) timerConfig;
+          inherit (backup) timerConfig;
         }
     ) (lib.filterAttrs (_: backup: backup.timerConfig != null) config.services.restic.backups);
 
