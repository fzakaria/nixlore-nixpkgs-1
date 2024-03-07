From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] nixosTests.postgresql-wal-receiver: remove left-over v12 conditionals
Date: Thu, 07 Mar 2024 08:30:21 +0000
Message-ID: <293996.patch.67510f6baacd@nixpkgs.nixlore.dev>
In-Reply-To: <293996@nixpkgs.nixlore.dev>
References: <293996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293996/commits/67510f6baacdcb005d106fbc1f22e4f7e343a410
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't have postgresql < 12 in nixpkgs anymore.
---
 nixos/tests/postgresql-wal-receiver.nix | 23 ++++++++---------------
 1 file changed, 8 insertions(+), 15 deletions(-)

diff --git a/nixos/tests/postgresql-wal-receiver.nix b/nixos/tests/postgresql-wal-receiver.nix
index 33c3945f0f79..ab2ab4ad0d4f 100644
--- a/nixos/tests/postgresql-wal-receiver.nix
+++ b/nixos/tests/postgresql-wal-receiver.nix
@@ -24,11 +24,8 @@ let
       replicationConn = "postgresql://${replicationUser}@localhost";
       baseBackupDir = "/tmp/pg_basebackup";
       walBackupDir = "/tmp/pg_wal";
-      atLeast12 = lib.versionAtLeast pkg.version "12.0";
 
-      recoveryFile = if atLeast12
-          then pkgs.writeTextDir "recovery.signal" ""
-          else pkgs.writeTextDir "recovery.conf" "restore_command = 'cp ${walBackupDir}/%f %p'";
+      recoveryFile = pkgs.writeTextDir "recovery.signal" "";
 
     in makeTest {
       name = "postgresql-wal-receiver-${pkg.name}";
@@ -38,17 +35,13 @@ let
         services.postgresql = {
           package = pkg;
           enable = true;
-          settings = lib.mkMerge [
-            {
-              wal_level = "archive"; # alias for replica on pg >= 9.6
-              max_wal_senders = 10;
-              max_replication_slots = 10;
-            }
-            (lib.mkIf atLeast12 {
-              restore_command = "cp ${walBackupDir}/%f %p";
-              recovery_end_command = "touch recovery.done";
-            })
-          ];
+          settings = {
+            max_replication_slots = 10;
+            max_wal_senders = 10;
+            recovery_end_command = "touch recovery.done";
+            restore_command = "cp ${walBackupDir}/%f %p";
+            wal_level = "archive"; # alias for replica on pg >= 9.6
+          };
           authentication = ''
             host replication ${replicationUser} all trust
           '';
