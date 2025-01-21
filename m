From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/rke2: fix single node and multi node tests
Date: Tue, 21 Jan 2025 18:01:09 +0000
Message-ID: <375607.patch.137387ea72a2@nixpkgs.nixlore.dev>
In-Reply-To: <375607@nixpkgs.nixlore.dev>
References: <375607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375607/commits/137387ea72a28dd8a99db477db9925be9272cbb7
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test are now passthrued with the respective rke2 package.
Addiitonally, the tests are pre-provisioned with container images, so
rke2 doesn't try to download them during the tests.
---
 nixos/tests/rke2/multi-node.nix               | 184 +++++++++---------
 nixos/tests/rke2/single-node.nix              | 107 +++++-----
 .../networking/cluster/rke2/builder.nix       |   7 +-
 .../cluster/rke2/latest/versions.nix          |  13 +-
 .../cluster/rke2/stable/versions.nix          |  13 +-
 .../cluster/rke2/testing/versions.nix         |   1 +
 .../networking/cluster/rke2/update-script.sh  |   1 +
 7 files changed, 171 insertions(+), 155 deletions(-)

diff --git a/nixos/tests/rke2/multi-node.nix b/nixos/tests/rke2/multi-node.nix
index 57447388290b..e5c7814ace6b 100644
--- a/nixos/tests/rke2/multi-node.nix
+++ b/nixos/tests/rke2/multi-node.nix
@@ -6,10 +6,24 @@ import ../make-test-python.nix (
     ...
   }:
   let
