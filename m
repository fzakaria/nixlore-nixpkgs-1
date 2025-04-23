From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/rke2: add option for auto-deploying manifests (AddOns)
Date: Wed, 23 Apr 2025 09:29:41 +0000
Message-ID: <401080.patch.8c4c0264538b@nixpkgs.nixlore.dev>
In-Reply-To: <401080@nixpkgs.nixlore.dev>
References: <401080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401080/commits/8c4c0264538b1d4c86896e0b6eb69dcaba4fae7f
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any manifest specified will automatically be deployed to Kubernetes in a
manner similar to kubectl apply.

https://docs.rke2.io/advanced#auto-deploying-manifests
---
 .../modules/services/cluster/rke2/default.nix | 170 ++++++++++++++++++
 nixos/tests/rke2/multi-node.nix               |  96 +++++-----
 nixos/tests/rke2/single-node.nix              |  84 ++++++---
 3 files changed, 281 insertions(+), 69 deletions(-)

diff --git a/nixos/modules/services/cluster/rke2/default.nix b/nixos/modules/services/cluster/rke2/default.nix
index 1c7ef3af1c8a..ecf2f09c7d81 100644
--- a/nixos/modules/services/cluster/rke2/default.nix
+++ b/nixos/modules/services/cluster/rke2/default.nix
@@ -6,6 +6,74 @@
 }:
 let
   cfg = config.services.rke2;
+  manifestDir = "/var/lib/rancher/rke2/server/manifests";
+  # Manifests need a json suffix to be respected by rke2
+  mkManifestTarget = name: if (lib.hasSuffix ".json" name) then name else name + ".json";
+
+  manifestModule = lib.types.submodule (
+    {
+      name,
+      config,
+      options,
+      ...
+    }:
+    {
+      options = {
+        enable = lib.mkOption {
+          type = lib.types.bool;
+          default = true;
+          description = "Whether this manifest file should be generated.";
+        };
+
+        target = lib.mkOption {
+          type = lib.types.nonEmptyStr;
+          example = "my-manifest.json";
+          description = ''
+            Name of the symlink (relative to {file}`${manifestDir}`). Defaults to the attribute
+            name with a `.json` suffix. Target names should avoid `.yaml` endings, as RKE2 tries
+            to open all YAML manifests with write permissions during startup, which will not work
+            with generated files in the Nix store.
+          '';
+        };
+
+        content = lib.mkOption {
+          type = with lib.types; nullOr (either attrs (listOf attrs));
+          default = null;
+          description = ''
+            Content of the manifest file. A list of attribute sets will generate multiple objects
+            in a single manifest file.
+          '';
+        };
+
+        source = lib.mkOption {
+          type = lib.types.path;
+          example = lib.literalExpression "./manifests/app.yaml";
+          description = ''
+            Path of the source manifest file. This will override the `content` option.
+          '';
+        };
+      };
+
+      config = {
+        target = lib.mkDefault (mkManifestTarget name);
+        source = lib.mkIf (config.content != null) (
+          let
+            name' = "rke2-manifest-" + builtins.baseNameOf name;
+            mkSource =
+              content:
+              builtins.toFile name' (
+                builtins.toJSON {
+                  apiVersion = "v1";
+                  kind = "List";
+                  items = lib.toList content;
+                }
+              );
+          in
+          lib.mkDerivedConfig options.content mkSource
+        );
+      };
+    }
+  );
 in
 {
   imports = [ ];
@@ -212,6 +280,95 @@ in
         HOME = "/root";
       };
     };
