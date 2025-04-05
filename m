From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] nixos/kafka: Moved existing test to subdirectory
Date: Sat, 05 Apr 2025 08:30:09 +0000
Message-ID: <396255.patch.92840dbee799@nixpkgs.nixlore.dev>
In-Reply-To: <396255@nixpkgs.nixlore.dev>
References: <396255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396255/commits/92840dbee7996134ed0c47d94a7efba2ed556f34
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix     |   2 +-
 nixos/tests/kafka.nix         | 138 ----------------------------------
 nixos/tests/kafka/base.nix    | 136 +++++++++++++++++++++++++++++++++
 nixos/tests/kafka/default.nix |   9 +++
 4 files changed, 146 insertions(+), 139 deletions(-)
 delete mode 100644 nixos/tests/kafka.nix
 create mode 100644 nixos/tests/kafka/base.nix
 create mode 100644 nixos/tests/kafka/default.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c9de7c0c0249..417514b811ec 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -655,7 +655,7 @@ in
   jool = import ./jool.nix { inherit pkgs runTest; };
   jotta-cli = handleTest ./jotta-cli.nix { };
   k3s = handleTest ./k3s { };
-  kafka = handleTest ./kafka.nix { };
+  kafka = handleTest ./kafka { };
   kanboard = runTest ./web-apps/kanboard.nix;
   kanidm = handleTest ./kanidm.nix { };
   kanidm-provisioning = handleTest ./kanidm-provisioning.nix { };
