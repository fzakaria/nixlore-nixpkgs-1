From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/vector: dnstap: Add ClickHouse to test
Date: Mon, 16 Jun 2025 12:25:57 +0000
Message-ID: <417234.patch.7fa5759092b8@nixpkgs.nixlore.dev>
In-Reply-To: <417234@nixpkgs.nixlore.dev>
References: <417234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417234/commits/7fa5759092b88e0924984ef3076c2ac437679b91
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/vector/dnstap.nix | 167 ++++++++++++++++++++++++++++------
 1 file changed, 138 insertions(+), 29 deletions(-)

diff --git a/nixos/tests/vector/dnstap.nix b/nixos/tests/vector/dnstap.nix
index 5612dc3a6c03..02d40907f8af 100644
--- a/nixos/tests/vector/dnstap.nix
+++ b/nixos/tests/vector/dnstap.nix
@@ -8,6 +8,40 @@ in
   meta.maintainers = [ pkgs.lib.maintainers.happysalada ];
 
   nodes = {
+    clickhouse =
+      { config, pkgs, ... }:
+      {
+        networking.firewall.allowedTCPPorts = [ 6000 ];
+
+        services.vector = {
+          enable = true;
+
+          settings = {
+            sources = {
+              vector_dnstap_source = {
+                type = "vector";
+                address = "[::]:6000";
+              };
+            };
+
+            sinks = {
+              clickhouse = {
+                type = "clickhouse";
+                inputs = [
+                  "vector_dnstap_source"
+                ];
+                endpoint = "http://localhost:8123";
+                database = "dnstap";
+                table = "records";
+                date_time_best_effort = true;
+              };
+            };
+          };
+        };
+
+        services.clickhouse.enable = true;
+      };
+
     unbound =
       { config, pkgs, ... }:
       {
@@ -37,6 +71,12 @@ in
                   codec = "json";
                 };
               };
+
+              vector_dnstap_sink = {
+                type = "vector";
+                inputs = [ "dnstap" ];
+                address = "clickhouse:6000";
+              };
             };
           };
         };
@@ -99,33 +139,102 @@ in
       };
   };
 
-  testScript = ''
-    unbound.wait_for_unit("unbound")
-    unbound.wait_for_unit("vector")
-
-    unbound.wait_until_succeeds(
-      "journalctl -o cat -u vector.service | grep 'Socket permissions updated to 0o770'"
-    )
-    unbound.wait_until_succeeds(
-      "journalctl -o cat -u vector.service | grep 'component_type=dnstap' | grep 'Listening... path=\"${dnstapSocket}\"'"
-    )
-
-    unbound.wait_for_file("${dnstapSocket}")
-    unbound.succeed("test 770 -eq $(stat -c '%a' ${dnstapSocket})")
-
-    dnsclient.systemctl("start network-online.target")
-    dnsclient.wait_for_unit("network-online.target")
-    dnsclient.succeed(
-      "dig @unbound test.local"
-    )
-
-    unbound.wait_for_file("/var/lib/vector/logs.log")
-
-    unbound.wait_until_succeeds(
-      "grep ClientQuery /var/lib/vector/logs.log | grep '\"domainName\":\"test.local.\"' | grep '\"rcodeName\":\"NoError\"'"
-    )
-    unbound.wait_until_succeeds(
-      "grep ClientResponse /var/lib/vector/logs.log | grep '\"domainName\":\"test.local.\"' | grep '\"rData\":\"192.168.123.5\"'"
-    )
-  '';
+  testScript =
+    let
+      # work around quote/substitution complexity by Nix, Perl, bash and SQL.
+      databaseDDL = pkgs.writeText "database.sql" "CREATE DATABASE IF NOT EXISTS dnstap";
+
+      tableDDL = pkgs.writeText "table.sql" ''
+        CREATE TABLE IF NOT EXISTS dnstap.records (
+          timestamp DateTime64(6),
+          dataType LowCardinality(String),
+          dataTypeId UInt8,
+          messageType LowCardinality(String),
+          messageTypeId UInt8,
+          requestData Nullable(JSON),
+          responseData Nullable(JSON),
+          responsePort UInt16,
+          serverId LowCardinality(String),
+          serverVersion LowCardinality(String),
+          socketFamily LowCardinality(String),
+          socketProtocol LowCardinality(String),
+          sourceAddress String,
+          sourcePort UInt16,
+        )
+        ENGINE = MergeTree()
+        ORDER BY (serverId, timestamp)
+        PARTITION BY toYYYYMM(timestamp)
+      '';
+
+      tableView = pkgs.writeText "view.sql" ''
+        CREATE MATERIALIZED VIEW dnstap.domains_view (
+          timestamp DateTime64(6),
+          serverId LowCardinality(String),
+          domain String,
+          record_type LowCardinality(String)
+        )
+        ENGINE = MergeTree()
+        PARTITION BY toYYYYMM(timestamp)
+        ORDER BY (serverId, timestamp)
+        POPULATE AS
+        SELECT
+          timestamp,
+          serverId,
+          JSONExtractString(requestData.question[1]::String, 'domainName') as domain,
+          JSONExtractString(requestData.question[1]::String, 'questionType') as record_type
+        FROM dnstap.records
+        WHERE messageTypeId = 5 # ClientQuery
+      '';
+
+      selectQuery = pkgs.writeText "select.sql" ''
+        SELECT
+          domain,
+          count(domain)
+        FROM dnstap.domains_view
+        GROUP BY domain
+      '';
+    in
+    ''
+      clickhouse.wait_for_unit("clickhouse")
+      clickhouse.wait_for_open_port(6000)
+      clickhouse.wait_for_open_port(8123)
+
+      clickhouse.succeed(
+        "cat ${databaseDDL} | clickhouse-client",
+        "cat ${tableDDL} | clickhouse-client",
+        "cat ${tableView} | clickhouse-client",
+      )
+
+      unbound.wait_for_unit("unbound")
+      unbound.wait_for_unit("vector")
+
+      unbound.wait_until_succeeds(
+        "journalctl -o cat -u vector.service | grep 'Socket permissions updated to 0o770'"
+      )
+      unbound.wait_until_succeeds(
+        "journalctl -o cat -u vector.service | grep 'component_type=dnstap' | grep 'Listening... path=\"${dnstapSocket}\"'"
+      )
+
+      unbound.wait_for_file("${dnstapSocket}")
+      unbound.succeed("test 770 -eq $(stat -c '%a' ${dnstapSocket})")
+
+      dnsclient.systemctl("start network-online.target")
+      dnsclient.wait_for_unit("network-online.target")
+      dnsclient.succeed(
+        "dig @unbound test.local"
+      )
+
+      unbound.wait_for_file("/var/lib/vector/logs.log")
+
+      unbound.wait_until_succeeds(
+        "grep ClientQuery /var/lib/vector/logs.log | grep '\"domainName\":\"test.local.\"' | grep '\"rcodeName\":\"NoError\"'"
+      )
+      unbound.wait_until_succeeds(
+        "grep ClientResponse /var/lib/vector/logs.log | grep '\"domainName\":\"test.local.\"' | grep '\"rData\":\"192.168.123.5\"'"
+      )
+
+      clickhouse.log(clickhouse.wait_until_succeeds(
+        "cat ${selectQuery} | clickhouse-client | grep 'test.local.'"
+      ))
+    '';
 }
