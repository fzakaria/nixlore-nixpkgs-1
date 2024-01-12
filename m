From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/gitlab: fix database config when no passwordfile is defined"
Date: Fri, 12 Jan 2024 01:01:25 +0000
Message-ID: <280393.patch.d2b160a3bf7b@nixpkgs.nixlore.dev>
In-Reply-To: <280393@nixpkgs.nixlore.dev>
References: <280393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280393/commits/d2b160a3bf7b8193e9ea99687c2b9a7bc2a833d9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d4e9e3c6ccb3127c80d6486194a6ce4ea0beb853)
---
 nixos/modules/services/misc/gitlab.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index 954defbcc4dd..32c3c858433c 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -1383,7 +1383,6 @@ in {
               ''
               else ''
                 jq <${pkgs.writeText "database.yml" (builtins.toJSON databaseConfig)} \
-                   '${if lib.versionAtLeast (lib.getVersion cfg.packages.gitlab) "15.9" then ".production.main as $main | del(.production.main) | .production |= {main: $main} + ." else ""}' \
                    >'${cfg.statePath}/config/database.yml'
               ''
             }
