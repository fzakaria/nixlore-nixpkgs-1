From: =?utf-8?q?Joshua_Kobsch=C3=A4tzki?= <kobschaetzki@zib.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squid: add test
Date: Mon, 27 Jan 2025 11:13:08 +0000
Message-ID: <377284.patch.433006b86337@nixpkgs.nixlore.dev>
In-Reply-To: <377284@nixpkgs.nixlore.dev>
References: <377284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377284/commits/433006b863378c1c67d6a76951f4c5c3c840369e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix         |   1 +
 nixos/tests/squid.nix             | 165 ++++++++++++++++++++++++++++++
 pkgs/by-name/sq/squid/package.nix |   3 +
 3 files changed, 169 insertions(+)
 create mode 100644 nixos/tests/squid.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 93115adf7efe..5d9f6d43aad2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -974,6 +974,7 @@ in {
   spark = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./spark {};
   spiped = runTest ./spiped.nix;
   sqlite3-to-mysql = handleTest ./sqlite3-to-mysql.nix {};
+  squid = handleTest ./squid.nix {};
   sslh = handleTest ./sslh.nix {};
   ssh-agent-auth = handleTest ./ssh-agent-auth.nix {};
   ssh-audit = handleTest ./ssh-audit.nix {};
diff --git a/nixos/tests/squid.nix b/nixos/tests/squid.nix
new file mode 100644
index 000000000000..7b38e5c75b10
--- /dev/null
+++ b/nixos/tests/squid.nix
@@ -0,0 +1,165 @@
+# This is a distributed test of the Squid as a forward proxy
+# - "external" -- i.e. the internet, where the proxy and server communicate
+# - "internal" -- i.e. an office LAN, where the client and proxy communicat
+
+import ./make-test-python.nix (
+  {
+    pkgs,
+    lib,
+    ...
+  }:
+  # VLANS:
+  # 1 -- simulates the internal network
+  # 2 -- simulates the external network
+  let
+    commonConfig = {
+      # Disable eth0 autoconfiguration
+      networking.useDHCP = false;
+
+      environment.systemPackages = [
+        (pkgs.writeScriptBin "check-connection" ''
+          #!/usr/bin/env bash
+
+          set -e
+
+          if [[ "$2" == "" || "$1" == "--help" || "$1" == "-h" ]];
+          then
+              echo "check-connection <target-address> <[expect-success|expect-failure]>"
+              exit 1
+          fi
+
+          ADDRESS="$1"
+
+          function test_icmp() { timeout 3 ping -c 1 "$ADDRESS"; }
+
+          if [[ "$2" == "expect-success" ]];
+          then
+              test_icmp
+          else
+              ! test_icmp
+          fi
+        '')
+      ];
+    };
+  in
+  {
+    name = "squid";
+    meta = with pkgs.lib.maintainers; {
+      maintainers = [ cobalt ];
+    };
+
+    nodes = {
+      client =
+        { ... }:
+        lib.mkMerge [
+          commonConfig
+          {
+            virtualisation.vlans = [ 1 ];
+            networking.firewall.enable = true;
+          }
+        ];
+
+      proxy =
+        { config, nodes, ... }:
+        let
+          clientIp = (pkgs.lib.head nodes.client.networking.interfaces.eth1.ipv4.addresses).address;
+          serverIp = (pkgs.lib.head nodes.server.networking.interfaces.eth1.ipv4.addresses).address;
+        in
+        lib.mkMerge [
+          commonConfig
+          {
+            virtualisation.vlans = [
+              1
+              2
+            ];
+            networking.firewall.enable = true;
+            networking.firewall.allowedTCPPorts = [ config.services.squid.proxyPort ];
+
+            nixpkgs.config.permittedInsecurePackages = [
+              "squid-6.12"
+            ];
+
+            services.squid = {
+              enable = true;
+
+              extraConfig = ''
+                acl client src ${clientIp}
+                acl server dst ${serverIp}
+                http_access allow client server
+              '';
+            };
+          }
+        ];
+
+      server =
+        { ... }:
+        lib.mkMerge [
+          commonConfig
+          {
+            virtualisation.vlans = [ 2 ];
+            networking.firewall.enable = true;
+            networking.firewall.allowedTCPPorts = [ 80 ];
+
+            services.nginx = {
+              enable = true;
+
+              virtualHosts."server" = {
+                root = "/etc";
+                locations."/".index = "hostname";
+                listen = [
+                  {
+                    addr = "0.0.0.0";
+                    port = 80;
+                  }
+                ];
+              };
+            };
+          }
+        ];
+    };
+
+    testScript =
+      { nodes, ... }:
+      let
+        clientIp = (pkgs.lib.head nodes.client.networking.interfaces.eth1.ipv4.addresses).address;
+        serverIp = (pkgs.lib.head nodes.server.networking.interfaces.eth1.ipv4.addresses).address;
+        proxyExternalIp = (pkgs.lib.head nodes.proxy.networking.interfaces.eth2.ipv4.addresses).address;
+        proxyInternalIp = (pkgs.lib.head nodes.proxy.networking.interfaces.eth1.ipv4.addresses).address;
+      in
+      ''
+        client.start()
+        proxy.start()
+        server.start()
+
+        proxy.wait_for_unit("network.target")
+        proxy.wait_for_unit("squid.service")
+        client.wait_for_unit("network.target")
+        server.wait_for_unit("network.target")
+        server.wait_for_unit("nginx.service")
+
+        # Topology checks.
+        with subtest("proxy connectivity"):
+            ## The proxy should have direct access to the server and client
+            proxy.succeed("check-connection ${serverIp} expect-success")
+            proxy.succeed("check-connection ${clientIp} expect-success")
+
+        with subtest("server connectivity"):
+            ## The server should have direct access to the proxy
+            server.succeed("check-connection ${proxyExternalIp} expect-success")
+            ## ... and not have access to the client
+            server.succeed("check-connection ${clientIp} expect-failure")
+
+        with subtest("client connectivity"):
+            # The client should be also able to connect to the proxy
+            client.succeed("check-connection ${proxyInternalIp} expect-success")
+            # but not the client to the server
+            client.succeed("check-connection ${serverIp} expect-failure")
+
+        with subtest("HTTP"):
+            # the client cannot reach the server directly over HTTP
+            client.fail('[[ `timeout 3 curl http://${serverIp}` ]]')
+            # ... but can with the proxy
+            client.succeed('[[ `timeout 3 curl --proxy http://${proxyInternalIp}:3128 http://${serverIp}` == "server" ]]')
+      '';
+  }
+)
diff --git a/pkgs/by-name/sq/squid/package.nix b/pkgs/by-name/sq/squid/package.nix
index 73322d9a5797..3211758710e7 100644
--- a/pkgs/by-name/sq/squid/package.nix
+++ b/pkgs/by-name/sq/squid/package.nix
@@ -16,6 +16,7 @@
   cppunit,
   esi ? false,
   ipv6 ? true,
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -80,6 +81,8 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
+  passthru.tests.squid = nixosTests.squid;
+
   meta = with lib; {
     description = "Caching proxy for the Web supporting HTTP, HTTPS, FTP, and more";
     homepage = "http://www.squid-cache.org";