diff --git a/nixos/tests/kafka.nix b/nixos/tests/kafka.nix
deleted file mode 100644
index 6bcc03dca95e..000000000000
--- a/nixos/tests/kafka.nix
+++ /dev/null
@@ -1,138 +0,0 @@
-{
-  system ? builtins.currentSystem,
-  config ? { },
-  pkgs ? import ../.. { inherit system config; },
-}:
-
-with pkgs.lib;
-
-let
-  makeKafkaTest =
-    name:
-    {
-      kafkaPackage,
-      mode ? "kraft",
-    }:
-    (import ./make-test-python.nix ({
-      inherit name;
-      meta = with pkgs.lib.maintainers; {
-        maintainers = [ nequissimus ];
-      };
-
-      nodes =
-        {
-          kafka =
-            { ... }:
-            {
-              services.apache-kafka = mkMerge [
-                ({
-                  enable = true;
-                  package = kafkaPackage;
-                  settings = {
-                    "offsets.topic.replication.factor" = 1;
-                    "log.dirs" = [
-                      "/var/lib/kafka/logdir1"
-                      "/var/lib/kafka/logdir2"
-                    ];
-                  };
-                })
-                (mkIf (mode == "zookeeper") {
-                  settings = {
-                    "zookeeper.session.timeout.ms" = 600000;
-                    "zookeeper.connect" = [ "zookeeper1:2181" ];
-                  };
-                })
-                (mkIf (mode == "kraft") {
-                  clusterId = "ak2fIHr4S8WWarOF_ODD0g";
-                  formatLogDirs = true;
-                  settings = {
-                    "node.id" = 1;
-                    "process.roles" = [
-                      "broker"
-                      "controller"
-                    ];
-                    "listeners" = [
-                      "PLAINTEXT://:9092"
-                      "CONTROLLER://:9093"
-                    ];
-                    "listener.security.protocol.map" = [
-                      "PLAINTEXT:PLAINTEXT"
-                      "CONTROLLER:PLAINTEXT"
-                    ];
-                    "controller.quorum.voters" = [
-                      "1@kafka:9093"
-                    ];
-                    "controller.listener.names" = [ "CONTROLLER" ];
-                  };
-                })
-              ];
-
-              networking.firewall.allowedTCPPorts = [
-                9092
-                9093
-              ];
-              # i686 tests: qemu-system-i386 can simulate max 2047MB RAM (not 2048)
-              virtualisation.memorySize = 2047;
-            };
-        }
-        // optionalAttrs (mode == "zookeeper") {
-          zookeeper1 =
-            { ... }:
-            {
-              services.zookeeper = {
-                enable = true;
-              };
-
-              networking.firewall.allowedTCPPorts = [ 2181 ];
-            };
-        };
-
-      testScript = ''
-        start_all()
-
-        ${optionalString (mode == "zookeeper") ''
-          zookeeper1.wait_for_unit("default.target")
-          zookeeper1.wait_for_unit("zookeeper.service")
-          zookeeper1.wait_for_open_port(2181)
-        ''}
-
-        kafka.wait_for_unit("default.target")
-        kafka.wait_for_unit("apache-kafka.service")
-        kafka.wait_for_open_port(9092)
-
-        kafka.wait_until_succeeds(
-            "${kafkaPackage}/bin/kafka-topics.sh --create "
-            + "--bootstrap-server localhost:9092 --partitions 1 "
-            + "--replication-factor 1 --topic testtopic"
-        )
-        kafka.succeed(
-            "echo 'test 1' | "
-            + "${kafkaPackage}/bin/kafka-console-producer.sh "
-            + "--bootstrap-server localhost:9092 --topic testtopic"
-        )
-        assert "test 1" in kafka.succeed(
-            "${kafkaPackage}/bin/kafka-console-consumer.sh "
-            + "--bootstrap-server localhost:9092 --topic testtopic "
-            + "--from-beginning --max-messages 1"
-        )
-      '';
-    }) { inherit system; });
-
-in
-with pkgs;
-{
-  kafka_3_7 = makeKafkaTest "kafka_3_7" {
-    kafkaPackage = apacheKafka_3_7;
-    mode = "zookeeper";
-  };
-  kafka_3_8 = makeKafkaTest "kafka_3_8" {
-    kafkaPackage = apacheKafka_3_8;
-    mode = "zookeeper";
-  };
-  kafka_3_9 = makeKafkaTest "kafka_3_9" {
-    kafkaPackage = apacheKafka_3_9;
-    mode = "zookeeper";
-  };
-  kafka_4_0 = makeKafkaTest "kafka_4_0" { kafkaPackage = apacheKafka_4_0; };
-  kafka = makeKafkaTest "kafka" { kafkaPackage = apacheKafka; };
-}
diff --git a/nixos/tests/kafka/base.nix b/nixos/tests/kafka/base.nix
new file mode 100644
index 000000000000..80121a722465
--- /dev/null
+++ b/nixos/tests/kafka/base.nix
@@ -0,0 +1,136 @@
+{ pkgs, ... }:
+
+with pkgs.lib;
+
+let
+  makeKafkaTest =
+    name:
+    {
+      kafkaPackage,
+      mode ? "kraft",
+    }:
+    (import ../make-test-python.nix ({
+      inherit name;
+      meta = with pkgs.lib.maintainers; {
+        maintainers = [ nequissimus ];
+      };
+
+      nodes =
+        {
+          kafka =
+            { ... }:
+            {
+              services.apache-kafka = mkMerge [
+                ({
+                  enable = true;
+                  package = kafkaPackage;
+                  settings = {
+                    "offsets.topic.replication.factor" = 1;
+                    "log.dirs" = [
+                      "/var/lib/kafka/logdir1"
+                      "/var/lib/kafka/logdir2"
+                    ];
+                  };
+                })
+                (mkIf (mode == "zookeeper") {
+                  settings = {
+                    "zookeeper.session.timeout.ms" = 600000;
+                    "zookeeper.connect" = [ "zookeeper1:2181" ];
+                  };
+                })
+                (mkIf (mode == "kraft") {
+                  clusterId = "ak2fIHr4S8WWarOF_ODD0g";
+                  formatLogDirs = true;
+                  settings = {
+                    "node.id" = 1;
+                    "process.roles" = [
+                      "broker"
+                      "controller"
+                    ];
+                    "listeners" = [
+                      "PLAINTEXT://:9092"
+                      "CONTROLLER://:9093"
+                    ];
+                    "listener.security.protocol.map" = [
+                      "PLAINTEXT:PLAINTEXT"
+                      "CONTROLLER:PLAINTEXT"
+                    ];
+                    "controller.quorum.voters" = [
+                      "1@kafka:9093"
+                    ];
+                    "controller.listener.names" = [ "CONTROLLER" ];
+                  };
+                })
+              ];
+
+              networking.firewall.allowedTCPPorts = [
+                9092
+                9093
+              ];
+              virtualisation.diskSize = 1024;
+              # i686 tests: qemu-system-i386 can simulate max 2047MB RAM (not 2048)
+              virtualisation.memorySize = 2047;
+            };
+        }
+        // optionalAttrs (mode == "zookeeper") {
+          zookeeper1 =
+            { ... }:
+            {
+              services.zookeeper = {
+                enable = true;
+              };
+
+              networking.firewall.allowedTCPPorts = [ 2181 ];
+              virtualisation.diskSize = 1024;
+            };
+        };
+
+      testScript = ''
+        start_all()
+
+        ${optionalString (mode == "zookeeper") ''
+          zookeeper1.wait_for_unit("default.target")
+          zookeeper1.wait_for_unit("zookeeper.service")
+          zookeeper1.wait_for_open_port(2181)
+        ''}
+
+        kafka.wait_for_unit("default.target")
+        kafka.wait_for_unit("apache-kafka.service")
+        kafka.wait_for_open_port(9092)
+
+        kafka.wait_until_succeeds(
+            "${kafkaPackage}/bin/kafka-topics.sh --create "
+            + "--bootstrap-server localhost:9092 --partitions 1 "
+            + "--replication-factor 1 --topic testtopic"
+        )
+        kafka.succeed(
+            "echo 'test 1' | "
+            + "${kafkaPackage}/bin/kafka-console-producer.sh "
+            + "--bootstrap-server localhost:9092 --topic testtopic"
+        )
+        assert "test 1" in kafka.succeed(
+            "${kafkaPackage}/bin/kafka-console-consumer.sh "
+            + "--bootstrap-server localhost:9092 --topic testtopic "
+            + "--from-beginning --max-messages 1"
+        )
+      '';
+    }));
+
+in
+with pkgs;
+{
+  kafka_3_7 = makeKafkaTest "kafka_3_7" {
+    kafkaPackage = apacheKafka_3_7;
+    mode = "zookeeper";
+  };
+  kafka_3_8 = makeKafkaTest "kafka_3_8" {
+    kafkaPackage = apacheKafka_3_8;
+    mode = "zookeeper";
+  };
+  kafka_3_9 = makeKafkaTest "kafka_3_9" {
+    kafkaPackage = apacheKafka_3_9;
+    mode = "zookeeper";
+  };
+  kafka_4_0 = makeKafkaTest "kafka_4_0" { kafkaPackage = apacheKafka_4_0; };
+  kafka = makeKafkaTest "kafka" { kafkaPackage = apacheKafka; };
+}
diff --git a/nixos/tests/kafka/default.nix b/nixos/tests/kafka/default.nix
new file mode 100644
index 000000000000..931d58d1fa11
--- /dev/null
+++ b/nixos/tests/kafka/default.nix
@@ -0,0 +1,9 @@
+{
+  system ? builtins.currentSystem,
+  config ? { },
+  pkgs ? import ../../.. { inherit system config; },
+}:
+
+{
+  base = import ./base.nix { inherit system pkgs; };
+}
