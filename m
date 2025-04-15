From: "rowan amber-jones" <roarch@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] format
Date: Tue, 15 Apr 2025 13:49:43 +0000
Message-ID: <398871.patch.8e520744f9c4@nixpkgs.nixlore.dev>
In-Reply-To: <398871@nixpkgs.nixlore.dev>
References: <398871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398871/commits/8e520744f9c419361ae62e524240dd7a8a67e8b9
X-GitHub-Login: mushrowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/restic.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index 6f5c41623cf5..45dedc2cf6eb 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -1,5 +1,5 @@
 {
-config,
+  config,
   lib,
   pkgs,
   utils,
@@ -375,7 +375,9 @@ in
               b: (b.paths != null && b.paths != [ ]) || (b.dynamicFilesFrom != null && b.dynamicFilesFrom != [ ]);
             commandBackup = b: (b.command != [ ]);
           in
-          !lib.any (backup: (fileBackup backup && commandBackup backup)) (lib.attrValues config.services.restic.backups);
+          !lib.any (backup: (fileBackup backup && commandBackup backup)) (
+            lib.attrValues config.services.restic.backups
+          );
         message = "services.restic.backups.<name>: command is mutually exclusive with paths and dynamicFilesFrom";
       }
     ];
