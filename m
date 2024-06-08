From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zabbix-proxy: fix option default
Date: Sat, 08 Jun 2024 13:42:47 +0000
Message-ID: <318282.patch.c323ea63f01d@nixpkgs.nixlore.dev>
In-Reply-To: <318282@nixpkgs.nixlore.dev>
References: <318282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318282/commits/c323ea63f01d53ad9c1a58fa163a1353110056d8
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently I forgot to test this one while developing
5142b7afa88db6ccec229521ad96df4419f6abe4 ("nixos/postgresql: turn
settings into a submodule").

Apologies!
---
 nixos/modules/services/monitoring/zabbix-proxy.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/zabbix-proxy.nix b/nixos/modules/services/monitoring/zabbix-proxy.nix
index 7fa471b6404a..dec403df85ea 100644
--- a/nixos/modules/services/monitoring/zabbix-proxy.nix
+++ b/nixos/modules/services/monitoring/zabbix-proxy.nix
@@ -103,7 +103,7 @@ in
 
         port = mkOption {
           type = types.port;
-          default = if cfg.database.type == "mysql" then mysql.port else pgsql.services.port;
+          default = if cfg.database.type == "mysql" then mysql.port else pgsql.settings.port;
           defaultText = literalExpression ''
             if config.${opt.database.type} == "mysql"
             then config.${options.services.mysql.port}
