From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/elasticsearch: add options user and group
Date: Thu, 04 Jul 2024 22:37:16 +0000
Message-ID: <324692.patch.2ce012f2b963@nixpkgs.nixlore.dev>
In-Reply-To: <324692@nixpkgs.nixlore.dev>
References: <324692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324692/commits/2ce012f2b963a04bc7bbb9cf78a2706f6d7b0926
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/search/elasticsearch.nix | 31 ++++++++++++++-----
 1 file changed, 24 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/search/elasticsearch.nix b/nixos/modules/services/search/elasticsearch.nix
index 5d471d670d53..5587afd8f271 100644
--- a/nixos/modules/services/search/elasticsearch.nix
+++ b/nixos/modules/services/search/elasticsearch.nix
@@ -157,6 +157,18 @@ in
       default = true;
     };
 
+    user = mkOption {
+      type = types.str;
+      default = "elasticsearch";
+      description = "User account under which Elasticsearch runs.";
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = "elasticsearch";
+      description = "Group account under which Elasticsearch runs.";
+    };
+
   };
 
   ###### implementation
@@ -175,7 +187,8 @@ in
       };
       serviceConfig = {
         ExecStart = "${cfg.package}/bin/elasticsearch ${toString cfg.extraCmdLineOptions}";
-        User = "elasticsearch";
+        User = cfg.user;
+        Group = cfg.group;
         PermissionsStartOnly = true;
         LimitNOFILE = "1024000";
         Restart = "always";
@@ -230,12 +243,16 @@ in
     environment.systemPackages = [ cfg.package ];
 
     users = {
-      groups.elasticsearch.gid = config.ids.gids.elasticsearch;
-      users.elasticsearch = {
-        uid = config.ids.uids.elasticsearch;
-        description = "Elasticsearch daemon user";
-        home = cfg.dataDir;
-        group = "elasticsearch";
+      groups = optionalAttrs (cfg.group == "elasticsearch") {
+        elasticsearch.gid = config.ids.gids.elasticsearch;
+      };
+      users = optionalAttrs (cfg.user == "elasticsearch") {
+        elasticsearch = {
+          uid = config.ids.uids.elasticsearch;
+          description = "Elasticsearch daemon user";
+          home = cfg.dataDir;
+          group = cfg.group;
+        };
       };
     };
   };
