From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/64] nixos/postgresql-backup: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:20:10 +0000
Message-ID: <343796.patch.3a5058d2f628@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/3a5058d2f628dbd8801d720e8d692f995a28ca80
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/postgresql-backup.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/backup/postgresql-backup.nix b/nixos/modules/services/backup/postgresql-backup.nix
index 3302375c7889..79890e4bff3a 100644
--- a/nixos/modules/services/backup/postgresql-backup.nix
+++ b/nixos/modules/services/backup/postgresql-backup.nix
@@ -156,9 +156,10 @@ in {
       ];
     }
     (lib.mkIf cfg.enable {
-      systemd.tmpfiles.rules = [
-        "d '${cfg.location}' 0700 postgres - - -"
-      ];
+      systemd.tmpfiles.settings."10-postgresql-backup".${cfg.location}.d = {
+        user = "postgres";
+        mode = "0700";
+      };
     })
     (lib.mkIf (cfg.enable && cfg.backupAll) {
       systemd.services.postgresqlBackup =
