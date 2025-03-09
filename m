From: "nino" <nino.faivre@netc.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] updating #388414 to deduplicate PrivateNetwork condition
Date: Sun, 09 Mar 2025 11:19:31 +0000
Message-ID: <388414.patch.f587cc06edba@nixpkgs.nixlore.dev>
In-Reply-To: <388414@nixpkgs.nixlore.dev>
References: <388414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388414/commits/f587cc06edbac47bf3d6003601a9b5711502457b
X-GitHub-Login: ninofaivre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/paperless.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index 19aa24147935..c7a66bf9a99c 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -8,6 +8,7 @@ let
   # Don't start a redis instance if the user sets a custom redis connection
   enableRedis = !(cfg.settings ? PAPERLESS_REDIS);
   redisServer = config.services.redis.servers.paperless;
+  isDbLocal = !(cfg.settings ? PAPELESS_DBHOST) or (lib.hasPrefix "/" cfg.settings.PAPERLESS_DBHOST);
 
   env = {
     PAPERLESS_DATA_DIR = cfg.dataDir;
@@ -327,7 +328,7 @@ in
         inherit (cfg) user;
         inherit (config.users.users.${cfg.user}) group;
       };
-    in {
+    in
       "${cfg.dataDir}".d = defaultRule;
       "${cfg.mediaDir}".d = defaultRule;
       "${cfg.consumptionDir}".d = if cfg.consumptionDirIsPublic then { mode = "777"; } else defaultRule;
@@ -342,7 +343,7 @@ in
         ExecStart = "${cfg.package}/bin/celery --app paperless beat --loglevel INFO";
         Restart = "on-failure";
         LoadCredential = lib.optionalString (cfg.passwordFile != null) "PAPERLESS_ADMIN_PASSWORD:${cfg.passwordFile}";
-        PrivateNetwork = cfg.database.createLocally or (cfg.settings ? PAPERLESS_DBHOST == false); # defaultServiceConfig enables this by default, needs to be disabled for remote DBs
+        PrivateNetwork = isDbLocal; # defaultServiceConfig enables this by default, needs to be disabled for remote DBs
       };
       environment = env;
 
@@ -421,7 +422,7 @@ in
         User = cfg.user;
         ExecStart = "${cfg.package}/bin/paperless-ngx document_consumer";
         Restart = "on-failure";
-        PrivateNetwork = cfg.database.createLocally or (cfg.settings ? PAPERLESS_DBHOST == false); # defaultServiceConfig enables this by default, needs to be disabled for remote DBs
+        PrivateNetwork = isDbLocal; # defaultServiceConfig enables this by default, needs to be disabled for remote DBs
       };
       environment = env;
       # Allow the consumer to access the private /tmp directory of the server.
