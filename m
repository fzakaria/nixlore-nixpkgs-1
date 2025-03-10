From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/tests/snapcast: migrate to runTest
Date: Mon, 10 Mar 2025 19:34:54 +0000
Message-ID: <388795.patch.6919956d0860@nixpkgs.nixlore.dev>
In-Reply-To: <388795@nixpkgs.nixlore.dev>
References: <388795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388795/commits/6919956d08603f6eefcd816f9b3248f5b5bafe20
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #386873
---
 nixos/tests/all-tests.nix |   2 +-
 nixos/tests/snapcast.nix  | 157 +++++++++++++++++++-------------------
 2 files changed, 80 insertions(+), 79 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 6d4086f2b2ee..55603049d448 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1036,7 +1036,7 @@ in {
   slurm = handleTest ./slurm.nix {};
   snmpd = handleTest ./snmpd.nix {};
   smokeping = handleTest ./smokeping.nix {};
-  snapcast = handleTest ./snapcast.nix {};
+  snapcast = runTest ./snapcast.nix;
   snapper = handleTest ./snapper.nix {};
   snipe-it = runTest ./web-apps/snipe-it.nix;
   soapui = handleTest ./soapui.nix {};
diff --git a/nixos/tests/snapcast.nix b/nixos/tests/snapcast.nix
index 569a50ff39c1..2a3bf114ee70 100644
--- a/nixos/tests/snapcast.nix
+++ b/nixos/tests/snapcast.nix
@@ -1,93 +1,94 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
+{
+  pkgs,
+  ...
+}:
 
-  let
-    port = 10004;
-    tcpPort = 10005;
-    httpPort = 10080;
-    tcpStreamPort = 10006;
-    bufferSize = 742;
-  in
-  {
-    name = "snapcast";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ hexa ];
-    };
+let
+  port = 10004;
+  tcpPort = 10005;
+  httpPort = 10080;
+  tcpStreamPort = 10006;
+  bufferSize = 742;
+in
+{
+  name = "snapcast";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ hexa ];
+  };
 
