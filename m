From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/paperless: add 'database.createLocally'
Date: Wed, 27 Nov 2024 12:29:23 +0000
Message-ID: <359563.patch.cf1f7c10f4a6@nixpkgs.nixlore.dev>
In-Reply-To: <359563@nixpkgs.nixlore.dev>
References: <359563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359563/commits/cf1f7c10f4a67b2e6ed648bf7d45e6f746d2917f
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/paperless.nix | 44 +++++++++++++++++++----
 1 file changed, 38 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index cbbd8b534504..b1401b1b470d 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -185,7 +185,6 @@ in
       '';
       example = {
         PAPERLESS_OCR_LANGUAGE = "deu+eng";
-        PAPERLESS_DBHOST = "/run/postgresql";
         PAPERLESS_CONSUMER_IGNORE_PATTERN = [ ".DS_STORE/*" "desktop.ini" ];
         PAPERLESS_OCR_USER_ARGS = {
           optimize = 1;
@@ -246,11 +245,37 @@ in
         ```
       '';
     };
+
+    database = {
+      createLocally = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Configure local PostgreSQL database server for Paperless.
+        '';
+      };
+    };
   };
 
   config = lib.mkIf cfg.enable {
     services.redis.servers.paperless.enable = lib.mkIf enableRedis true;
 
+    services.postgresql = lib.mkIf cfg.database.createLocally {
+      enable = true;
+      ensureDatabases = [ "paperless" ];
+      ensureUsers = [{
+        name = config.services.paperless.user;
+        ensureDBOwnership = true;
+      }];
+    };
+
+    services.paperless.settings = lib.mkIf cfg.database.createLocally {
+      PAPERLESS_DBENGINE = "postgresql";
+      PAPERLESS_DBHOST = "/run/postgresql";
+      PAPERLESS_DBNAME = "paperless";
+      PAPERLESS_DBUSER = "paperless";
+    };
+
     systemd.slices.system-paperless = {
       description = "Paperless Document Management System Slice";
       documentation = [ "https://docs.paperless-ngx.com" ];
@@ -318,13 +343,16 @@ in
           echo "$superuserState" > "$superuserStateFile"
         fi
       '';
-    } // lib.optionalAttrs enableRedis {
-      after = [ "redis-paperless.service" ];
+      requires = lib.optional cfg.database.createLocally "postgresql.service";
+      after = lib.optional enableRedis "redis-paperless.service"
+        ++ lib.optional cfg.database.createLocally "postgresql.service";
     };
 
     systemd.services.paperless-task-queue = {
       description = "Paperless Celery Workers";
-      after = [ "paperless-scheduler.service" ];
+      requires = lib.optional cfg.database.createLocally "postgresql.service";
+      after = [ "paperless-scheduler.service" ]
+        ++ lib.optional cfg.database.createLocally "postgresql.service";
       serviceConfig = defaultServiceConfig // {
         User = cfg.user;
         ExecStart = "${cfg.package}/bin/celery --app paperless worker --loglevel INFO";
@@ -342,7 +370,9 @@ in
       # Bind to `paperless-scheduler` so that the consumer never runs
       # during migrations
       bindsTo = [ "paperless-scheduler.service" ];
-      after = [ "paperless-scheduler.service" ];
+      requires = lib.optional cfg.database.createLocally "postgresql.service";
+      after = [ "paperless-scheduler.service" ]
+        ++ lib.optional cfg.database.createLocally "postgresql.service";
       serviceConfig = defaultServiceConfig // {
         User = cfg.user;
         ExecStart = "${cfg.package}/bin/paperless-ngx document_consumer";
@@ -359,7 +389,9 @@ in
       # Bind to `paperless-scheduler` so that the web server never runs
       # during migrations
       bindsTo = [ "paperless-scheduler.service" ];
-      after = [ "paperless-scheduler.service" ];
+      requires = lib.optional cfg.database.createLocally "postgresql.service";
+      after = [ "paperless-scheduler.service" ]
+        ++ lib.optional cfg.database.createLocally "postgresql.service";
       # Setup PAPERLESS_SECRET_KEY.
       # If this environment variable is left unset, paperless-ngx defaults
       # to a well-known value, which is insecure.
