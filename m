From: "Pim Merks" <pimmerks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/opentelemetry-collector: add `configFiles` option
Date: Sat, 29 Jun 2024 07:55:47 +0000
Message-ID: <323320.patch.42e837a6216b@nixpkgs.nixlore.dev>
In-Reply-To: <323320@nixpkgs.nixlore.dev>
References: <323320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323320/commits/42e837a6216b207e739df0cc7a623d7b7a8d3b73
X-GitHub-Login: pimmerks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change allows specifying multiple config files to pass to the
`opentelemetry-collector` service.

This can be useful when deploying the collector with secrets in a
separate config files, when using for example sops or agenix.

Tests have been added for both `configFile` and `configFiles`.
---
 .../monitoring/opentelemetry-collector.nix    | 42 +++++++---
 nixos/tests/all-tests.nix                     |  2 +-
 nixos/tests/opentelemetry-collector.nix       | 76 -------------------
 .../config/simple-config-1.yaml               |  9 +++
 .../config/simple-config-2.yaml               |  7 ++
 .../config/simple-config.yaml                 | 17 +++++
 .../tests/opentelemetry-collector/default.nix | 10 +++
 .../opentelemetry-collector/test-script.py    | 42 ++++++++++
 .../with-config-file.nix                      | 34 +++++++++
 .../with-config-files.nix                     | 36 +++++++++
 .../opentelemetry-collector/with-settings.nix | 42 ++++++++++
 11 files changed, 229 insertions(+), 88 deletions(-)
 delete mode 100644 nixos/tests/opentelemetry-collector.nix
 create mode 100644 nixos/tests/opentelemetry-collector/config/simple-config-1.yaml
 create mode 100644 nixos/tests/opentelemetry-collector/config/simple-config-2.yaml
 create mode 100644 nixos/tests/opentelemetry-collector/config/simple-config.yaml
 create mode 100644 nixos/tests/opentelemetry-collector/default.nix
 create mode 100644 nixos/tests/opentelemetry-collector/test-script.py
 create mode 100644 nixos/tests/opentelemetry-collector/with-config-file.nix
 create mode 100644 nixos/tests/opentelemetry-collector/with-config-files.nix
 create mode 100644 nixos/tests/opentelemetry-collector/with-settings.nix

diff --git a/nixos/modules/services/monitoring/opentelemetry-collector.nix b/nixos/modules/services/monitoring/opentelemetry-collector.nix
index 459cc8532490..74c90a8be4e8 100644
--- a/nixos/modules/services/monitoring/opentelemetry-collector.nix
+++ b/nixos/modules/services/monitoring/opentelemetry-collector.nix
@@ -7,6 +7,22 @@ let
   opentelemetry-collector = cfg.package;
 
   settingsFormat = pkgs.formats.yaml {};
