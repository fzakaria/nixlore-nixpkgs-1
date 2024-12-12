From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] services.mysqlBackup: apply markdown to description
Date: Thu, 12 Dec 2024 15:39:53 +0000
Message-ID: <364630.patch.710b189b1477@nixpkgs.nixlore.dev>
In-Reply-To: <364630@nixpkgs.nixlore.dev>
References: <364630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364630/commits/710b189b1477656abc6fed7172e12a9a865cce22
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Silvan Mosberger <github@infinisil.com>
---
 nixos/modules/services/backup/mysql-backup.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/backup/mysql-backup.nix b/nixos/modules/services/backup/mysql-backup.nix
index 9819c5bda443..494871acb6d1 100644
--- a/nixos/modules/services/backup/mysql-backup.nix
+++ b/nixos/modules/services/backup/mysql-backup.nix
@@ -90,10 +90,13 @@ in
           Compression level to use for ${lib.concatStringsSep ", " (lib.init (lib.attrNames compressionAlgs))} or ${lib.last (lib.attrNames compressionAlgs)}.
           ${lib.concatStringsSep "\n" (
             lib.mapAttrsToList (
-              name: algo: "  For ${name}: ${toString algo.minLevel}-${toString algo.maxLevel}"
+              name: algo: "- For ${name}: ${toString algo.minLevel}-${toString algo.maxLevel}"
             ) compressionAlgs
           )}
-          (note: if compression level is also specified in gzipOptions, the gzipOptions value will be overwritten)
+          
+          :::{.note}
+          If compression level is also specified in gzipOptions, the gzipOptions value will be overwritten
+          :::
         '';
       };
 
