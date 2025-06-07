From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/35] nixosTests.flannel: handleTest -> runTest
Date: Sat, 07 Jun 2025 10:25:21 +0000
Message-ID: <414711.patch.40a27ed8e72e@nixpkgs.nixlore.dev>
In-Reply-To: <414711@nixpkgs.nixlore.dev>
References: <414711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414711/commits/40a27ed8e72e3ac29dd4e703a488ffdc1cd16b1a
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |   2 +-
 nixos/tests/flannel.nix   | 108 +++++++++++++++++---------------------
 2 files changed, 50 insertions(+), 60 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d204d2155d1c..1aa54c48d472 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -530,7 +530,7 @@ in
   };
   fish = runTest ./fish.nix;
   firezone = runTest ./firezone/firezone.nix;
-  flannel = handleTestOn [ "x86_64-linux" ] ./flannel.nix { };
+  flannel = runTestOn [ "x86_64-linux" ] ./flannel.nix;
   flaresolverr = runTest ./flaresolverr.nix;
   flood = runTest ./flood.nix;
   floorp = runTest {
diff --git a/nixos/tests/flannel.nix b/nixos/tests/flannel.nix
index 738558e64afc..9bcd920bdc70 100644
--- a/nixos/tests/flannel.nix
+++ b/nixos/tests/flannel.nix
@@ -1,66 +1,56 @@
-import ./make-test-python.nix (
-  { lib, ... }:
-  {
-    name = "flannel";
-
-    meta = with lib.maintainers; {
-      maintainers = [ offline ];
-    };
-
-    nodes =
-      let
-        flannelConfig =
-          { pkgs, ... }:
-          {
-            services.flannel = {
-              enable = true;
-              backend = {
-                Type = "udp";
-                Port = 8285;
-              };
-              network = "10.1.0.0/16";
-              iface = "eth1";
-              etcd.endpoints = [ "http://etcd:2379" ];
-            };
-
-            networking.firewall.allowedUDPPorts = [ 8285 ];
+{ lib, ... }:
+{
+  name = "flannel";
+
+  meta.maintainers = with lib.maintainers; [ offline ];
+
+  nodes =
+    let
+      flannelConfig = {
+        services.flannel = {
+          enable = true;
+          backend = {
+            Type = "udp";
+            Port = 8285;
           };
-      in
-      {
-        etcd =
-          { ... }:
-          {
-            services = {
-              etcd = {
-                enable = true;
-                listenClientUrls = [ "http://0.0.0.0:2379" ]; # requires ip-address for binding
-                listenPeerUrls = [ "http://0.0.0.0:2380" ]; # requires ip-address for binding
-                advertiseClientUrls = [ "http://etcd:2379" ];
-                initialAdvertisePeerUrls = [ "http://etcd:2379" ];
-                initialCluster = [ "etcd=http://etcd:2379" ];
-              };
-            };
+          network = "10.1.0.0/16";
+          iface = "eth1";
+          etcd.endpoints = [ "http://etcd:2379" ];
+        };
 
-            networking.firewall.allowedTCPPorts = [ 2379 ];
-          };
-
-        node1 = flannelConfig;
-        node2 = flannelConfig;
+        networking.firewall.allowedUDPPorts = [ 8285 ];
+      };
+    in
+    {
+      etcd = {
+        services.etcd = {
+          enable = true;
+          listenClientUrls = [ "http://0.0.0.0:2379" ]; # requires ip-address for binding
+          listenPeerUrls = [ "http://0.0.0.0:2380" ]; # requires ip-address for binding
+          advertiseClientUrls = [ "http://etcd:2379" ];
+          initialAdvertisePeerUrls = [ "http://etcd:2379" ];
+          initialCluster = [ "etcd=http://etcd:2379" ];
+        };
+
+        networking.firewall.allowedTCPPorts = [ 2379 ];
       };
 
-    testScript = ''
-      start_all()
+      node1 = flannelConfig;
+      node2 = flannelConfig;
+    };
+
+  testScript = ''
+    start_all()
 
-      node1.wait_for_unit("flannel.service")
-      node2.wait_for_unit("flannel.service")
+    node1.wait_for_unit("flannel.service")
+    node2.wait_for_unit("flannel.service")
 
-      node1.wait_until_succeeds("ip l show dev flannel0")
-      ip1 = node1.succeed("ip -4 addr show flannel0 | grep -oP '(?<=inet).*(?=/)'")
-      node2.wait_until_succeeds("ip l show dev flannel0")
-      ip2 = node2.succeed("ip -4 addr show flannel0 | grep -oP '(?<=inet).*(?=/)'")
+    node1.wait_until_succeeds("ip l show dev flannel0")
+    ip1 = node1.succeed("ip -4 addr show flannel0 | grep -oP '(?<=inet).*(?=/)'")
+    node2.wait_until_succeeds("ip l show dev flannel0")
+    ip2 = node2.succeed("ip -4 addr show flannel0 | grep -oP '(?<=inet).*(?=/)'")
 
-      node1.wait_until_succeeds(f"ping -c 1 {ip2}")
-      node2.wait_until_succeeds(f"ping -c 1 {ip1}")
-    '';
-  }
-)
+    node1.wait_until_succeeds(f"ping -c 1 {ip2}")
+    node2.wait_until_succeeds(f"ping -c 1 {ip1}")
+  '';
+}