+
+  # configFiles contains a list of all config files.
+  # If this list is empty, we know no config files have been set by the user.
+  configFiles =
+    if cfg.configFile == null
+    then cfg.configFiles
+    else [cfg.configFile];
+
+  # If the list above is empty, then generate a config.yaml from cfg.settings.
+  paths =
+    if builtins.length configFiles == 0
+    then [(settingsFormat.generate "config.yaml" cfg.settings)]
+    else configFiles;
+
+  # Map all paths to `--config=file:` syntax.
+  serviceArgs = builtins.concatMap (path: "--config=file:${path} ") paths;
 in {
   options.services.opentelemetry-collector = {
     enable = mkEnableOption "Opentelemetry Collector";
@@ -27,7 +43,15 @@ in {
       type = types.nullOr types.path;
       default = null;
       description = ''
-        Specify a path to a configuration file that Opentelemetry Collector should use.
+        Specify a single path to a configuration file that Opentelemetry Collector should use.
+      '';
+    };
+
+    configFiles = mkOption {
+      type = types.listOf types.path;
+      default = [];
+      description = ''
+        Specify one or more paths to configuration files that Opentelemetry Collector should use.
       '';
     };
   };
@@ -35,12 +59,12 @@ in {
   config = mkIf cfg.enable {
     assertions = [{
       assertion = (
-        (cfg.settings == {}) != (cfg.configFile == null)
+        (cfg.settings == {}) != (builtins.length configFiles == 0)
       );
-      message  = ''
+      message = ''
         Please specify a configuration for Opentelemetry Collector with either
-        'services.opentelemetry-collector.settings' or
-        'services.opentelemetry-collector.configFile'.
+        services.opentelemetry-collector.settings or
+        services.opentelemetry-collector.configFile(s).
       '';
     }];
 
@@ -48,13 +72,9 @@ in {
       description = "Opentelemetry Collector Service Daemon";
       wantedBy = [ "multi-user.target" ];
 
-      serviceConfig = let
-        conf = if cfg.configFile == null
-               then settingsFormat.generate "config.yaml" cfg.settings
-               else cfg.configFile;
-      in
+      serviceConfig =
       {
-        ExecStart = "${getExe opentelemetry-collector} --config=file:${conf}";
+        ExecStart = "${getExe opentelemetry-collector} ${serviceArgs}";
         DynamicUser = true;
         Restart = "always";
         ProtectSystem = "full";
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d16b747bfa95..c6d72e710220 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -694,7 +694,7 @@ in {
   openstack-image-metadata = (handleTestOn ["x86_64-linux"] ./openstack-image.nix {}).metadata or {};
   openstack-image-userdata = (handleTestOn ["x86_64-linux"] ./openstack-image.nix {}).userdata or {};
   opentabletdriver = handleTest ./opentabletdriver.nix {};
-  opentelemetry-collector = handleTest ./opentelemetry-collector.nix {};
+  opentelemetry-collector = handleTest ./opentelemetry-collector {};
   ocsinventory-agent = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./ocsinventory-agent.nix {};
   owncast = handleTest ./owncast.nix {};
   outline = handleTest ./outline.nix {};
diff --git a/nixos/tests/opentelemetry-collector.nix b/nixos/tests/opentelemetry-collector.nix
deleted file mode 100644
index 9a56a22ca47e..000000000000
--- a/nixos/tests/opentelemetry-collector.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-import ./make-test-python.nix ({ pkgs, ...} : let
-  port = 4318;
-in {
-  name = "opentelemetry-collector";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ tylerjl ];
-  };
-
-  nodes.machine = { ... }: {
-    networking.firewall.allowedTCPPorts = [ port ];
-    services.opentelemetry-collector = {
-      enable = true;
-      settings = {
-        exporters.logging.verbosity = "detailed";
-        receivers.otlp.protocols.http = {};
-        service = {
-          pipelines.logs = {
-            receivers = [ "otlp" ];
-            exporters = [ "logging" ];
-          };
-        };
-      };
-    };
-    virtualisation.forwardPorts = [{
-      host.port = port;
-      guest.port = port;
-    }];
-  };
-
-  extraPythonPackages = p: [
-    p.requests
-    p.types-requests
-  ];
-
-  # Send a log event through the OTLP pipeline and check for its
-  # presence in the collector logs.
-  testScript = /* python */ ''
-    import requests
-    import time
-
-    from uuid import uuid4
-
-    flag = str(uuid4())
-
-    machine.wait_for_unit("opentelemetry-collector.service")
-    machine.wait_for_open_port(${toString port})
-
-    event = {
-        "resourceLogs": [
-            {
-                "resource": {"attributes": []},
-                "scopeLogs": [
-                    {
-                        "logRecords": [
-                            {
-                                "timeUnixNano": str(time.time_ns()),
-                                "severityNumber": 9,
-                                "severityText": "Info",
-                                "name": "logTest",
-                                "body": {
-                                    "stringValue": flag
-                                },
-                                "attributes": []
-                            },
-                        ]
-                    }
-                ]
-            }
-        ]
-    }
-
-    response = requests.post("http://localhost:${toString port}/v1/logs", json=event)
-    assert response.status_code == 200
-    assert flag in machine.execute("journalctl -u opentelemetry-collector")[-1]
-  '';
-})
diff --git a/nixos/tests/opentelemetry-collector/config/simple-config-1.yaml b/nixos/tests/opentelemetry-collector/config/simple-config-1.yaml
new file mode 100644
index 000000000000..602816921a85
--- /dev/null
+++ b/nixos/tests/opentelemetry-collector/config/simple-config-1.yaml
@@ -0,0 +1,9 @@
+exporters:
+  debug:
+    verbosity: detailed
+
+receivers:
+  otlp:
+    protocols:
+      http:
+        endpoint: 0.0.0.0:4318
diff --git a/nixos/tests/opentelemetry-collector/config/simple-config-2.yaml b/nixos/tests/opentelemetry-collector/config/simple-config-2.yaml
new file mode 100644
index 000000000000..ec492f0d3dfa
--- /dev/null
+++ b/nixos/tests/opentelemetry-collector/config/simple-config-2.yaml
@@ -0,0 +1,7 @@
+service:
+  pipelines:
+    logs:
+      receivers:
+        - otlp
+      exporters:
+        - debug
diff --git a/nixos/tests/opentelemetry-collector/config/simple-config.yaml b/nixos/tests/opentelemetry-collector/config/simple-config.yaml
new file mode 100644
index 000000000000..c0edeb2c051c
--- /dev/null
+++ b/nixos/tests/opentelemetry-collector/config/simple-config.yaml
@@ -0,0 +1,17 @@
+exporters:
+  debug:
+    verbosity: detailed
+
+receivers:
+  otlp:
+    protocols:
+      http:
+        endpoint: 0.0.0.0:4318
+
+service:
+  pipelines:
+    logs:
+      receivers:
+        - otlp
+      exporters:
+        - debug
diff --git a/nixos/tests/opentelemetry-collector/default.nix b/nixos/tests/opentelemetry-collector/default.nix
new file mode 100644
index 000000000000..61bc9ae2ffa2
--- /dev/null
+++ b/nixos/tests/opentelemetry-collector/default.nix
@@ -0,0 +1,10 @@
+{ system ? builtins.currentSystem
+, config ? { }
+, pkgs ? import ../../.. { inherit system config; }
+}:
+
+{
+  with-settings = import ./with-settings.nix { inherit system pkgs; };
+  with-config-file = import ./with-config-file.nix { inherit system pkgs; };
+  with-config-files = import ./with-config-files.nix { inherit system pkgs; };
+}
diff --git a/nixos/tests/opentelemetry-collector/test-script.py b/nixos/tests/opentelemetry-collector/test-script.py
new file mode 100644
index 000000000000..ad61c1a7c7b9
--- /dev/null
+++ b/nixos/tests/opentelemetry-collector/test-script.py
@@ -0,0 +1,42 @@
+# Send a log event through the OTLP pipeline and check for its
+# presence in the collector logs.
+import requests
+import time
+
+from uuid import uuid4
+
+flag = str(uuid4())
+
+# Can be replaced by regex
+port = 4318
+
+machine.wait_for_unit("opentelemetry-collector.service")
+machine.wait_for_open_port(port)
+
+event = {
+    "resourceLogs": [
+        {
+            "resource": {"attributes": []},
+            "scopeLogs": [
+                {
+                    "logRecords": [
+                        {
+                            "timeUnixNano": str(time.time_ns()),
+                            "severityNumber": 9,
+                            "severityText": "Info",
+                            "name": "logTest",
+                            "body": {
+                                "stringValue": flag
+                            },
+                            "attributes": []
+                        },
+                    ]
+                }
+            ]
+        }
+    ]
+}
+
+response = requests.post(f"http://localhost:{port}/v1/logs", json=event)
+assert response.status_code == 200
+assert flag in machine.execute("journalctl -u opentelemetry-collector")[-1]
diff --git a/nixos/tests/opentelemetry-collector/with-config-file.nix b/nixos/tests/opentelemetry-collector/with-config-file.nix
new file mode 100644
index 000000000000..c99e90b5272d
--- /dev/null
+++ b/nixos/tests/opentelemetry-collector/with-config-file.nix
@@ -0,0 +1,34 @@
+import ../make-test-python.nix ({ pkgs, ...} : let
+  port = 4318;
+
+  # Load the test-script.py and replace port with port defined above.
+  testScript = builtins.replaceStrings
+    ["port = 4318"]
+    ["port = ${toString port}"]
+    (builtins.readFile ./test-script.py);
+in {
+  inherit testScript;
+
+  name = "with-config-file";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ tylerjl ];
+  };
+
+  nodes.machine = { ... }: {
+    networking.firewall.allowedTCPPorts = [ port ];
+    services.opentelemetry-collector = {
+      enable = true;
+      configFile = ./config/simple-config.yaml;
+    };
+    virtualisation.forwardPorts = [{
+      host.port = port;
+      guest.port = port;
+    }];
+  };
+
+  extraPythonPackages = p: [
+    p.requests
+    p.types-requests
+  ];
+
+})
diff --git a/nixos/tests/opentelemetry-collector/with-config-files.nix b/nixos/tests/opentelemetry-collector/with-config-files.nix
new file mode 100644
index 000000000000..b90dc798e175
--- /dev/null
+++ b/nixos/tests/opentelemetry-collector/with-config-files.nix
@@ -0,0 +1,36 @@
+import ../make-test-python.nix ({ pkgs, ...} : let
+  port = 4318;
+
+  # Load the test-script.py and replace port with port defined above.
+  testScript = builtins.replaceStrings
+    ["port = 4318"]
+    ["port = ${toString port}"]
+    (builtins.readFile ./test-script.py);
+in {
+  inherit testScript;
+
+  name = "with-config-file";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ tylerjl ];
+  };
+
+  nodes.machine = { ... }: {
+    networking.firewall.allowedTCPPorts = [ port ];
+    services.opentelemetry-collector = {
+      enable = true;
+      configFiles = [
+        ./config/simple-config-1.yaml
+        ./config/simple-config-2.yaml
+      ];
+    };
+    virtualisation.forwardPorts = [{
+      host.port = port;
+      guest.port = port;
+    }];
+  };
+
+  extraPythonPackages = p: [
+    p.requests
+    p.types-requests
+  ];
+})
diff --git a/nixos/tests/opentelemetry-collector/with-settings.nix b/nixos/tests/opentelemetry-collector/with-settings.nix
new file mode 100644
index 000000000000..dd1f9a8a35f3
--- /dev/null
+++ b/nixos/tests/opentelemetry-collector/with-settings.nix
@@ -0,0 +1,42 @@
+import ../make-test-python.nix ({ pkgs, ...} : let
+  port = 4318;
+
+  # Load the test-script.py and replace port with port defined above.
+  testScript = builtins.replaceStrings
+    ["port = 4318"]
+    ["port = ${toString port}"]
+    (builtins.readFile ./test-script.py);
+in {
+  inherit testScript;
+
+  name = "with-settings";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ tylerjl ];
+  };
+
+  nodes.machine = { ... }: {
+    networking.firewall.allowedTCPPorts = [ port ];
+    services.opentelemetry-collector = {
+      enable = true;
+      settings = {
+        exporters.debug.verbosity = "detailed";
+        receivers.otlp.protocols.http = {};
+        service = {
+          pipelines.logs = {
+            receivers = [ "otlp" ];
+            exporters = [ "debug" ];
+          };
+        };
+      };
+    };
+    virtualisation.forwardPorts = [{
+      host.port = port;
+      guest.port = port;
+    }];
+  };
+
+  extraPythonPackages = p: [
+    p.requests
+    p.types-requests
+  ];
+})
