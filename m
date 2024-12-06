From: "Kamillaova" <me@kamillaova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/postfixadmin: use `config.services.postgresql.settings.port` instead of old ...`postgresql.port`
Date: Fri, 06 Dec 2024 15:37:19 +0000
Message-ID: <362463.patch.a1226737a463@nixpkgs.nixlore.dev>
In-Reply-To: <362463@nixpkgs.nixlore.dev>
References: <362463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362463/commits/a1226737a4634f66faef991678cd2a99eb3f220f
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/postfixadmin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/postfixadmin.nix b/nixos/modules/services/mail/postfixadmin.nix
index 739141f614ce..0f453d24e52f 100644
--- a/nixos/modules/services/mail/postfixadmin.nix
+++ b/nixos/modules/services/mail/postfixadmin.nix
@@ -159,7 +159,7 @@ in
         set -euo pipefail
 
         PSQL() {
-            psql --port=${toString pgsql.port} "$@"
+            psql --port=${toString pgsql.settings.port} "$@"
         }
 
         PSQL -tAc "SELECT 1 FROM pg_database WHERE datname = '${cfg.database.dbname}'" | grep -q 1 || PSQL -tAc 'CREATE DATABASE "${cfg.database.dbname}" OWNER "${cfg.database.username}"'