+
+    manifests = lib.mkOption {
+      type = lib.types.attrsOf manifestModule;
+      default = { };
+      example = lib.literalExpression ''
+        {
+          deployment.source = ../manifests/deployment.yaml;
+          my-service = {
+            enable = false;
+            target = "app-service.yaml";
+            content = {
+              apiVersion = "v1";
+              kind = "Service";
+              metadata = {
+                name = "app-service";
+              };
+              spec = {
+                selector = {
+                  "app.kubernetes.io/name" = "MyApp";
+                };
+                ports = [
+                  {
+                    name = "name-of-service-port";
+                    protocol = "TCP";
+                    port = 80;
+                    targetPort = "http-web-svc";
+                  }
+                ];
+              };
+            };
+          };
+
+          nginx.content = [
+            {
+              apiVersion = "v1";
+              kind = "Pod";
+              metadata = {
+                name = "nginx";
+                labels = {
+                  "app.kubernetes.io/name" = "MyApp";
+                };
+              };
+              spec = {
+                containers = [
+                  {
+                    name = "nginx";
+                    image = "nginx:1.14.2";
+                    ports = [
+                      {
+                        containerPort = 80;
+                        name = "http-web-svc";
+                      }
+                    ];
+                  }
+                ];
+              };
+            }
+            {
+              apiVersion = "v1";
+              kind = "Service";
+              metadata = {
+                name = "nginx-service";
+              };
+              spec = {
+                selector = {
+                  "app.kubernetes.io/name" = "MyApp";
+                };
+                ports = [
+                  {
+                    name = "name-of-service-port";
+                    protocol = "TCP";
+                    port = 80;
+                    targetPort = "http-web-svc";
+                  }
+                ];
+              };
+            }
+          ];
+        };
+      '';
+      description = ''
+        Auto-deploying manifests (AddOns) that are automatically deployed to Kubernetes in a manner
+        similar to `kubectl apply`. Note that removig manifests will not remove or otherwise modify
+        the resources it created. Use the the `--disable` flag or disable AddOns in the config file
+        to delete/disable AddOns. See the
+        [auto-deploying manifests docs](https://docs.rke2.io/advanced#auto-deploying-manifests)
+        for further information.
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -258,6 +415,19 @@ in
       "kernel.panic_on_oops" = 1;
     };
 
+    systemd.tmpfiles.settings."10-rke2" =
+      let
+        enabledManifests = lib.filterAttrs (_: v: v.enable) cfg.manifests;
+        # Make a systemd-tmpfiles rule to link a manifest file
+        mkManifestRule = manifest: {
+          name = "${manifestDir}/${manifest.target}";
+          value = {
+            "L+".argument = "${manifest.source}";
+          };
+        };
+      in
+      (lib.mapAttrs' (_: v: mkManifestRule v) enabledManifests);
+
     systemd.services."rke2-${cfg.role}" = {
       description = "Rancher Kubernetes Engine v2";
       documentation = [ "https://github.com/rancher/rke2#readme" ];
diff --git a/nixos/tests/rke2/multi-node.nix b/nixos/tests/rke2/multi-node.nix
index 075e0c5146ca..b7a4e76a5363 100644
--- a/nixos/tests/rke2/multi-node.nix
+++ b/nixos/tests/rke2/multi-node.nix
@@ -31,46 +31,21 @@ import ../make-test-python.nix (
         ];
       };
     };
-    # A daemonset that responds 'hello' on port 8000
-    networkTestDaemonset = pkgs.writeText "test.yml" ''
-      apiVersion: apps/v1
-      kind: DaemonSet
-      metadata:
-        name: test
-        labels:
-          name: test
-      spec:
-        selector:
-          matchLabels:
-            name: test
-        template:
-          metadata:
-            labels:
-              name: test
-          spec:
-            containers:
-            - name: test
-              image: test.local/hello:local
-              imagePullPolicy: Never
-              resources:
-                limits:
-                  memory: 20Mi
-              command: ["socat", "TCP4-LISTEN:8000,fork", "EXEC:echo hello"]
-    '';
     tokenFile = pkgs.writeText "token" "p@s$w0rd";
     agentTokenFile = pkgs.writeText "agent-token" "agentP@s$w0rd";
     # Let flannel use eth1 to enable inter-node communication in tests
-    canalConfig = pkgs.writeText "rke2-canal-config.yaml" ''
-      apiVersion: helm.cattle.io/v1
-      kind: HelmChartConfig
-      metadata:
-        name: rke2-canal
-        namespace: kube-system
-      spec:
-        valuesContent: |-
-          flannel:
-            iface: "eth1"
-    '';
+    canalConfig = {
+      apiVersion = "helm.cattle.io/v1";
+      kind = "HelmChartConfig";
+      metadata = {
+        name = "rke2-canal";
+        namespace = "kube-system";
+      };
+      # spec.valuesContent needs to a string, either json or yaml
+      spec.valuesContent = builtins.toJSON {
+        flannel.iface = "eth1";
+      };
+    };
   in
   {
     name = "${rke2.name}-multi-node";
@@ -96,10 +71,6 @@ import ../make-test-python.nix (
             "/var/lib/rancher/rke2/agent/images/hello.tar.zst" = {
               "L+".argument = "${helloImage}";
             };
-            # Copy the canal config so that rke2 can write the remaining default values to it
-            "/var/lib/rancher/rke2/server/manifests/rke2-canal-config.yaml" = {
-              "C".argument = "${canalConfig}";
-            };
           };
 
           # Canal CNI with VXLAN
@@ -134,6 +105,36 @@ import ../make-test-python.nix (
               "rke2-snapshot-controller-crd"
               "rke2-snapshot-validation-webhook"
             ];
+            manifests = {
+              canal-config.content = canalConfig;
+              # A daemonset that responds 'hello' on port 8000
+              network-test.content = {
+                apiVersion = "apps/v1";
+                kind = "DaemonSet";
+                metadata = {
+                  name = "test";
+                  labels.name = "test";
+                };
+                spec = {
+                  selector.matchLabels.name = "test";
+                  template = {
+                    metadata.labels.name = "test";
+                    spec.containers = [
+                      {
+                        name = "hello";
+                        image = "${helloImage.imageName}:${helloImage.imageTag}";
+                        imagePullPolicy = "Never";
+                        command = [
+                          "socat"
+                          "TCP4-LISTEN:8000,fork"
+                          "EXEC:echo hello"
+                        ];
+                      }
+                    ];
+                  };
+                };
+              };
+            };
           };
         };
 
