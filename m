From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/onlyoffice: don't drop database on start
Date: Fri, 14 Jun 2024 17:01:37 +0000
Message-ID: <319858.patch.5c333eccd657@nixpkgs.nixlore.dev>
In-Reply-To: <319858@nixpkgs.nixlore.dev>
References: <319858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319858/commits/5c333eccd657c5293b0ae9baad8c093f5b0713bc
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If nextcloud is down, or the changes can otherwise not be saved back
to nextcloud (e.g. because of [1]), the onlyoffice database contains
_all the user data_ and should absolutely not be dropped on startup!

[1]: https://github.com/ONLYOFFICE/onlyoffice-nextcloud/issues/931
---
 nixos/modules/services/web-apps/onlyoffice.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-apps/onlyoffice.nix b/nixos/modules/services/web-apps/onlyoffice.nix
index 545ca68ccaac..b6878fb24dad 100644
--- a/nixos/modules/services/web-apps/onlyoffice.nix
+++ b/nixos/modules/services/web-apps/onlyoffice.nix
@@ -250,12 +250,7 @@ in
               .rabbitmq.url = "${cfg.rabbitmqUrl}"
               ' /run/onlyoffice/config/default.json | sponge /run/onlyoffice/config/default.json
 
-            if psql -d onlyoffice -c "SELECT 'task_result'::regclass;" >/dev/null; then
-              psql -f ${cfg.package}/var/www/onlyoffice/documentserver/server/schema/postgresql/removetbl.sql
-              psql -f ${cfg.package}/var/www/onlyoffice/documentserver/server/schema/postgresql/createdb.sql
-            else
-              psql -f ${cfg.package}/var/www/onlyoffice/documentserver/server/schema/postgresql/createdb.sql
-            fi
+            psql -f ${cfg.package}/var/www/onlyoffice/documentserver/server/schema/postgresql/createdb.sql
           '';
         in
         {
