From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/prometheus-kafka-adapter: init module
Date: Thu, 07 Mar 2024 04:24:42 +0000
Message-ID: <293953.patch.db9c3ca9150d@nixpkgs.nixlore.dev>
In-Reply-To: <293953@nixpkgs.nixlore.dev>
References: <293953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293953/commits/db9c3ca9150dcbe673133a7cc6c7d70b25df153d
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../monitoring/prometheus-kafka-adapter.nix   | 70 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/prometheus-kafka-adapter.nix      | 66 +++++++++++++++++
 .../pr/prometheus-kafka-adapter/package.nix   |  2 +
 5 files changed, 140 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus-kafka-adapter.nix
 create mode 100644 nixos/tests/prometheus-kafka-adapter.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index cfe2350d5762..62479928c395 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -836,6 +836,7 @@
   ./services/monitoring/opentelemetry-collector.nix
   ./services/monitoring/osquery.nix
   ./services/monitoring/parsedmarc.nix
+  ./services/monitoring/prometheus-kafka-adapter.nix
   ./services/monitoring/prometheus/alertmanager-irc-relay.nix
   ./services/monitoring/prometheus/alertmanager.nix
   ./services/monitoring/prometheus/default.nix
diff --git a/nixos/modules/services/monitoring/prometheus-kafka-adapter.nix b/nixos/modules/services/monitoring/prometheus-kafka-adapter.nix
new file mode 100644
index 000000000000..2a8a43d126c5
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus-kafka-adapter.nix
@@ -0,0 +1,70 @@
+{ config, pkgs, lib, ... }:
+let
+  cfg = config.services.prometheus-kafka-adapter;
+  inherit (lib) mkOption types mkPackageOption concatStringsSep mkIf mkEnableOption;
+in {
+  options.services.prometheus-kafka-adapter = with types; {
+    enable = mkEnableOption "prometheus kafka adapter";
+    package = mkPackageOption pkgs "prometheus-kafka-adapter" { };
+    brokers = mkOption {
+      type = listOf str;
+      description = "List of kafka brokers";
+      example = [ "kafka-1.internal" "kafka-2.internal" "kafka-3.internal" ];
+    };
+    topic = mkOption {
+      type = str;
+      description = "Kafka topic to write to";
+      example = "cluster1.prometehus";
+    };
+    compression = mkOption {
+      type = str;
+      default = "none";
+      description = "Compression type to be used, such as gzip, snappy, lz4";
+      example = "zstd";
+    };
+    logLevel = mkOption {
+      type = enum [ "debug" "info" "warn" "error" "fatal" "panic" ];
+      default = "warn";
+      description = "Log level for logrus";
+    };
+    port = mkOption {
+      type = port;
+      description = "Port to listen on";
+      default = 8080;
+    };
+    openFirewall = mkOption {
+      type = bool;
+      default = false;
+      description = "Whether to open the port in firewall";
+    };
+    extraEnvironment = mkOption {
+      type = attrsOf str;
+      description = "Additional environment variables to pass to prometheus kafka adapter";
+      default = { };
+      example = {
+        SERIALIZATION_FORMAT = "json";
+        GIN_MODE = "debug";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.prometheus-kafka-adapter = {
+      wantedBy = [ "multi-user.target" ];
+      script = lib.getExe cfg.package;
+      environment = {
+        GIN_MODE = "release";
+        KAFKA_BROKER_LIST = concatStringsSep "," cfg.brokers;
+        KAFKA_TOPIC = cfg.topic;
+        KAFKA_COMPRESSION = cfg.compression;
+        LOG_LEVEL = cfg.logLevel;
+        PORT = toString cfg.port;
+      } // cfg.extraEnvironment;
+      serviceConfig = {
+        User = "prom-kafka-adapter";
+        DynamicUser = true;
+      };
+    };
+    networking.firewall.allowedTCPPorts = [ cfg.port ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7376cd40b910..38e926d2e03a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -730,6 +730,7 @@ in {
   privoxy = handleTest ./privoxy.nix {};
   prometheus = handleTest ./prometheus.nix {};
   prometheus-exporters = handleTest ./prometheus-exporters.nix {};
+  prometheus-kafka-adapter = handleTestOn ["x86_64-linux"] ./prometheus-kafka-adapter.nix {};
   prosody = handleTest ./xmpp/prosody.nix {};
   prosody-mysql = handleTest ./xmpp/prosody-mysql.nix {};
   proxy = handleTest ./proxy.nix {};
diff --git a/nixos/tests/prometheus-kafka-adapter.nix b/nixos/tests/prometheus-kafka-adapter.nix
new file mode 100644
index 000000000000..12b88ec65d01
--- /dev/null
+++ b/nixos/tests/prometheus-kafka-adapter.nix
@@ -0,0 +1,66 @@
+{ system ? builtins.currentSystem
+, config ? {}
+, pkgs ? import ../.. { inherit system config; }
+}:
+
+import ./make-test-python.nix {
+  name = "prometheus-kafka-adapter";
+
+  nodes.n = { connfig, lib, ... }: {
+    services = {
+      apache-kafka = {
+        enable = true;
+        settings = {
+          "log.dirs" = [
+            "/var/lib/kafka/logdir1"
+            "/var/lib/kafka/logdir2"
+          ];
+          "offsets.topic.replication.factor" = 1;
+          "zookeeper.connect" = [ "localhost:2181" ];
+          "zookeeper.session.timeout.ms" = 600000;
+        };
+      };
+      zookeeper.enable = true;
+      prometheus-kafka-adapter = {
+        enable = true;
+        brokers = [ "localhost" ];
+        topic = "testtopic";
+        # zookeeper binds 8080
+        port = 8081;
+      };
+      prometheus = {
+        enable = true;
+        remoteWrite = [ {url = "http://localhost:8081/receive";} ];
+        scrapeConfigs = lib.singleton {
+          job_name = "prometheus";
+          static_configs = lib.singleton {
+            targets = [ "localhost:9090" ];
+          };
+        };
+      };
+    };
+  };
+  testScript = let
+    kafkaPackage = pkgs.apacheKafka;
+  in ''
+    start_all()
+
+    n.wait_for_unit("zookeeper.service")
+    n.wait_for_open_port(2181)
+
+    n.wait_for_unit("apache-kafka.service")
+    n.wait_for_open_port(9092)
+
+    n.wait_until_succeeds(
+      "${kafkaPackage}/bin/kafka-topics.sh --create "
+      + "--bootstrap-server localhost:9092 --partitions 1 "
+      + "--replication-factor 1 --topic testtopic"
+    )
+
+    assert '"job":"prometheus"' in n.succeed(
+      "${kafkaPackage}/bin/kafka-console-consumer.sh "
+      + "--bootstrap-server localhost:9092 --topic testtopic "
+      + "--from-beginning --max-messages 1"
+    )
+  '';
+}
diff --git a/pkgs/by-name/pr/prometheus-kafka-adapter/package.nix b/pkgs/by-name/pr/prometheus-kafka-adapter/package.nix
index 1c0212ba2902..2b9bc9165a06 100644
--- a/pkgs/by-name/pr/prometheus-kafka-adapter/package.nix
+++ b/pkgs/by-name/pr/prometheus-kafka-adapter/package.nix
@@ -17,6 +17,8 @@ buildGoModule rec {
 
   vendorHash = null;
 
+  passthru.tests.default = nixosTests.prometheus-kafka-adapter;
+
   meta = with lib; {
     description = "Prometheus remote write adapter for Apache Kafka";
     homepage = "https://github.com/Telefonica/prometheus-kafka-adapter";
