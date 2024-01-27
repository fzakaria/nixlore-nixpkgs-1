From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mqtt2prometheus: init
Date: Sat, 27 Jan 2024 13:50:28 +0000
Message-ID: <284258.patch.0c2321c1ed8f@nixpkgs.nixlore.dev>
In-Reply-To: <284258@nixpkgs.nixlore.dev>
References: <284258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284258/commits/0c2321c1ed8f50d19ceb75ad08e94a4468c48356
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/monitoring/mqtt2prometheus.nix   | 102 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/mqtt2prometheus.nix               |  56 ++++++++++
 pkgs/by-name/mq/mqtt2prometheus/package.nix   |   6 +-
 5 files changed, 165 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/monitoring/mqtt2prometheus.nix
 create mode 100644 nixos/tests/mqtt2prometheus.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d17e638a0883..072723c43fe0 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -831,6 +831,7 @@
   ./services/monitoring/metricbeat.nix
   ./services/monitoring/mimir.nix
   ./services/monitoring/monit.nix
+  ./services/monitoring/mqtt2prometheus.nix
   ./services/monitoring/munin.nix
   ./services/monitoring/nagios.nix
   ./services/monitoring/netdata.nix
diff --git a/nixos/modules/services/monitoring/mqtt2prometheus.nix b/nixos/modules/services/monitoring/mqtt2prometheus.nix
new file mode 100644
index 000000000000..c84f0a53bde8
--- /dev/null
+++ b/nixos/modules/services/monitoring/mqtt2prometheus.nix
@@ -0,0 +1,102 @@
+{ config, lib, pkgs, ... }:
+let
+  cfg = config.services.mqtt2prometheus;
+  settingsFormat = pkgs.formats.yaml { };
+in {
+  meta.maintainers = with lib.maintainers; [ lesuisse ];
+
+  options.services.mqtt2prometheus = {
+    enable = lib.mkEnableOption "MQTT to Prometheus gateway";
+
+    package = lib.mkPackageOption pkgs "mqtt2prometheus" { };
+
+    listenAddress = lib.mkOption {
+      default = "localhost";
+      example = "0.0.0.0";
+      type = lib.types.str;
+      description = lib.mdDoc ''
+        Listen address for the MQTT2Prometheus HTTP server used to expose metrics
+      '';
+    };
+
+    listenPort = lib.mkOption {
+      default = 9641;
+      type = lib.types.port;
+      description = lib.mdDoc ''
+        Port used by the MQTT2Prometheus HTTP server used to expose metrics
+      '';
+    };
+
+    logFormat = lib.mkOption {
+      default = "console";
+      type = lib.types.enum [ "console" "json" ];
+      description = lib.mdDoc ''
+        Desired log output format
+      '';
+    };
+
+    logLevel = lib.mkOption {
+      default = "info";
+      type = lib.types.enum [ "debug" "info" "warn" "error" ];
+      description = lib.mdDoc ''
+        Log level
+      '';
+    };
+
+    settings = lib.mkOption {
+      type = settingsFormat.type;
+      default = { };
+      example = lib.literalExpression ''
+        {
+          mqtt.server = "tcp://127.0.0.1:1883";
+        }
+      '';
+      description = lib.mdDoc ''
+        Your {file}`config.yaml` as a Nix attribute set.
+        Check the [documentation](https://github.com/hikhvar/mqtt2prometheus#config-file)
+        for possible options.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.mqtt2prometheus = {
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      description = "MQTT to Prometheus gateway";
+      serviceConfig = let
+        configFile = settingsFormat.generate "config.yaml" cfg.settings;
+      in {
+        ExecStart = ''
+          ${cfg.package}/bin/mqtt2prometheus \
+            -config ${configFile} \
+            -listen-address ${lib.escapeShellArg cfg.listenAddress} \
+            -listen-port ${toString cfg.listenPort} \
+            -log-format ${cfg.logFormat} \
+            -log-level ${cfg.logLevel}
+        '';
+        DynamicUser = "yes";
+        PrivateUsers = "yes";
+        PrivateDevices = "yes";
+        ProtectClock = "yes";
+        ProtectControlGroups = "yes";
+        ProtectHome = "yes";
+        ProtectKernelLogs = "yes";
+        ProtectKernelModules = "yes";
+        ProtectKernelTunables = "yes";
+        ProtectHostname = "yes";
+        ProtectProc = "noaccess";
+        ProcSubset = "pid";
+        LockPersonality = "yes";
+        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
+        RestrictRealtime = "yes";
+        RestrictNamespaces = "yes";
+        MemoryDenyWriteExecute = "yes";
+        CapabilityBoundingSet = "";
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [ "@system-service" "~@privileged" ];
+        UMask = "0027";
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2c08fdba6c98..c2e4ad8ce392 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -553,6 +553,7 @@ in {
   moosefs = handleTest ./moosefs.nix {};
   mpd = handleTest ./mpd.nix {};
   mpv = handleTest ./mpv.nix {};
+  mqtt2prometheus = handleTest ./mqtt2prometheus.nix {};
   mtp = handleTest ./mtp.nix {};
   multipass = handleTest ./multipass.nix {};
   mumble = handleTest ./mumble.nix {};
diff --git a/nixos/tests/mqtt2prometheus.nix b/nixos/tests/mqtt2prometheus.nix
new file mode 100644
index 000000000000..58582e3020db
--- /dev/null
+++ b/nixos/tests/mqtt2prometheus.nix
@@ -0,0 +1,56 @@
+import ./make-test-python.nix ({ lib, ... }:
+
+let
+  mosquittoPort = 1883;
+  mqtt2PrometheusMetricsPort = 8080;
+in
+{
+  name = "mqtt2prometheus";
+  meta.maintainers = with lib.maintainers; [ lesuisse ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.mosquitto = {
+        enable = true;
+        listeners = [
+          {
+            address = "localhost";
+            port = mosquittoPort;
+            acl = [ "pattern readwrite #" ];
+            omitPasswordAuth = true;
+            settings.allow_anonymous = true;
+          }
+        ];
+      };
+      services.mqtt2prometheus = {
+        enable = true;
+        listenPort = mqtt2PrometheusMetricsPort;
+        settings = {
+          mqtt = {
+            server = "tcp://localhost:${toString mosquittoPort}";
+            topic_path = "test/+";
+          };
+          metrics = [
+            {
+              prom_name = "temperature";
+              mqtt_name = "temperature";
+              type = "gauge";
+            }
+          ];
+        };
+      };
+      environment.systemPackages = [
+        pkgs.mosquitto
+      ];
+    };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("mosquitto.service")
+    machine.wait_for_unit("mqtt2prometheus.service")
+    machine.wait_for_console_text("Connected to MQTT Broker")
+    machine.succeed("mosquitto_pub -h localhost -p ${toString mosquittoPort} -t test/foo -m '{\"temperature\":20}']")
+    machine.succeed("curl -sSfq http://localhost:${toString mqtt2PrometheusMetricsPort}/metrics | grep 'received_messages{status=\"success\",topic=\"test/foo\"} 1'")
+  '';
+})
diff --git a/pkgs/by-name/mq/mqtt2prometheus/package.nix b/pkgs/by-name/mq/mqtt2prometheus/package.nix
index 9d5555e2afb8..88c17ce79974 100644
--- a/pkgs/by-name/mq/mqtt2prometheus/package.nix
+++ b/pkgs/by-name/mq/mqtt2prometheus/package.nix
@@ -3,6 +3,7 @@
 , lib
 , testers
 , mqtt2prometheus
+, nixosTests
 }:
 buildGoModule rec {
   pname = "mqtt2prometheus";
@@ -28,7 +29,10 @@ buildGoModule rec {
   '';
 
   passthru = {
-    tests.version = testers.testVersion { package = mqtt2prometheus; };
+    tests = {
+      version = testers.testVersion { package = mqtt2prometheus; };
+      inherit (nixosTests) mqtt2prometheus;
+    };
   };
 
   meta = {
