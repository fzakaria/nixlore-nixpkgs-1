From: "Wietse de Vries" <wietsedvries@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mautrix-whatsapp: upgrade default config to 0.11.0
Date: Tue, 22 Oct 2024 10:11:56 +0000
Message-ID: <350448.patch.e8f78bea3ce8@nixpkgs.nixlore.dev>
In-Reply-To: <350448@nixpkgs.nixlore.dev>
References: <350448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350448/commits/e8f78bea3ce8c4ca62fbfb02327b5596a14ff3eb
X-GitHub-Login: wietsedv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/matrix/mautrix-whatsapp.nix      | 45 ++++++++++---------
 1 file changed, 25 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
index 89bf7f9e9fac..b995bc3a7033 100644
--- a/nixos/modules/services/matrix/mautrix-whatsapp.nix
+++ b/nixos/modules/services/matrix/mautrix-whatsapp.nix
@@ -14,27 +14,31 @@
 
   mkDefaults = lib.mapAttrsRecursive (n: v: lib.mkDefault v);
   defaultConfig = {
+    database = {
+      type = "sqlite3-fk-wal";
+      uri = "file:${dataDir}/mautrix-whatsapp.db?_txlock=immediate";
+    };
     homeserver.address = "http://localhost:8448";
     appservice = {
       hostname = "[::]";
       port = appservicePort;
-      database.type = "sqlite3";
-      database.uri = "${dataDir}/mautrix-whatsapp.db";
       id = "whatsapp";
       bot.username = "whatsappbot";
       bot.displayname = "WhatsApp Bridge Bot";
       as_token = "";
       hs_token = "";
+      username_template = "whatsapp_{{.}}";
     };
+    network.displayname_template = "{{if .BusinessName}}{{.BusinessName}}{{else if .PushName}}{{.PushName}}{{else}}{{.JID}}{{end}} (WA)";
     bridge = {
-      username_template = "whatsapp_{{.}}";
-      displayname_template = "{{if .BusinessName}}{{.BusinessName}}{{else if .PushName}}{{.PushName}}{{else}}{{.JID}}{{end}} (WA)";
-      double_puppet_server_map = {};
-      login_shared_secret_map = {};
       command_prefix = "!wa";
       permissions."*" = "relay";
       relay.enabled = true;
     };
+    double_puppet = {
+      servers = {};
+      secrets = {};
+    };
     logging = {
       min_level = "info";
       writers = lib.singleton {
@@ -60,32 +64,33 @@ in {
         instead of this world-readable attribute set.
       '';
       example = {
+        database = {
+          type = "postgres";
+          uri = "postgresql:///mautrix_whatsapp?host=/run/postgresql";
+        };
         appservice = {
-          database = {
-            type = "postgres";
-            uri = "postgresql:///mautrix_whatsapp?host=/run/postgresql";
-          };
           id = "whatsapp";
           ephemeral_events = false;
         };
-        bridge = {
+        network = {
           history_sync = {
             request_full_sync = true;
           };
+        };
+        bridge = {
           private_chat_portal_meta = true;
-          mute_bridging = true;
-          encryption = {
-            allow = true;
-            default = true;
-            require = true;
-          };
-          provisioning = {
-            shared_secret = "disable";
-          };
           permissions = {
             "example.com" = "user";
           };
         };
+        provisioning = {
+          shared_secret = "disable";
+        };
+        encryption = {
+          allow = true;
+          default = true;
+          require = true;
+        };
       };
     };
     environmentFile = lib.mkOption {