@@ -156,9 +157,6 @@ import ../make-test-python.nix (
             "/var/lib/rancher/rke2/agent/images/hello.tar.zst" = {
               "L+".argument = "${helloImage}";
             };
-            "/var/lib/rancher/rke2/server/manifests/rke2-canal-config.yaml" = {
-              "C".argument = "${canalConfig}";
-            };
           };
 
           # Canal CNI health checks
@@ -177,6 +175,7 @@ import ../make-test-python.nix (
             tokenFile = agentTokenFile;
             serverAddr = "https://${nodes.server.networking.primaryIPAddress}:9345";
             nodeIP = config.networking.primaryIPAddress;
+            manifests.canal-config.content = canalConfig;
           };
         };
     };
@@ -199,8 +198,7 @@ import ../make-test-python.nix (
         server.succeed("${kubectl} cluster-info")
         server.wait_until_succeeds("${kubectl} get serviceaccount default")
 
-        # Now create a pod on each node via a daemonset and verify they can talk to each other.
-        server.succeed("${kubectl} apply -f ${networkTestDaemonset}")
+        # Now verify that each daemonset pod can talk to each other.
         server.wait_until_succeeds(
             f'[ "$(${kubectl} get ds test -o json | ${jq} .status.numberReady)" -eq {len(machines)} ]'
         )
@@ -217,9 +215,9 @@ import ../make-test-python.nix (
             server.wait_until_succeeds(f"ping -c 1 {pod_ip}", timeout=5)
             agent.wait_until_succeeds(f"ping -c 1 {pod_ip}", timeout=5)
             # Verify the server can exec into the pod
-            # for pod in pods:
-            #     resp = server.succeed(f"${kubectl} exec {pod} -- socat TCP:{pod_ip}:8000 -")
-            #     assert resp.strip() == "hello", f"Unexpected response from hello daemonset: {resp.strip()}"
+            for pod in pods:
+                resp = server.succeed(f"${kubectl} exec {pod} -- socat TCP:{pod_ip}:8000 -").strip()
+                assert resp == "hello", f"Unexpected response from hello daemonset: {resp}"
       '';
   }
 )
