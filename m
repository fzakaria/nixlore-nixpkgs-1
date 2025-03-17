From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] services.mysql: make sql statements consistent uppercase
Date: Mon, 17 Mar 2025 20:56:45 +0000
Message-ID: <390765.patch.75b69fb55e6f@nixpkgs.nixlore.dev>
In-Reply-To: <390765@nixpkgs.nixlore.dev>
References: <390765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390765/commits/75b69fb55e6f5bf0ee3f13b5fa7ecf4dc16b3aac
X-GitHub-Login: StoppingBuck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/mysql.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index d1be22d30037..3177b202b7a6 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -426,7 +426,7 @@ in
                   ( echo 'CREATE DATABASE IF NOT EXISTS `${database.name}`;'
 
                     ${lib.optionalString (database.schema != null) ''
-                    echo 'use `${database.name}`;'
+                    echo 'USE `${database.name}`;'
 
                     # TODO: this silently falls through if database.schema does not exist,
                     # we should catch this somehow and exit, but can't do it here because we're in a subshell.
@@ -457,9 +457,9 @@ in
               ''
                 # Set up the replication slave
 
-                ( echo "stop slave;"
-                  echo "change master to master_host='${cfg.replication.masterHost}', master_user='${cfg.replication.masterUser}', master_password='${cfg.replication.masterPassword}';"
-                  echo "start slave;"
+                ( echo "STOP SLAVE;"
+                  echo "CHANGE MASTER TO MASTER_HOST='${cfg.replication.masterHost}', MASTER_USER='${cfg.replication.masterUser}', MASTER_PASSWORD='${cfg.replication.masterPassword}';"
+                  echo "START SLAVE;"
                 ) | ${cfg.package}/bin/mysql -u ${superUser} -N
               ''}
 
