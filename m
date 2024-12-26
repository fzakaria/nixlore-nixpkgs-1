From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/borgmatic: default to the correct user when username is configured
Date: Thu, 26 Dec 2024 01:13:05 +0000
Message-ID: <368229.patch.1f29ecc04159@nixpkgs.nixlore.dev>
In-Reply-To: <368229@nixpkgs.nixlore.dev>
References: <368229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368229/commits/1f29ecc04159e87bce26eb1851bc52e06aa475e1
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/borgmatic.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/backup/borgmatic.nix b/nixos/modules/services/backup/borgmatic.nix
index 82fd8607cea6..ced1383193b0 100644
--- a/nixos/modules/services/backup/borgmatic.nix
+++ b/nixos/modules/services/backup/borgmatic.nix
@@ -16,11 +16,17 @@ let
     // {
       postgresql_databases = map (
         d:
+        let
+          as_user = if d ? username then "${pkgs.sudo}/bin/sudo -u ${d.username} " else "";
+        in
         {
           pg_dump_command =
-            if d.name == "all" then "${postgresql}/bin/pg_dumpall" else "${postgresql}/bin/pg_dump";
-          pg_restore_command = "${postgresql}/bin/pg_restore";
-          psql_command = "${postgresql}/bin/psql";
+            if d.name == "all" then
+              "${as_user}${postgresql}/bin/pg_dumpall"
+            else
+              "${as_user}${postgresql}/bin/pg_dump";
+          pg_restore_command = "${as_user}${postgresql}/bin/pg_restore";
+          psql_command = "${as_user}${postgresql}/bin/psql";
         }
         // d
       ) (s.postgresql_databases or [ ]);
