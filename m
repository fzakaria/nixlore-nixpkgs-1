From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/vector: journald-clickhouse test:
Date: Tue, 01 Jul 2025 13:24:41 +0000
Message-ID: <421502.patch.680cd820a57a@nixpkgs.nixlore.dev>
In-Reply-To: <421502@nixpkgs.nixlore.dev>
References: <421502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421502/commits/680cd820a57afb71788e5eecaf7da52e3ff6e370
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Add boot_id to ORDER BY key
* Add ACL configuration to ClickHouse
---
 nixos/tests/vector/journald-clickhouse.nix | 60 ++++++++++++++++++++--
 1 file changed, 57 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/vector/journald-clickhouse.nix b/nixos/tests/vector/journald-clickhouse.nix
index b0ca516306ea..2cef987d5676 100644
--- a/nixos/tests/vector/journald-clickhouse.nix
+++ b/nixos/tests/vector/journald-clickhouse.nix
@@ -10,6 +10,7 @@ let
         m = {}
         m.app = .SYSLOG_IDENTIFIER
         m.host = .host
+        m.boot_id = ._BOOT_ID
         m.severity = to_int(.PRIORITY) ?? 0
         m.level = to_syslog_level(m.severity) ?? ""
         m.message = strip_ansi_escape_codes!(.message)
@@ -60,6 +61,11 @@ in
                   "vector_source"
                 ];
                 endpoint = "http://localhost:8123";
+                auth = {
+                  strategy = "basic";
+                  user = "vector";
+                  password = "helloclickhouseworld";
+                };
                 database = "journald";
                 table = "logs";
                 date_time_best_effort = true;
@@ -72,6 +78,48 @@ in
         services.clickhouse = {
           enable = true;
         };
+
+        # ACL configuration for Vector
+        environment = {
+          etc."clickhouse-server/users.d/vector.xml".text = ''
+            <clickhouse>
+              <users>
+                <vector>
+                  <password>helloclickhouseworld</password>
+
+                  <access_management>0</access_management>
+
+                  <quota>default</quota>
+                  <default_database>journald</default_database>
+
+                  <grants>
+                    <query>GRANT INSERT ON journald.logs</query>
+                  </grants>
+                </vector>
+              </users>
+            </clickhouse>
+          '';
+
+          # ACL configuration for read-only client
+          etc."clickhouse-server/users.d/grafana.xml".text = ''
+            <clickhouse>
+              <users>
+                <grafana>
+                  <password>helloclickhouseworld2</password>
+
+                  <access_management>0</access_management>
+
+                  <quota>default</quota>
+                  <default_database>journald</default_database>
+
+                  <grants>
+                    <query>GRANT SELECT ON journald.logs</query>
+                  </grants>
+                </grafana>
+              </users>
+            </clickhouse>
+          '';
+        };
       };
 
     vector =
@@ -108,11 +156,13 @@ in
       databaseDDL = pkgs.writeText "database.sql" "CREATE DATABASE IF NOT EXISTS journald";
 
       # https://clickhouse.com/blog/storing-log-data-in-clickhouse-fluent-bit-vector-open-telemetry
+      # ORDER BY advice: https://kb.altinity.com/engines/mergetree-table-engine-family/pick-keys/
       tableDDL = pkgs.writeText "table.sql" ''
         CREATE TABLE IF NOT EXISTS journald.logs (
           timestamp DateTime64(6),
-          app LowCardinality(String),
           host LowCardinality(String),
+          boot_id LowCardinality(String),
+          app LowCardinality(String),
           level LowCardinality(String),
           severity UInt8,
           message String,
@@ -120,7 +170,7 @@ in
           pid UInt32,
         )
         ENGINE = MergeTree()
-        ORDER BY (host, app, timestamp)
+        ORDER BY (host, boot_id, toStartOfHour(timestamp), app, timestamp)
         PARTITION BY toYYYYMM(timestamp)
       '';
 
@@ -148,8 +198,12 @@ in
           "journalctl -o cat -u vector.service | grep 'Vector has started'"
         )
 
+      clickhouse.fail(
+        "cat ${selectQuery} | clickhouse-client --user vector --password helloclickhouseworld | grep 2"
+      )
+
       clickhouse.wait_until_succeeds(
-        "cat ${selectQuery} | clickhouse-client | grep 2"
+        "cat ${selectQuery} | clickhouse-client --user grafana --password helloclickhouseworld2 | grep 2"
       )
     '';
 }
