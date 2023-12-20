From: "Stefan Mielke" <stefan@tan3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mysql-backup: fix error when db name contains a dot
Date: Wed, 20 Dec 2023 09:01:56 +0000
Message-ID: <275594.patch.c442a189e754@nixpkgs.nixlore.dev>
In-Reply-To: <275594@nixpkgs.nixlore.dev>
References: <275594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275594/commits/c442a189e7548619caaeeafc8f9560c769d384ac
X-GitHub-Login: caplod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/mysql-backup.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/mysql-backup.nix b/nixos/modules/services/backup/mysql-backup.nix
index 7a2e6df8a1be..e54622b9ec05 100644
--- a/nixos/modules/services/backup/mysql-backup.nix
+++ b/nixos/modules/services/backup/mysql-backup.nix
@@ -204,7 +204,7 @@ in
         ensurePermissions =
           let
             privs = "SELECT, SHOW VIEW, TRIGGER, LOCK TABLES";
-            grant = db: lib.nameValuePair "${db}.*" privs;
+            grant = db: lib.nameValuePair "\\`${db}\\`.*" privs;
           in
           lib.listToAttrs (map grant cfg.databases);
       }
