From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/90] services.mysql: on create initial databases add savety statement 'IF NOT EXISTS' for edgecases
Date: Thu, 13 Mar 2025 03:11:42 +0000
Message-ID: <389419.patch.5e785bc77086@nixpkgs.nixlore.dev>
In-Reply-To: <389419@nixpkgs.nixlore.dev>
References: <389419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389419/commits/5e785bc77086b43d775f6822f2ae17d7eae6c752
X-GitHub-Login: 0xTheFr34k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/mysql.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index 488c02fef139..d1be22d30037 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -423,7 +423,7 @@ in
               # Create initial databases
               if ! test -e "${cfg.dataDir}/${database.name}"; then
                   echo "Creating initial database: ${database.name}"
-                  ( echo 'create database `${database.name}`;'
+                  ( echo 'CREATE DATABASE IF NOT EXISTS `${database.name}`;'
 
                     ${lib.optionalString (database.schema != null) ''
                     echo 'use `${database.name}`;'
