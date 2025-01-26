From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] services.mysqlBackup: document why we need different dumpBinary paths
Date: Sun, 26 Jan 2025 21:49:39 +0000
Message-ID: <377134.patch.0932d53270d1@nixpkgs.nixlore.dev>
In-Reply-To: <377134@nixpkgs.nixlore.dev>
References: <377134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377134/commits/0932d53270d1417cf2b7012db38defae169f5faa
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/mysql-backup.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/backup/mysql-backup.nix b/nixos/modules/services/backup/mysql-backup.nix
index 7e6a0b76d08f..7a2e6df8a1be 100644
--- a/nixos/modules/services/backup/mysql-backup.nix
+++ b/nixos/modules/services/backup/mysql-backup.nix
@@ -8,6 +8,7 @@ let
   cfg = config.services.mysqlBackup;
   defaultUser = "mysqlbackup";
 
+  # Newer mariadb versions warn of the usage of 'mysqldump' and recommend 'mariadb-dump' (https://mariadb.com/kb/en/mysqldump/)
   dumpBinary =
     if
       (
