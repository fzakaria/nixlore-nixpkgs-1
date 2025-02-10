From: "Leon Schuermann" <leon@is.currently.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/systemd-resolved: test resolving A and AAAA of own FQDN
Date: Mon, 10 Feb 2025 20:32:57 +0000
Message-ID: <380987.patch.4c4658b65466@nixpkgs.nixlore.dev>
In-Reply-To: <380987@nixpkgs.nixlore.dev>
References: <380987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380987/commits/4c4658b65466d87a3bd3dab21a3524b7e4474d81
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a test that ensures that hosts can resolve their own v4 and
v6 addresses as encoded in A and AAAA records of their upstream DNS
server or resolver respectively.

This test fails on this commit with a regular NixOS install, which
contains an `/etc/hosts` mapping for FQDN to 127.0.0.2, but no such
mapping for an IPv6 loopback IP (as there are no multiple loopback v6
IPs, and each address must only be listed once [1]). While for NixOS
test configurations this test passes, this is only because the test
networking module adds additional entries to `networking.extraHosts`
which are not present in a regular NixOS configuration.

[1]: https://github.com/NixOS/nixpkgs/pull/362132
---
 nixos/tests/systemd-resolved.nix | 38 +++++++++++++++++++++++++++-----
 1 file changed, 32 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/systemd-resolved.nix b/nixos/tests/systemd-resolved.nix
index 6256b7f2e675..b927b0a620a6 100644
--- a/nixos/tests/systemd-resolved.nix
+++ b/nixos/tests/systemd-resolved.nix
@@ -5,12 +5,19 @@ import ./make-test-python.nix (
     meta.maintainers = [ lib.maintainers.elvishjerricco ];
 
     nodes.server =
-      { lib, config, ... }:
+      {
+        lib,
+        config,
+        nodes,
+        ...
+      }:
       let
         exampleZone = pkgs.writeTextDir "example.com.zone" ''
           @ SOA ns.example.com. noc.example.com. 2019031301 86400 7200 3600000 172800
           @       A       ${(lib.head config.networking.interfaces.eth1.ipv4.addresses).address}
           @       AAAA    ${(lib.head config.networking.interfaces.eth1.ipv6.addresses).address}
+          client  A       ${(lib.head nodes.client.networking.interfaces.eth1.ipv4.addresses).address}
+          client  AAAA    ${(lib.head nodes.client.networking.interfaces.eth1.ipv6.addresses).address}
         '';
       in
       {
@@ -38,11 +45,20 @@ import ./make-test-python.nix (
       };
 
     nodes.client =
-      { nodes, ... }:
+      { lib, nodes, ... }:
       let
         inherit (lib.head nodes.server.networking.interfaces.eth1.ipv4.addresses) address;
       in
       {
+        networking.hostName = "client";
+        networking.domain = "example.com";
+
+        # The NixOS testing framework automatically generates host entries for
+        # the `hostName` and FQDN settings pointing to the nodes' primary
+        # IP. Instead, we want to test how a real, unmodified NixOS system will
+        # behave. Override the `extraHosts` setting accordingly:
+        networking.extraHosts = lib.mkForce "";
+
         networking.nameservers = [ address ];
         networking.interfaces.eth1.ipv6.addresses = lib.mkForce [
           {
@@ -68,8 +84,10 @@ import ./make-test-python.nix (
     testScript =
       { nodes, ... }:
       let
-        address4 = (lib.head nodes.server.networking.interfaces.eth1.ipv4.addresses).address;
-        address6 = (lib.head nodes.server.networking.interfaces.eth1.ipv6.addresses).address;
+        serverAddress4 = (lib.head nodes.server.networking.interfaces.eth1.ipv4.addresses).address;
+        serverAddress6 = (lib.head nodes.server.networking.interfaces.eth1.ipv6.addresses).address;
+        clientAddress4 = (lib.head nodes.client.networking.interfaces.eth1.ipv4.addresses).address;
+        clientAddress6 = (lib.head nodes.client.networking.interfaces.eth1.ipv6.addresses).address;
       in
       ''
         start_all()
@@ -77,11 +95,19 @@ import ./make-test-python.nix (
 
         def test_client():
             query = client.succeed("resolvectl query example.com")
-            assert "${address4}" in query
-            assert "${address6}" in query
+            assert "${serverAddress4}" in query
+            assert "${serverAddress6}" in query
             client.succeed("ping -4 -c 1 example.com")
             client.succeed("ping -6 -c 1 example.com")
 
+            # Ensure that the client can resolve its own FQDN and retreive both
+            # A and AAAA records:
+            query = client.succeed("resolvectl query client.example.com")
+            assert "${clientAddress4}" in query
+            assert "${clientAddress6}" in query
+            client.succeed("ping -4 -c 1 client.example.com")
+            client.succeed("ping -6 -c 1 client.example.com")
+
         client.wait_for_unit("initrd.target")
         test_client()
         client.switch_root()
