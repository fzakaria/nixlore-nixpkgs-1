From: "Matthias vom Bruch" <matthias.vombruch@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meilisearch: allow configuring datadir
Date: Sun, 29 Dec 2024 19:20:35 +0000
Message-ID: <369216.patch.d07257638e51@nixpkgs.nixlore.dev>
In-Reply-To: <369216@nixpkgs.nixlore.dev>
References: <369216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369216/commits/d07257638e513e02147d21dbae55bbb8e167cb67
X-GitHub-Login: MatthiasvB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/search/meilisearch.nix | 35 ++++++++++++++-----
 1 file changed, 27 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/search/meilisearch.nix b/nixos/modules/services/search/meilisearch.nix
index 0194a658c0d3..33c054955b49 100644
--- a/nixos/modules/services/search/meilisearch.nix
+++ b/nixos/modules/services/search/meilisearch.nix
@@ -61,6 +61,15 @@ in
       type = with lib.types; nullOr path;
     };
 
+    dataDir = lib.mkOption {
+      description = ''
+        Location where meilisearch should persist its data. If not set, systemd's "dynamic user
+        defaults" will be used, which means /var/lib/meilisearch
+      '';
+      default = "/var/lib/meilisearch";
+      type = lib.types.path;
+    };
+
     noAnalytics = lib.mkOption {
       description = ''
         Deactivates analytics.
@@ -148,26 +157,36 @@ in
     # used to restore dumps
     environment.systemPackages = [ cfg.package ];
 
+    systemd.tmpfiles.rules = [
+      "d '${cfg.dataDir}' - meilisearch meilisearch - -"
+    ];
+
     systemd.services.meilisearch = {
       description = "MeiliSearch daemon";
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
+
       environment = {
-        MEILI_DB_PATH = "/var/lib/meilisearch";
+        MEILI_DB_PATH = cfg.dataDir;
         MEILI_HTTP_ADDR = "${cfg.listenAddress}:${toString cfg.listenPort}";
         MEILI_NO_ANALYTICS = lib.boolToString cfg.noAnalytics;
         MEILI_ENV = cfg.environment;
-        MEILI_DUMP_DIR = "/var/lib/meilisearch/dumps";
+        MEILI_DUMP_DIR = "${cfg.dataDir}/dumps";
         MEILI_LOG_LEVEL = cfg.logLevel;
         MEILI_MAX_INDEX_SIZE = cfg.maxIndexSize;
         MEILI_EXPERIMENTAL_DUMPLESS_UPGRADE = lib.boolToString cfg.dumplessUpgrade;
       };
-      serviceConfig = {
-        ExecStart = "${cfg.package}/bin/meilisearch";
-        DynamicUser = true;
-        StateDirectory = "meilisearch";
-        EnvironmentFile = lib.mkIf (cfg.masterKeyEnvironmentFile != null) cfg.masterKeyEnvironmentFile;
-      };
+      serviceConfig =
+        {
+          ExecStart = "${cfg.package}/bin/meilisearch";
+          DynamicUser = true;
+          EnvironmentFile = lib.mkIf (cfg.masterKeyEnvironmentFile != null) cfg.masterKeyEnvironmentFile;
+        }
+        // {
+          ReadWritePaths = lib.mkIf (cfg.dataDir != null) [
+            cfg.dataDir
+          ];
+        };
     };
   };
 }