diff --git a/nixos/tests/rke2/single-node.nix b/nixos/tests/rke2/single-node.nix
index 28117a8b84ce..b88392637552 100644
--- a/nixos/tests/rke2/single-node.nix
+++ b/nixos/tests/rke2/single-node.nix
@@ -26,19 +26,13 @@ import ../make-test-python.nix (
       copyToRoot = pkgs.hello;
       config.Entrypoint = [ "${pkgs.hello}/bin/hello" ];
     };
-    testJobYaml = pkgs.writeText "test.yaml" ''
-      apiVersion: batch/v1
-      kind: Job
-      metadata:
-        name: test
-      spec:
-        template:
-          spec:
-            containers:
-            - name: test
-              image: "test.local/hello:local"
-            restartPolicy: Never
-    '';
+    # A ConfigMap in regular yaml format
+    cmFile = (pkgs.formats.yaml { }).generate "rke2-manifest-from-file.yaml" {
+      apiVersion = "v1";
+      kind = "ConfigMap";
+      metadata.name = "from-file";
+      data.username = "foo-file";
+    };
   in
   {
     name = "${rke2.name}-single-node";
@@ -84,6 +78,42 @@ import ../make-test-python.nix (
             "rke2-snapshot-controller-crd"
             "rke2-snapshot-validation-webhook"
           ];
+          manifests = {
+            test-job.content = {
+              apiVersion = "batch/v1";
+              kind = "Job";
+              metadata.name = "test";
+              spec.template.spec = {
+                containers = [
+                  {
+                    name = "hello";
+                    image = "${helloImage.imageName}:${helloImage.imageTag}";
+                  }
+                ];
+                restartPolicy = "Never";
+              };
+            };
+            disabled = {
+              enable = false;
+              content = {
+                apiVersion = "v1";
+                kind = "ConfigMap";
+                metadata.name = "disabled";
+                data.username = "foo";
+              };
+            };
+            from-file.source = "${cmFile}";
+            custom-target = {
+              enable = true;
+              target = "my-manifest.json";
+              content = {
+                apiVersion = "v1";
+                kind = "ConfigMap";
+                metadata.name = "custom-target";
+                data.username = "foo-custom";
+              };
+            };
+          };
         };
       };
 
@@ -95,14 +125,28 @@ import ../make-test-python.nix (
       ''
         start_all()
 
-        machine.wait_for_unit("rke2-server")
-        machine.succeed("${kubectl} cluster-info")
+        with subtest("Start cluster"):
+          machine.wait_for_unit("rke2-server")
+          machine.succeed("${kubectl} cluster-info")
+          machine.wait_until_succeeds("${kubectl} get serviceaccount default")
+
+        with subtest("Test job completes successfully"):
+          machine.wait_until_succeeds("${kubectl} wait --for 'condition=complete' job/test")
+          output = machine.succeed("${kubectl} logs -l batch.kubernetes.io/job-name=test").rstrip()
+          assert output == "Hello, world!", f"unexpected output of test job: {output}"
+
+        with subtest("ConfigMap from-file exists"):
+          output = machine.succeed("${kubectl} get cm from-file -o=jsonpath='{.data.username}'").rstrip()
+          assert output == "foo-file", f"Unexpected data in Configmap from-file: {output}"
+
+        with subtest("ConfigMap custom-target exists"):
+          # Check that the file exists at the custom target path
+          machine.succeed("ls /var/lib/rancher/rke2/server/manifests/my-manifest.json")
+          output = machine.succeed("${kubectl} get cm custom-target -o=jsonpath='{.data.username}'").rstrip()
+          assert output == "foo-custom", f"Unexpected data in Configmap custom-target: {output}"
 
-        machine.wait_until_succeeds("${kubectl} get serviceaccount default")
-        machine.succeed("${kubectl} apply -f ${testJobYaml}")
-        machine.wait_until_succeeds("${kubectl} wait --for 'condition=complete' job/test")
-        output = machine.succeed("${kubectl} logs -l batch.kubernetes.io/job-name=test")
-        assert output.rstrip() == "Hello, world!", f"unexpected output of test job: {output}"
+        with subtest("Disabled ConfigMap doesn't exist"):
+          machine.fail("${kubectl} get cm disabled")
       '';
   }
 )
