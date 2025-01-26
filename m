From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] services.mysqlBackup: add assertion that all databases in singleTransaction must be included in the databases option
Date: Sun, 26 Jan 2025 21:49:38 +0000
Message-ID: <377134.patch.16553f2c8363@nixpkgs.nixlore.dev>
In-Reply-To: <377134@nixpkgs.nixlore.dev>
References: <377134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377134/commits/16553f2c836371d3fab643be15549bceab93da85
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/mysql-backup.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/backup/mysql-backup.nix b/nixos/modules/services/backup/mysql-backup.nix
index ffa9af5ded79..7e6a0b76d08f 100644
--- a/nixos/modules/services/backup/mysql-backup.nix
+++ b/nixos/modules/services/backup/mysql-backup.nix
@@ -175,6 +175,12 @@ in
           || selectedAlg.minLevel <= cfg.compressionLevel && cfg.compressionLevel <= selectedAlg.maxLevel;
         message = "${cfg.compressionAlg} compression level must be between ${toString selectedAlg.minLevel} and ${toString selectedAlg.maxLevel}";
       }
+      {
+        assertion =
+          !(lib.isList cfg.singleTransaction)
+          || lib.all (db: lib.elem db cfg.databases) cfg.singleTransaction;
+        message = "All databases in singleTransaction must be included in the databases option";
+      }
     ];
 
     # ensure unix user to be used to perform backup exist.
