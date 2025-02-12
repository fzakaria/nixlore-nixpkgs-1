From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] services.mysql: make sql statements consistent uppercase
Date: Wed, 12 Feb 2025 02:21:19 +0000
Message-ID: <381333.patch.e00090dddf76@nixpkgs.nixlore.dev>
In-Reply-To: <381333@nixpkgs.nixlore.dev>
References: <381333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381333/commits/e00090dddf76e21568b5c316f35713625c1d0b65
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/mysql.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index f30bcb65c0ec..a43482393641 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -469,7 +469,7 @@ in
                     ( echo 'CREATE DATABASE IF NOT EXISTS `${database.name}`;'
 
                       ${lib.optionalString (database.schema != null) ''
-                        echo 'use `${database.name}`;'
+                        echo 'USE `${database.name}`;'
 
                         # TODO: this silently falls through if database.schema does not exist,
                         # we should catch this somehow and exit, but can't do it here because we're in a subshell.
@@ -488,7 +488,7 @@ in
               ${lib.optionalString (cfg.replication.role == "master") ''
                 # Set up the replication master
 
-                ( echo "use mysql;"
+                ( echo "USE mysql;"
                   echo "CREATE USER '${cfg.replication.masterUser}'@'${cfg.replication.slaveHost}' IDENTIFIED WITH mysql_native_password;"
                   echo "SET PASSWORD FOR '${cfg.replication.masterUser}'@'${cfg.replication.slaveHost}' = PASSWORD('${cfg.replication.masterPassword}');"
                   echo "GRANT REPLICATION SLAVE ON *.* TO '${cfg.replication.masterUser}'@'${cfg.replication.slaveHost}';"
@@ -498,9 +498,9 @@ in
               ${lib.optionalString (cfg.replication.role == "slave") ''
                 # Set up the replication slave
 
-                ( echo "stop slave;"
-                  echo "change master to master_host='${cfg.replication.masterHost}', master_user='${cfg.replication.masterUser}', master_password='${cfg.replication.masterPassword}';"
-                  echo "start slave;"
+                ( echo "STOP SLAVE;"
+                  echo "CHANGE MASTER TO MASTER_HOST='${cfg.replication.masterHost}', MASTER_USER='${cfg.replication.masterUser}', MASTER_PASSWORD='${cfg.replication.masterPassword}';"
+                  echo "START SLAVE;"
                 ) | ${cfg.package}/bin/mysql -u ${superUser} -N
               ''}
 
