From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/loki: Added Loki scalable deployment mode testcase
Date: Mon, 20 May 2024 17:32:54 +0000
Message-ID: <313189.patch.d025822a3c6a@nixpkgs.nixlore.dev>
In-Reply-To: <313189@nixpkgs.nixlore.dev>
References: <313189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313189/commits/d025822a3c6a0bf964549d7bc069e0354e0f3866
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/loki/default.nix |   1 +
 nixos/tests/loki/ssd.nix     | 228 +++++++++++++++++++++++++++++++++++
 2 files changed, 229 insertions(+)
 create mode 100644 nixos/tests/loki/ssd.nix

diff --git a/nixos/tests/loki/default.nix b/nixos/tests/loki/default.nix
index 2b55506f8a2e..eaca86a68592 100644
--- a/nixos/tests/loki/default.nix
+++ b/nixos/tests/loki/default.nix
@@ -2,4 +2,5 @@
 
 {
   standalone = runTest ./standalone.nix;
+  ssd = runTest ./ssd.nix;
 }
diff --git a/nixos/tests/loki/ssd.nix b/nixos/tests/loki/ssd.nix
new file mode 100644
index 000000000000..6835e1e59269
--- /dev/null
+++ b/nixos/tests/loki/ssd.nix
@@ -0,0 +1,228 @@
+{ lib, pkgs, ... }:
+
+# This test is modeled on the Simple Scalable Deployment (SSD) mode found at
+# https://grafana.com/docs/loki/latest/get-started/deployment-modes/
+
+let
+  inherit (lib) mkMerge maintainers;
+
+  gossipPort = 7946;
+  grpcPort = 9095;
+  httpPort = 3100;
+
+  s3 = {
+    bucket = "loki-bucket";
+    accessKey = "BKIKJAA5BMMU2RHO6IBB";
+    secretKey = "V7f1CwQqAcwo80UEIJEjc5gVQUSSx5ohQ9GSrr12";
+  };
+
+  baseLokiConf = {
+    networking.firewall.allowedTCPPorts = [
+      httpPort
+      gossipPort
+      grpcPort
+    ];
+    networking.firewall.allowedUDPPorts = [ gossipPort ];
+
+    services.loki = {
+      enable = true;
+
+      configuration = {
+        auth_enabled = false;
+
+        memberlist = {
+          randomize_node_name = false;
+          join_members = [
+            "backend:${toString gossipPort}"
+            "read:${toString gossipPort}"
+            "write:${toString gossipPort}"
+          ];
+          bind_addr = [ "::" ];
+          bind_port = gossipPort;
+        };
+
+        common = {
+          ring = {
+            kvstore = {
+              store = "memberlist";
+            };
+          };
+
+          replication_factor = 1;
+          path_prefix = "/tmp/loki/";
+        };
+
+        schema_config = {
+          configs = [
+            {
+              from = "2020-05-15";
+              object_store = "aws";
+              store = "tsdb";
+              schema = "v13";
+              index = {
+                prefix = "index_";
+                period = "24h";
+              };
+            }
+          ];
+        };
+
+        storage_config = {
+          tsdb_shipper = {
+            active_index_directory = "/var/lib/loki/index";
+            cache_location = "/var/lib/loki/index_cache";
+          };
+
+          aws = {
+            insecure = true;
+            endpoint = "http://minio:9000";
+            region = "us-east-1";
+            s3 = "s3://${s3.accessKey}:${s3.secretKey}@minio:9000/${s3.bucket}";
+            s3forcepathstyle = true;
+          };
+        };
+      };
+    };
+  };
+
+  extraLokiConfs = {
+    backend = {
+      services.loki.extraFlags = [ "-target=backend" ];
+      services.loki.configuration = {
+        ruler = {
+          enable_api = true;
+
+          storage = {
+            type = "local";
+            local = {
+              directory = "/tmp/rules";
+            };
+          };
+
+          rule_path = "/tmp/scratch";
+
+          ring = {
+            kvstore = {
+              store = "inmemory";
+            };
+          };
+        };
+      };
+    };
+
+    read = {
+      services.loki.extraFlags = [ "-target=read" ];
+      services.loki.configuration = {
+        common = {
+          compactor_address = "http://backend:${toString httpPort}";
+        };
+      };
+    };
+
+    write = {
+      services.loki.extraFlags = [ "-target=write" ];
+    };
+  };
+
+  lokiNodes = builtins.mapAttrs (
+    _: val:
+    mkMerge [
+      val
+      baseLokiConf
+    ]
+  ) extraLokiConfs;
+in
+{
+  name = "loki-ssd";
+
+  meta = with maintainers; {
+    maintainers = [ willibutz ];
+  };
+
+  nodes = {
+    minio =
+      { pkgs, ... }:
+      {
+        virtualisation.diskSize = 2 * 1024;
+        networking.firewall.allowedTCPPorts = [ 9000 ];
+
+        services.minio = {
+          enable = true;
+          inherit (s3) accessKey secretKey;
+        };
+
+        environment.systemPackages = [ pkgs.minio-client ];
+      };
+
+    inherit (lokiNodes) backend read write;
+
+    # Place logcli in a separate VM to emulate Grafana talking to read endpoint
+    logcli =
+      { ... }:
+      {
+        environment.systemPackages = [ pkgs.grafana-loki ];
+      };
+
+    vector =
+      { ... }:
+      {
+        services.vector = {
+          enable = true;
+          journaldAccess = true;
+          settings = {
+            sources = {
+              journald.type = "journald";
+            };
+
+            sinks = {
+              loki = {
+                type = "loki";
+                inputs = [ "journald" ];
+                endpoint = "http://write:${toString httpPort}";
+                encoding = {
+                  codec = "json";
+                };
+                out_of_order_action = "accept";
+
+                labels.source = "journald";
+              };
+            };
+          };
+        };
+      };
+  };
+
+  testScript = ''
+    minio.wait_for_unit("minio")
+    minio.wait_for_open_port(9000)
+    minio.succeed(
+      "mc alias set minio "
+      + "http://localhost:9000 "
+      + "${s3.accessKey} ${s3.secretKey} --api s3v4",
+      "mc mb minio/${s3.bucket}",
+    )
+
+    # Bucket ready, start Loki VMs
+    for machine in backend, read, write:
+      machine.start()
+      machine.wait_for_unit("loki")
+      machine.wait_for_open_port(3100)
+      machine.wait_for_open_port(7946)
+      machine.wait_for_open_port(9095)
+      machine.succeed("curl http://localhost:${toString httpPort}/ready")
+      machine.wait_until_succeeds(
+        "journalctl -o cat -u loki.service | grep 'Loki started'"
+      )
+
+    vector.start()
+    vector.wait_for_unit("vector")
+
+    logcli.wait_until_succeeds(
+        "${pkgs.grafana-loki}/bin/logcli --addr='http://read:${toString httpPort}' query --no-labels '{source=\"journald\"}' | grep -q 'systemd'"
+    )
+
+    read.wait_until_succeeds(
+      "journalctl -o cat -u loki.service | grep 'executing query'"
+    )
+  '';
+}
