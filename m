From: "nino" <nino.faivre@netc.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/paperless: Update PrivateNetwork in case of using SQLite for paperless-scheduler & paperless-consumer
Date: Sun, 09 Mar 2025 11:19:30 +0000
Message-ID: <388414.patch.059b314165f6@nixpkgs.nixlore.dev>
In-Reply-To: <388414@nixpkgs.nixlore.dev>
References: <388414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388414/commits/059b314165f6266f25a7ef314937f07deca5e191
X-GitHub-Login: ninofaivre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When services.paperless.database.createLocally is set to false (the default) AND services.paperless.settings.PAPERLESS_DBHOST is not set, paperless uses SQLite (see https://docs.paperless-ngx.com/configuration/\#PAPERLESS_DBHOST). Currently, from the commit fe0b1ecf0a05895cee6b2ffd93ea9b8741e77c51, systemd.services.paperless-consumer.serviceConfig.PrivateNetwork & systemd.services.paperless-scheduler.serviceConfig.PrivateNetwork, is set to false if services.paperless.database.createLocally is not set to true. But, I think it should be set to true if services.paperless.settings.PAPERLESS_DBHOST is not set because I don't think the network is needed for SQLite. In fact maybe is would be even better to check for the presence of a starting / in PAPERLESS_DBHOST to check if it is a local path or not ?
---
 nixos/modules/services/misc/paperless.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index 7e5267d45428..19aa24147935 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -342,7 +342,7 @@ in
         ExecStart = "${cfg.package}/bin/celery --app paperless beat --loglevel INFO";
         Restart = "on-failure";
         LoadCredential = lib.optionalString (cfg.passwordFile != null) "PAPERLESS_ADMIN_PASSWORD:${cfg.passwordFile}";
-        PrivateNetwork = cfg.database.createLocally; # defaultServiceConfig enables this by default, needs to be disabled for remote DBs
+        PrivateNetwork = cfg.database.createLocally or (cfg.settings ? PAPERLESS_DBHOST == false); # defaultServiceConfig enables this by default, needs to be disabled for remote DBs
       };
       environment = env;
 
@@ -421,7 +421,7 @@ in
         User = cfg.user;
         ExecStart = "${cfg.package}/bin/paperless-ngx document_consumer";
         Restart = "on-failure";
-        PrivateNetwork = cfg.database.createLocally; # defaultServiceConfig enables this by default, needs to be disabled for remote DBs
+        PrivateNetwork = cfg.database.createLocally or (cfg.settings ? PAPERLESS_DBHOST == false); # defaultServiceConfig enables this by default, needs to be disabled for remote DBs
       };
       environment = env;
       # Allow the consumer to access the private /tmp directory of the server.
