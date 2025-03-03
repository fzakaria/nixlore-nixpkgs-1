From: "kyle" <kyle@nocturnalnerd.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/discourse: bug fix
Date: Mon, 03 Mar 2025 00:25:12 +0000
Message-ID: <386519.patch.1e392bf56b6c@nixpkgs.nixlore.dev>
In-Reply-To: <386519@nixpkgs.nixlore.dev>
References: <386519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386519/commits/1e392bf56b6cf062997365bbeb3f996670562491
X-GitHub-Login: kr-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/375168
databaseActuallyCreateLocally controls the discourse-postgresql.service
when true but when false discourse.service still depends on it when it
doesn't exist.
---
 nixos/modules/services/web-apps/discourse.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-apps/discourse.nix b/nixos/modules/services/web-apps/discourse.nix
index 1d7b3c2ff7be..36eb56c08793 100644
--- a/nixos/modules/services/web-apps/discourse.nix
+++ b/nixos/modules/services/web-apps/discourse.nix
@@ -728,17 +728,22 @@ in
 
     systemd.services.discourse = {
       wantedBy = [ "multi-user.target" ];
-      after = [
-        "redis-discourse.service"
-        "postgresql.service"
-        "discourse-postgresql.service"
-      ];
+      after =
+        [
+          "redis-discourse.service"
+          "postgresql.service"
+        ]
+        ++ lib.optionals databaseActuallyCreateLocally [
+          "discourse-postgresql.service"
+        ];
       bindsTo =
         [
           "redis-discourse.service"
         ]
-        ++ lib.optionals (cfg.database.host == null) [
+        ++ lib.optionals (config.services.postgresql.enable) [
           "postgresql.service"
+        ]
+        ++ lib.optionals databaseActuallyCreateLocally [
           "discourse-postgresql.service"
         ];
       path = cfg.package.runtimeDeps ++ [