-    pauseImage = pkgs.dockerTools.streamLayeredImage {
+    throwSystem = throw "RKE2: Unsupported system: ${pkgs.stdenv.hostPlatform.system}";
+    coreImages =
+      {
+        aarch64-linux = rke2.images-core-linux-arm64-tar-zst;
+        x86_64-linux = rke2.images-core-linux-amd64-tar-zst;
+      }
+      .${pkgs.stdenv.hostPlatform.system} or throwSystem;
+    canalImages =
+      {
+        aarch64-linux = rke2.images-canal-linux-arm64-tar-zst;
+        x86_64-linux = rke2.images-canal-linux-amd64-tar-zst;
+      }
+      .${pkgs.stdenv.hostPlatform.system} or throwSystem;
+    pauseImage = pkgs.dockerTools.buildImage {
       name = "test.local/pause";
       tag = "local";
-      contents = pkgs.buildEnv {
+      compressor = "zstd";
+      copyToRoot = pkgs.buildEnv {
         name = "rke2-pause-image-env";
         paths = with pkgs; [
           tini
@@ -52,105 +66,108 @@ import ../make-test-python.nix (
               command: ["socat", "TCP4-LISTEN:8000,fork", "EXEC:echo server"]
     '';
     tokenFile = pkgs.writeText "token" "p@s$w0rd";
-    agentTokenFile = pkgs.writeText "agent-token" "p@s$w0rd";
+    agentTokenFile = pkgs.writeText "agent-token" "agentP@s$w0rd";
+    serverIp = "192.168.1.1";
+    agentIp = "192.168.1.2";
   in
   {
     name = "${rke2.name}-multi-node";
     meta.maintainers = rke2.meta.maintainers;
 
     nodes = {
-      server1 =
-        { pkgs, ... }:
+      server =
+        { nodes, pkgs, ... }:
         {
-          networking.firewall.enable = false;
-          networking.useDHCP = false;
-          networking.defaultGateway = "192.168.1.1";
-          networking.interfaces.eth1.ipv4.addresses = pkgs.lib.mkForce [
-            {
-              address = "192.168.1.1";
-              prefixLength = 24;
-            }
-          ];
-
-          virtualisation.memorySize = 1536;
-          virtualisation.diskSize = 4096;
-
-          services.rke2 = {
-            enable = true;
-            role = "server";
-            inherit tokenFile;
-            inherit agentTokenFile;
-            nodeName = "${rke2.name}-server1";
-            package = rke2;
-            nodeIP = "192.168.1.1";
-            disable = [
-              "rke2-coredns"
-              "rke2-metrics-server"
-              "rke2-ingress-nginx"
-            ];
-            extraFlags = [
-              "--cluster-reset"
-            ];
+          # Setup image archives to be imported by rke2
+          systemd.tmpfiles.settings."10-rke2" = {
+            "/var/lib/rancher/rke2/agent/images/rke2-images-core.tar.zst" = {
+              "L+".argument = "${coreImages}";
+            };
+            "/var/lib/rancher/rke2/agent/images/rke2-images-canal.tar.zst" = {
+              "L+".argument = "${canalImages}";
+            };
+            "/var/lib/rancher/rke2/agent/images/test.tar.zst" = {
+              "L+".argument = "${pauseImage}";
+            };
           };
-        };
 
-      server2 =
-        { pkgs, ... }:
-        {
-          networking.firewall.enable = false;
+          networking.firewall.allowedUDPPorts = [ 8472 ];
+          networking.firewall.allowedTCPPorts = [
+            6443
+            9099
+            9345
+          ];
           networking.useDHCP = false;
-          networking.defaultGateway = "192.168.1.2";
+          networking.defaultGateway = serverIp;
           networking.interfaces.eth1.ipv4.addresses = pkgs.lib.mkForce [
             {
-              address = "192.168.1.2";
+              address = serverIp;
               prefixLength = 24;
             }
           ];
 
-          virtualisation.memorySize = 1536;
-          virtualisation.diskSize = 4096;
+          # RKE2 needs more resources than the default
+          virtualisation.cores = 4;
+          virtualisation.memorySize = 4096;
+          virtualisation.diskSize = 8092;
 
           services.rke2 = {
             enable = true;
             role = "server";
-            serverAddr = "https://192.168.1.1:6443";
+            package = rke2;
             inherit tokenFile;
             inherit agentTokenFile;
-            nodeName = "${rke2.name}-server2";
-            package = rke2;
-            nodeIP = "192.168.1.2";
+            # Without nodeIP the apiserver starts with the wrong service IP family
+            nodeIP = serverIp;
             disable = [
               "rke2-coredns"
               "rke2-metrics-server"
               "rke2-ingress-nginx"
+              "rke2-snapshot-controller"
+              "rke2-snapshot-controller-crd"
+              "rke2-snapshot-validation-webhook"
             ];
           };
         };
 
-      agent1 =
-        { pkgs, ... }:
+      agent =
+        { nodes, pkgs, ... }:
         {
-          networking.firewall.enable = false;
+          # Setup image archives to be imported by rke2
+          systemd.tmpfiles.settings."10-rke2" = {
+            "/var/lib/rancher/rke2/agent/images/rke2-images-core.linux-amd64.tar.zst" = {
+              "L+".argument = "${coreImages}";
+            };
+            "/var/lib/rancher/rke2/agent/images/rke2-images-canal.linux-amd64.tar.zst" = {
+              "L+".argument = "${canalImages}";
+            };
+            "/var/lib/rancher/rke2/agent/images/test.tar.zst" = {
+              "L+".argument = "${pauseImage}";
+            };
+          };
+
+          networking.firewall.allowedTCPPorts = [ 9099 ];
+          networking.firewall.allowedUDPPorts = [ 8472 ];
           networking.useDHCP = false;
-          networking.defaultGateway = "192.168.1.3";
+          networking.defaultGateway = agentIp;
           networking.interfaces.eth1.ipv4.addresses = pkgs.lib.mkForce [
             {
-              address = "192.168.1.3";
+              address = agentIp;
               prefixLength = 24;
             }
           ];
 
-          virtualisation.memorySize = 1536;
-          virtualisation.diskSize = 4096;
+          # The agent node can work with less resources
+          virtualisation.memorySize = 2048;
+          virtualisation.diskSize = 8092;
 
           services.rke2 = {
             enable = true;
             role = "agent";
-            tokenFile = agentTokenFile;
-            serverAddr = "https://192.168.1.2:6443";
-            nodeName = "${rke2.name}-agent1";
             package = rke2;
-            nodeIP = "192.168.1.3";
+            tokenFile = agentTokenFile;
+            serverAddr = "https://${serverIp}:9345";
+            nodeIP = agentIp;
           };
         };
     };
@@ -158,53 +175,42 @@ import ../make-test-python.nix (
     testScript =
       let
         kubectl = "${pkgs.kubectl}/bin/kubectl --kubeconfig=/etc/rancher/rke2/rke2.yaml";
-        ctr = "${pkgs.containerd}/bin/ctr -a /run/k3s/containerd/containerd.sock";
         jq = "${pkgs.jq}/bin/jq";
-        ping = "${pkgs.iputils}/bin/ping";
       in
+      # python
       ''
-        machines = [server1, server2, agent1]
-
-        for machine in machines:
-            machine.start()
-            machine.wait_for_unit("rke2")
+        start_all()
 
-        # wait for the agent to show up
-        server1.succeed("${kubectl} get node ${rke2.name}-agent1")
+        server.wait_for_unit("rke2-server")
+        agent.wait_for_unit("rke2-agent")
 
-        for machine in machines:
-            machine.succeed("${pauseImage} | ${ctr} image import -")
+        # wait for the agent to be ready
+        server.wait_until_succeeds(r"""${kubectl} wait --for='jsonpath={.status.conditions[?(@.type=="Ready")].status}=True' nodes/agent""")
 
-        server1.succeed("${kubectl} cluster-info")
-        server1.wait_until_succeeds("${kubectl} get serviceaccount default")
+        server.succeed("${kubectl} cluster-info")
+        server.wait_until_succeeds("${kubectl} get serviceaccount default")
 
         # Now create a pod on each node via a daemonset and verify they can talk to each other.
-        server1.succeed("${kubectl} apply -f ${networkTestDaemonset}")
-        server1.wait_until_succeeds(
+        server.succeed("${kubectl} apply -f ${networkTestDaemonset}")
+        server.wait_until_succeeds(
             f'[ "$(${kubectl} get ds test -o json | ${jq} .status.numberReady)" -eq {len(machines)} ]'
         )
 
         # Get pod IPs
-        pods = server1.succeed("${kubectl} get po -o json | ${jq} '.items[].metadata.name' -r").splitlines()
+        pods = server.succeed("${kubectl} get po -o json | ${jq} '.items[].metadata.name' -r").splitlines()
         pod_ips = [
-            server1.succeed(f"${kubectl} get po {n} -o json | ${jq} '.status.podIP' -cr").strip() for n in pods
+            server.succeed(f"${kubectl} get po {n} -o json | ${jq} '.status.podIP' -cr").strip() for n in pods
         ]
 
-        # Verify each server can ping each pod ip
+        # Verify each node can ping each pod ip
         for pod_ip in pod_ips:
-            server1.succeed(f"${ping} -c 1 {pod_ip}")
-            agent1.succeed(f"${ping} -c 1 {pod_ip}")
-
-        # Verify the pods can talk to each other
-        resp = server1.wait_until_succeeds(f"${kubectl} exec {pods[0]} -- socat TCP:{pod_ips[1]}:8000 -")
-        assert resp.strip() == "server"
-        resp = server1.wait_until_succeeds(f"${kubectl} exec {pods[1]} -- socat TCP:{pod_ips[0]}:8000 -")
-        assert resp.strip() == "server"
-
-        # Cleanup
-        server1.succeed("${kubectl} delete -f ${networkTestDaemonset}")
-        for machine in machines:
-            machine.shutdown()
+            # The CNI sometimes needs a little time
+            server.wait_until_succeeds(f"ping -c 1 {pod_ip}", timeout=5)
+            agent.wait_until_succeeds(f"ping -c 1 {pod_ip}", timeout=5)
+            # Verify the server can exec into the pod
+            for pod in pods:
+                resp = server.succeed(f"${kubectl} exec {pod} -- socat TCP:{pod_ip}:8000 -")
+                assert resp.strip() == "server"
       '';
   }
 )
diff --git a/nixos/tests/rke2/single-node.nix b/nixos/tests/rke2/single-node.nix
index 32a90e17f58f..74f345d82540 100644
--- a/nixos/tests/rke2/single-node.nix
+++ b/nixos/tests/rke2/single-node.nix
@@ -6,69 +6,78 @@ import ../make-test-python.nix (
     ...
   }:
   let
-    pauseImage = pkgs.dockerTools.streamLayeredImage {
-      name = "test.local/pause";
+    throwSystem = throw "RKE2: Unsupported system: ${pkgs.stdenv.hostPlatform.system}";
+    coreImages =
+      {
+        aarch64-linux = rke2.images-core-linux-arm64-tar-zst;
+        x86_64-linux = rke2.images-core-linux-amd64-tar-zst;
+      }
+      .${pkgs.stdenv.hostPlatform.system} or throwSystem;
+    canalImages =
+      {
+        aarch64-linux = rke2.images-canal-linux-arm64-tar-zst;
+        x86_64-linux = rke2.images-canal-linux-amd64-tar-zst;
+      }
+      .${pkgs.stdenv.hostPlatform.system} or throwSystem;
+    helloImage = pkgs.dockerTools.buildImage {
+      name = "test.local/hello";
       tag = "local";
-      contents = pkgs.buildEnv {
-        name = "rke2-pause-image-env";
-        paths = with pkgs; [
-          tini
-          (hiPrio coreutils)
-          busybox
-        ];
-      };
-      config.Entrypoint = [
-        "/bin/tini"
-        "--"
-        "/bin/sleep"
-        "inf"
-      ];
+      compressor = "zstd";
+      copyToRoot = pkgs.hello;
+      config.Entrypoint = [ "${pkgs.hello}/bin/hello" ];
     };
-    testPodYaml = pkgs.writeText "test.yaml" ''
-      apiVersion: v1
-      kind: Pod
+    testJobYaml = pkgs.writeText "test.yaml" ''
+      apiVersion: batch/v1
+      kind: Job
       metadata:
         name: test
       spec:
-        containers:
-        - name: test
-          image: test.local/pause:local
-          imagePullPolicy: Never
-          command: ["sh", "-c", "sleep inf"]
+        template:
+          spec:
+            containers:
+            - name: test
+              image: "test.local/hello:local"
+            restartPolicy: Never
     '';
   in
   {
     name = "${rke2.name}-single-node";
     meta.maintainers = rke2.meta.maintainers;
-
     nodes.machine =
-      { pkgs, ... }:
+      { nodes, pkgs, ... }:
       {
-        networking.firewall.enable = false;
-        networking.useDHCP = false;
-        networking.defaultGateway = "192.168.1.1";
-        networking.interfaces.eth1.ipv4.addresses = pkgs.lib.mkForce [
-          {
-            address = "192.168.1.1";
-            prefixLength = 24;
-          }
-        ];
+        # Setup image archives to be imported by rke2
+        systemd.tmpfiles.settings."10-rke2" = {
+          "/var/lib/rancher/rke2/agent/images/rke2-images-core.tar.zst" = {
+            "L+".argument = "${coreImages}";
+          };
+          "/var/lib/rancher/rke2/agent/images/rke2-images-canal.tar.zst" = {
+            "L+".argument = "${canalImages}";
+          };
+          "/var/lib/rancher/rke2/agent/images/hello.tar.zst" = {
+            "L+".argument = "${helloImage}";
+          };
+        };
 
-        virtualisation.memorySize = 1536;
-        virtualisation.diskSize = 4096;
+        # RKE2 needs more resources than the default
+        virtualisation.cores = 4;
+        virtualisation.memorySize = 4096;
+        virtualisation.diskSize = 8092;
 
         services.rke2 = {
           enable = true;
           role = "server";
           package = rke2;
-          nodeIP = "192.168.1.1";
+          # Without nodeIP the apiserver starts with the wrong service IP family
+          nodeIP = nodes.machine.networking.primaryIPAddress;
+          # Slightly reduce resource consumption
           disable = [
             "rke2-coredns"
             "rke2-metrics-server"
             "rke2-ingress-nginx"
-          ];
-          extraFlags = [
-            "--cluster-reset"
+            "rke2-snapshot-controller"
+            "rke2-snapshot-controller-crd"
+            "rke2-snapshot-validation-webhook"
           ];
         };
       };
@@ -76,23 +85,19 @@ import ../make-test-python.nix (
     testScript =
       let
         kubectl = "${pkgs.kubectl}/bin/kubectl --kubeconfig=/etc/rancher/rke2/rke2.yaml";
-        ctr = "${pkgs.containerd}/bin/ctr -a /run/k3s/containerd/containerd.sock";
       in
+      # python
       ''
         start_all()
 
-        machine.wait_for_unit("rke2")
+        machine.wait_for_unit("rke2-server")
         machine.succeed("${kubectl} cluster-info")
-        machine.wait_until_succeeds(
-          "${pauseImage} | ${ctr} -n k8s.io image import -"
-        )
 
         machine.wait_until_succeeds("${kubectl} get serviceaccount default")
-        machine.succeed("${kubectl} apply -f ${testPodYaml}")
-        machine.succeed("${kubectl} wait --for 'condition=Ready' pod/test")
-        machine.succeed("${kubectl} delete -f ${testPodYaml}")
-
-        machine.shutdown()
+        machine.succeed("${kubectl} apply -f ${testJobYaml}")
+        machine.wait_until_succeeds("${kubectl} wait --for 'condition=complete' job/test")
+        output = machine.succeed("${kubectl} logs -l batch.kubernetes.io/job-name=test")
+        assert output.rstrip() == "Hello, world!", f"unexpected output of test job: {output}"
       '';
   }
 )
diff --git a/pkgs/applications/networking/cluster/rke2/builder.nix b/pkgs/applications/networking/cluster/rke2/builder.nix
index ce7b3ab969e4..830ddfdad2c9 100644
--- a/pkgs/applications/networking/cluster/rke2/builder.nix
+++ b/pkgs/applications/networking/cluster/rke2/builder.nix
@@ -1,5 +1,6 @@
 lib:
 {
+  releaseName,
   rke2Version,
   rke2Commit,
   rke2TarballHash,
@@ -131,9 +132,9 @@ buildGoModule rec {
           version = "v${version}";
         };
       }
-      // lib.optionalAttrs stdenv.hostPlatform.isLinux {
-        inherit (nixosTests) rke2;
-      };
+      // (lib.optionalAttrs stdenv.isLinux (
+        lib.mapAttrs (name: value: nixosTests.rke2.${name}.${releaseName}) nixosTests.rke2
+      ));
   } // (lib.mapAttrs (_: value: fetchurl value) imagesVersions);
 
   meta = with lib; {
diff --git a/pkgs/applications/networking/cluster/rke2/latest/versions.nix b/pkgs/applications/networking/cluster/rke2/latest/versions.nix
index 6741086f37c0..dd6f97cdd243 100644
--- a/pkgs/applications/networking/cluster/rke2/latest/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/latest/versions.nix
@@ -1,10 +1,11 @@
 {
-  rke2Version = "1.32.1+rke2r1";
-  rke2Commit = "c0f7be4407cf2c437cacfe735e5c943e827f2ff8";
-  rke2TarballHash = "sha256-clZpTnMnj2PRDDYz7+r11RlyX2ExwsE1Tmdt3/kUmtE=";
-  rke2VendorHash = "sha256-aIB2fRkccx5fXMnFxZ+tirXp5gg8o/h/a6Lgc+EG4L4=";
-  k8sVersion = "v1.32.1";
-  k8sImageTag = "v1.32.1-rke2r1-build20250115";
+  releaseName = "rke2_latest";
+  rke2Version = "1.32.0+rke2r1";
+  rke2Commit = "1182e7eb91b27b1686e69306eb2e227928a27a38";
+  rke2TarballHash = "sha256-mmHQxiNcfgZTTdYPJPO7WTIlaCRM4CWsWwfRUcAR8ho=";
+  rke2VendorHash = "sha256-6Y3paEQJ8yHzONqalzoe15TjWhF3zGsM92LS1AcJ2GM=";
+  k8sVersion = "v1.32.0";
+  k8sImageTag = "v1.32.0-rke2r1-build20241212";
   etcdVersion = "v3.5.16-k3s1-build20241106";
   pauseVersion = "3.6";
   ccmVersion = "v1.32.0-rc3.0.20241220224140-68fbd1a6b543-build20250101";
diff --git a/pkgs/applications/networking/cluster/rke2/stable/versions.nix b/pkgs/applications/networking/cluster/rke2/stable/versions.nix
index ea5d886d8d9e..a77570bf8b15 100644
--- a/pkgs/applications/networking/cluster/rke2/stable/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/stable/versions.nix
@@ -1,10 +1,11 @@
 {
-  rke2Version = "1.31.5+rke2r1";
-  rke2Commit = "08e198bbe3f0b8d4c9b0af4d92085c06bb94aa89";
-  rke2TarballHash = "sha256-GG1GOs/kLWDCvc/+l0ymRpJzEthIyGpampCjvfnEPB8=";
-  rke2VendorHash = "sha256-xWqMidOWiLgJXp6AEITkyOieLw4yi1JMmi80YS4RNy0=";
-  k8sVersion = "v1.31.5";
-  k8sImageTag = "v1.31.5-rke2r1-build20250115";
+  releaseName = "rke2_stable";
+  rke2Version = "1.31.4+rke2r1";
+  rke2Commit = "5142beec71f7a61804840df5b434c2fd7137ce82";
+  rke2TarballHash = "sha256-Lebi3a7kNA9IQCVVkYfUoGEeEiLScqpOx1aTCFElDvw=";
+  rke2VendorHash = "sha256-DGmu1vFNcu1O2wuEwRZRBTL/TP2lJ9ggQ2M/Ix+jknM=";
+  k8sVersion = "v1.31.4";
+  k8sImageTag = "v1.31.4-rke2r1-build20241212";
   etcdVersion = "v3.5.16-k3s1-build20241106";
   pauseVersion = "3.6";
   ccmVersion = "v1.31.2-0.20241016053446-0955fa330f90-build20241016";
diff --git a/pkgs/applications/networking/cluster/rke2/testing/versions.nix b/pkgs/applications/networking/cluster/rke2/testing/versions.nix
index 69617c82d631..8a11d93a82da 100644
--- a/pkgs/applications/networking/cluster/rke2/testing/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/testing/versions.nix
@@ -1,4 +1,5 @@
 {
+  releaseName = "rke2_testing";
   rke2Version = "1.31.4-rc3+rke2r1";
   rke2Commit = "b2d8003d79075e7331ab8f2d1e1a3c494ed944b9";
   rke2TarballHash = "sha256-eTA+/fF6HuXDT4EUnvPIaJtLfbNGk9BXG+z3zCRPh9s=";
diff --git a/pkgs/applications/networking/cluster/rke2/update-script.sh b/pkgs/applications/networking/cluster/rke2/update-script.sh
index cc53a994937d..4fe12ddcc90c 100755
--- a/pkgs/applications/networking/cluster/rke2/update-script.sh
+++ b/pkgs/applications/networking/cluster/rke2/update-script.sh
@@ -61,6 +61,7 @@ done <<<"${IMAGES_ARCHIVES}" | jq --slurp 'reduce .[] as $item ({}; . * $item)'
 
 cat << EOF > "${WORKDIR}/${CHANNEL_NAME}/versions.nix"
 {
+  releaseName = "rke2_${CHANNEL_NAME}";
   rke2Version = "${RKE2_VERSION}";
   rke2Commit = "${RKE2_COMMIT}";
   rke2TarballHash = "${STORE_HASH}";
