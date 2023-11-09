From: "Alex Jackson" <contact@ajaxbits.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/modules/services/web-apps/miniflux: add CREATE permissions for dbUser
Date: Thu, 09 Nov 2023 18:02:19 +0000
Message-ID: <266511.patch.31bbd8b76c90@nixpkgs.nixlore.dev>
In-Reply-To: <266511@nixpkgs.nixlore.dev>
References: <266511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266511/commits/31bbd8b76c900cadd8cc86f039af24bf27930db0
X-GitHub-Login: ajaxbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 23.11 and above, services.postgresql is going to default to
PostgreSQL 15.

Postgres 15 removes CREATE permissions for all users on the public
schema.

Miniflux needs CREATE permissions in order to do migrations. We add that
back here by giving ${dbUser} ownership of the ${dbName} database.

Co-authored-by: Bruno BELANYI <bruno@belanyi.fr>
---
 nixos/modules/services/web-apps/miniflux.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
index 3374c746ad3d..9035e34a79b7 100644
--- a/nixos/modules/services/web-apps/miniflux.nix
+++ b/nixos/modules/services/web-apps/miniflux.nix
@@ -13,6 +13,7 @@ let
   preStart = pkgs.writeScript "miniflux-pre-start" ''
     #!${pkgs.runtimeShell}
     ${pgbin}/psql "${dbName}" -c "CREATE EXTENSION IF NOT EXISTS hstore"
+    ${pgbin}/psql "${dbName}" -c "ALTER DATABASE ${dbName} OWNER TO ${dbUser};"
   '';
 in
 