-    nodes = {
-      server = {
-        services.snapserver = {
-          enable = true;
-          port = port;
-          tcp.port = tcpPort;
-          http.port = httpPort;
-          openFirewall = true;
-          buffer = bufferSize;
-          streams = {
-            mpd = {
-              type = "pipe";
-              location = "/run/snapserver/mpd";
-              query.mode = "create";
-            };
-            bluetooth = {
-              type = "pipe";
-              location = "/run/snapserver/bluetooth";
-            };
-            tcp = {
-              type = "tcp";
-              location = "127.0.0.1:${toString tcpStreamPort}";
-            };
-            meta = {
-              type = "meta";
-              location = "/mpd/bluetooth/tcp";
-            };
+  nodes = {
+    server = {
+      services.snapserver = {
+        enable = true;
+        port = port;
+        tcp.port = tcpPort;
+        http.port = httpPort;
+        openFirewall = true;
+        buffer = bufferSize;
+        streams = {
+          mpd = {
+            type = "pipe";
+            location = "/run/snapserver/mpd";
+            query.mode = "create";
+          };
+          bluetooth = {
+            type = "pipe";
+            location = "/run/snapserver/bluetooth";
+          };
+          tcp = {
+            type = "tcp";
+            location = "127.0.0.1:${toString tcpStreamPort}";
+          };
+          meta = {
+            type = "meta";
+            location = "/mpd/bluetooth/tcp";
           };
         };
-        environment.systemPackages = [ pkgs.snapcast ];
-      };
-      client = {
-        environment.systemPackages = [ pkgs.snapcast ];
       };
+      environment.systemPackages = [ pkgs.snapcast ];
+    };
+    client = {
+      environment.systemPackages = [ pkgs.snapcast ];
     };
+  };
 
-    testScript = ''
-      import json
+  testScript = ''
+    import json
 
-      get_rpc_version = {"id": "1", "jsonrpc": "2.0", "method": "Server.GetRPCVersion"}
+    get_rpc_version = {"id": "1", "jsonrpc": "2.0", "method": "Server.GetRPCVersion"}
 
-      start_all()
+    start_all()
 
-      server.wait_for_unit("snapserver.service")
-      server.wait_until_succeeds("ss -ntl | grep -q ${toString port}")
-      server.wait_until_succeeds("ss -ntl | grep -q ${toString tcpPort}")
-      server.wait_until_succeeds("ss -ntl | grep -q ${toString httpPort}")
-      server.wait_until_succeeds("ss -ntl | grep -q ${toString tcpStreamPort}")
+    server.wait_for_unit("snapserver.service")
+    server.wait_until_succeeds("ss -ntl | grep -q ${toString port}")
+    server.wait_until_succeeds("ss -ntl | grep -q ${toString tcpPort}")
+    server.wait_until_succeeds("ss -ntl | grep -q ${toString httpPort}")
+    server.wait_until_succeeds("ss -ntl | grep -q ${toString tcpStreamPort}")
 
-      with subtest("check that pipes are created"):
-          server.succeed("test -p /run/snapserver/mpd")
-          server.succeed("test -p /run/snapserver/bluetooth")
+    with subtest("check that pipes are created"):
+        server.succeed("test -p /run/snapserver/mpd")
+        server.succeed("test -p /run/snapserver/bluetooth")
 
-      with subtest("test tcp json-rpc"):
-          server.succeed(f"echo '{json.dumps(get_rpc_version)}' | nc -w 1 localhost ${toString tcpPort}")
+    with subtest("test tcp json-rpc"):
+        server.succeed(f"echo '{json.dumps(get_rpc_version)}' | nc -w 1 localhost ${toString tcpPort}")
 
-      with subtest("test http json-rpc"):
-          server.succeed(
-              "curl --fail http://localhost:${toString httpPort}/jsonrpc -d '{json.dumps(get_rpc_version)}'"
-          )
+    with subtest("test http json-rpc"):
+        server.succeed(
+            "curl --fail http://localhost:${toString httpPort}/jsonrpc -d '{json.dumps(get_rpc_version)}'"
+        )
 
-      with subtest("test a ipv6 connection"):
-          server.execute("systemd-run --unit=snapcast-local-client snapclient -h ::1 -p ${toString port}")
-          server.wait_until_succeeds(
-              "journalctl -o cat -u snapserver.service | grep -q 'Hello from'"
-          )
-          server.wait_until_succeeds("journalctl -o cat -u snapcast-local-client | grep -q 'buffer: ${toString bufferSize}'")
+    with subtest("test a ipv6 connection"):
+        server.execute("systemd-run --unit=snapcast-local-client snapclient -h ::1 -p ${toString port}")
+        server.wait_until_succeeds(
+            "journalctl -o cat -u snapserver.service | grep -q 'Hello from'"
+        )
+        server.wait_until_succeeds("journalctl -o cat -u snapcast-local-client | grep -q 'buffer: ${toString bufferSize}'")
 
-      with subtest("test a connection"):
-          client.execute("systemd-run --unit=snapcast-client snapclient -h server -p ${toString port}")
-          server.wait_until_succeeds(
-              "journalctl -o cat -u snapserver.service | grep -q 'Hello from'"
-          )
-          client.wait_until_succeeds("journalctl -o cat -u snapcast-client | grep -q 'buffer: ${toString bufferSize}'")
-    '';
-  }
-)
+    with subtest("test a connection"):
+        client.execute("systemd-run --unit=snapcast-client snapclient -h server -p ${toString port}")
+        server.wait_until_succeeds(
+            "journalctl -o cat -u snapserver.service | grep -q 'Hello from'"
+        )
+        client.wait_until_succeeds("journalctl -o cat -u snapcast-client | grep -q 'buffer: ${toString bufferSize}'")
+  '';
+}
