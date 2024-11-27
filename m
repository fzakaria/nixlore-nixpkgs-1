From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/clickhouse: Added Kafka engine testcase
Date: Wed, 27 Nov 2024 19:15:20 +0000
Message-ID: <359653.patch.39cab037fa57@nixpkgs.nixlore.dev>
In-Reply-To: <359653@nixpkgs.nixlore.dev>
References: <359653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359653/commits/39cab037fa5752b25787664692a304f5f14b289a
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/clickhouse/default.nix |   1 +
 nixos/tests/clickhouse/kafka.nix   | 174 +++++++++++++++++++++++++++++
 2 files changed, 175 insertions(+)
 create mode 100644 nixos/tests/clickhouse/kafka.nix

diff --git a/nixos/tests/clickhouse/default.nix b/nixos/tests/clickhouse/default.nix
index 931d58d1fa11..ebc4a4702398 100644
--- a/nixos/tests/clickhouse/default.nix
+++ b/nixos/tests/clickhouse/default.nix
@@ -6,4 +6,5 @@
 
 {
   base = import ./base.nix { inherit system pkgs; };
+  kafka = import ./kafka.nix { inherit system pkgs; };
 }
diff --git a/nixos/tests/clickhouse/kafka.nix b/nixos/tests/clickhouse/kafka.nix
new file mode 100644
index 000000000000..2dd6f1946e35
--- /dev/null
+++ b/nixos/tests/clickhouse/kafka.nix
@@ -0,0 +1,174 @@
+import ../make-test-python.nix (
+  { pkgs, ... }:
+
+  let
+    kafkaNamedCollectionConfig = ''
+      <clickhouse>
+        <named_collections>
+          <cluster_1>
+              <!-- ClickHouse Kafka engine parameters -->
+              <kafka_broker_list>kafka:9092</kafka_broker_list>
+              <kafka_topic_list>test_topic</kafka_topic_list>
+              <kafka_group_name>clickhouse</kafka_group_name>
+              <kafka_format>JSONEachRow</kafka_format>
+              <kafka_commit_every_batch>0</kafka_commit_every_batch>
+              <kafka_num_consumers>1</kafka_num_consumers>
+              <kafka_thread_per_consumer>1</kafka_thread_per_consumer>
+
+              <!-- Kafka extended configuration -->
+              <kafka>
+                <debug>all</debug>
+                <auto_offset_reset>earliest</auto_offset_reset>
+              </kafka>
+          </cluster_1>
+        </named_collections>
+      </clickhouse>
+    '';
+
+    kafkaNamedCollection = pkgs.writeText "kafka.xml" kafkaNamedCollectionConfig;
+  in
+  {
+    name = "clickhouse-kafka";
+    meta.maintainers = with pkgs.lib.maintainers; [ jpds ];
+
+    nodes = {
+      clickhouse = {
+        environment.etc = {
+          "clickhouse-server/config.d/kafka.xml" = {
+            source = "${kafkaNamedCollection}";
+          };
+        };
+
+        services.clickhouse.enable = true;
+        virtualisation.memorySize = 4096;
+      };
+
+      kafka = {
+        networking.firewall.allowedTCPPorts = [
+          9092
+          9093
+        ];
+
+        environment.systemPackages = [
+          pkgs.apacheKafka
+          pkgs.jq
+        ];
+
+        services.apache-kafka = {
+          enable = true;
+
+          # Randomly generated uuid. You can get one by running:
+          # kafka-storage.sh random-uuid
+          clusterId = "b81s-MuGSwyt_B9_h37wtQ";
+
+          formatLogDirs = true;
+
+          settings = {
+            listeners = [
+              "PLAINTEXT://:9092"
+              "CONTROLLER://:9093"
+            ];
+            "listener.security.protocol.map" = [
+              "PLAINTEXT:PLAINTEXT"
+              "CONTROLLER:PLAINTEXT"
+            ];
+            "controller.quorum.voters" = [
+              "1@kafka:9093"
+            ];
+            "controller.listener.names" = [ "CONTROLLER" ];
+
+            "node.id" = 1;
+            "broker.rack" = 1;
+
+            "process.roles" = [
+              "broker"
+              "controller"
+            ];
+
+            "log.dirs" = [ "/var/lib/apache-kafka" ];
+            "num.partitions" = 1;
+            "offsets.topic.replication.factor" = 1;
+            "transaction.state.log.replication.factor" = 1;
+            "transaction.state.log.min.isr" = 1;
+          };
+        };
+
+        systemd.services.apache-kafka.serviceConfig.StateDirectory = "apache-kafka";
+      };
+    };
+
+    testScript =
+      let
+        jsonTestMessage = pkgs.writeText "kafka-test-data.json" ''
+          { "id": 1, "first_name": "Fred", "age": 32 }
+          { "id": 2, "first_name": "Barbara", "age": 30 }
+          { "id": 3, "first_name": "Nicola", "age": 12 }
+        '';
+        # work around quote/substitution complexity by Nix, Perl, bash and SQL.
+        tableKafkaDDL = pkgs.writeText "ddl-kafka.sql" ''
+          CREATE TABLE `test_kafka_topic` (
+            `id` UInt32,
+            `first_name` String,
+            `age` UInt32
+          ) ENGINE = Kafka(cluster_1);
+        '';
+
+        tableDDL = pkgs.writeText "ddl.sql" ''
+          CREATE TABLE `test_topic` (
+            `id` UInt32,
+            `first_name` String,
+            `age` UInt32
+          ) ENGINE = MergeTree ORDER BY id;
+        '';
+
+        viewDDL = pkgs.writeText "view.sql" ''
+          CREATE MATERIALIZED VIEW kafka_view TO test_topic AS
+          SELECT
+              id,
+              first_name,
+              age,
+          FROM test_kafka_topic;
+        '';
+        selectQuery = pkgs.writeText "select.sql" "SELECT sum(age) from `test_topic`";
+      in
+      ''
+        kafka.start()
+        kafka.wait_for_unit("apache-kafka")
+        kafka.wait_for_open_port(9092)
+
+        clickhouse.start()
+        clickhouse.wait_for_unit("clickhouse")
+        clickhouse.wait_for_open_port(9000)
+
+        clickhouse.wait_until_succeeds(
+          """
+            journalctl -o cat -u clickhouse.service | grep "Merging configuration file '/etc/clickhouse-server/config.d/kafka.xml'"
+          """
+        )
+
+        clickhouse.succeed(
+          "cat ${tableKafkaDDL} | clickhouse-client"
+        )
+
+        clickhouse.succeed(
+          "cat ${tableDDL} | clickhouse-client"
+        )
+
+        clickhouse.succeed(
+          "cat ${viewDDL} | clickhouse-client"
+        )
+
+        kafka.succeed(
+          "jq -rc . ${jsonTestMessage} | kafka-console-producer.sh --topic test_topic --bootstrap-server kafka:9092"
+        )
+
+        kafka.wait_until_succeeds(
+          "journalctl -o cat -u apache-kafka.service | grep 'Created a new member id ClickHouse-clickhouse-default-test_kafka_topic'"
+        )
+
+        clickhouse.wait_until_succeeds(
+          "cat ${selectQuery} | clickhouse-client | grep 74"
+        )
+      '';
+  }
+)
