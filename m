From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] services.mysqlBackup: nixfmt
Date: Thu, 12 Dec 2024 15:39:55 +0000
Message-ID: <364630.patch.917be2fef67d@nixpkgs.nixlore.dev>
In-Reply-To: <364630@nixpkgs.nixlore.dev>
References: <364630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364630/commits/917be2fef67d5bf8fa0567a5f3e192b968ae1cd7
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/mysql-backup.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/backup/mysql-backup.nix b/nixos/modules/services/backup/mysql-backup.nix
index 494871acb6d1..33dc1c35ebeb 100644
--- a/nixos/modules/services/backup/mysql-backup.nix
+++ b/nixos/modules/services/backup/mysql-backup.nix
@@ -93,7 +93,7 @@ in
               name: algo: "- For ${name}: ${toString algo.minLevel}-${toString algo.maxLevel}"
             ) compressionAlgs
           )}
-          
+
           :::{.note}
           If compression level is also specified in gzipOptions, the gzipOptions value will be overwritten
           :::
@@ -148,7 +148,9 @@ in
     # assert config to be correct
     assertions = [
       {
-        assertion = cfg.compressionLevel == null || selectedAlg.minLevel <= cfg.compressionLevel && cfg.compressionLevel <= selectedAlg.maxLevel;
+        assertion =
+          cfg.compressionLevel == null
+          || selectedAlg.minLevel <= cfg.compressionLevel && cfg.compressionLevel <= selectedAlg.maxLevel;
         message = "${cfg.compressionAlg} compression level must be between ${toString selectedAlg.minLevel} and ${toString selectedAlg.maxLevel}";
       }
     ];
