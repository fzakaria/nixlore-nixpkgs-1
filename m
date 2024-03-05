From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.bittorrent: Format
Date: Tue, 05 Mar 2024 19:01:04 +0000
Message-ID: <293562.patch.60ed2a00ed8b@nixpkgs.nixlore.dev>
In-Reply-To: <293562@nixpkgs.nixlore.dev>
References: <293562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293562/commits/60ed2a00ed8b5fbe0ba8c5bde3189bee1fb8315a
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/bittorrent.nix | 336 ++++++++++++++++++++-----------------
 1 file changed, 186 insertions(+), 150 deletions(-)

diff --git a/nixos/tests/bittorrent.nix b/nixos/tests/bittorrent.nix
index 72e7e5152c06..83d9168a6fa5 100644
--- a/nixos/tests/bittorrent.nix
+++ b/nixos/tests/bittorrent.nix
@@ -6,163 +6,199 @@
 # which only works if the first client successfully uses the UPnP-IGD
 # protocol to poke a hole in the NAT.
 
-import ./make-test-python.nix ({ pkgs, ... }:
-
-let
-
-  # Some random file to serve.
-  file = pkgs.hello.src;
-
-  internalRouterAddress = "192.168.3.1";
-  internalClient1Address = "192.168.3.2";
-  externalRouterAddress = "80.100.100.1";
-  externalClient2Address = "80.100.100.2";
-  externalTrackerAddress = "80.100.100.3";
-
-  download-dir = "/var/lib/transmission/Downloads";
-  transmissionConfig = { pkgs, ... }: {
-    environment.systemPackages = [ pkgs.transmission_3 ];
-    services.transmission = {
-      enable = true;
-      settings = {
-        dht-enabled = false;
-        message-level = 2;
-        inherit download-dir;
-      };
-    };
-  };
-in
-
-{
-  name = "bittorrent";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ domenkozar rob bobvanderlinden ];
-  };
-
-  nodes = {
-    tracker = { pkgs, ... }: {
-      imports = [ transmissionConfig ];
-
-      virtualisation.vlans = [ 1 ];
-      networking.firewall.enable = false;
-      networking.interfaces.eth1.ipv4.addresses = [
-        { address = externalTrackerAddress; prefixLength = 24; }
-      ];
-
-      # We need Apache on the tracker to serve the torrents.
-      services.httpd = {
-        enable = true;
-        virtualHosts = {
-          "torrentserver.org" = {
-            adminAddr = "foo@example.org";
-            documentRoot = "/tmp";
+import ./make-test-python.nix (
+  { pkgs, ... }:
+
+  let
+
+    # Some random file to serve.
+    file = pkgs.hello.src;
+
+    internalRouterAddress = "192.168.3.1";
+    internalClient1Address = "192.168.3.2";
+    externalRouterAddress = "80.100.100.1";
+    externalClient2Address = "80.100.100.2";
+    externalTrackerAddress = "80.100.100.3";
+
+    download-dir = "/var/lib/transmission/Downloads";
+    transmissionConfig =
+      { pkgs, ... }:
+      {
+        environment.systemPackages = [ pkgs.transmission_3 ];
+        services.transmission = {
+          enable = true;
+          settings = {
+            dht-enabled = false;
+            message-level = 2;
+            inherit download-dir;
           };
         };
       };
-      services.opentracker.enable = true;
-    };
-
-    router = { pkgs, nodes, ... }: {
-      virtualisation.vlans = [ 1 2 ];
-      networking.nat.enable = true;
-      networking.nat.internalInterfaces = [ "eth2" ];
-      networking.nat.externalInterface = "eth1";
-      networking.firewall.enable = true;
-      networking.firewall.trustedInterfaces = [ "eth2" ];
-      networking.interfaces.eth0.ipv4.addresses = [];
-      networking.interfaces.eth1.ipv4.addresses = [
-        { address = externalRouterAddress; prefixLength = 24; }
-      ];
-      networking.interfaces.eth2.ipv4.addresses = [
-        { address = internalRouterAddress; prefixLength = 24; }
+  in
+
+  {
+    name = "bittorrent";
+    meta = with pkgs.lib.maintainers; {
+      maintainers = [
+        domenkozar
+        rob
+        bobvanderlinden
       ];
-      services.miniupnpd = {
-        enable = true;
-        externalInterface = "eth1";
-        internalIPs = [ "eth2" ];
-        appendConfig = ''
-          ext_ip=${externalRouterAddress}
-        '';
-      };
     };
 
-    client1 = { pkgs, nodes, ... }: {
-      imports = [ transmissionConfig ];
-      environment.systemPackages = [ pkgs.miniupnpc ];
+    nodes = {
+      tracker =
+        { pkgs, ... }:
+        {
+          imports = [ transmissionConfig ];
+
+          virtualisation.vlans = [ 1 ];
+          networking.firewall.enable = false;
+          networking.interfaces.eth1.ipv4.addresses = [
+            {
+              address = externalTrackerAddress;
+              prefixLength = 24;
+            }
+          ];
+
+          # We need Apache on the tracker to serve the torrents.
+          services.httpd = {
+            enable = true;
+            virtualHosts = {
+              "torrentserver.org" = {
+                adminAddr = "foo@example.org";
+                documentRoot = "/tmp";
+              };
+            };
+          };
+          services.opentracker.enable = true;
+        };
 
-      virtualisation.vlans = [ 2 ];
-      networking.interfaces.eth0.ipv4.addresses = [];
-      networking.interfaces.eth1.ipv4.addresses = [
-        { address = internalClient1Address; prefixLength = 24; }
-      ];
-      networking.defaultGateway = internalRouterAddress;
-      networking.firewall.enable = false;
-    };
+      router =
+        { pkgs, nodes, ... }:
+        {
+          virtualisation.vlans = [
+            1
+            2
+          ];
+          networking.nat.enable = true;
+          networking.nat.internalInterfaces = [ "eth2" ];
+          networking.nat.externalInterface = "eth1";
+          networking.firewall.enable = true;
+          networking.firewall.trustedInterfaces = [ "eth2" ];
+          networking.interfaces.eth0.ipv4.addresses = [ ];
+          networking.interfaces.eth1.ipv4.addresses = [
+            {
+              address = externalRouterAddress;
+              prefixLength = 24;
+            }
+          ];
+          networking.interfaces.eth2.ipv4.addresses = [
+            {
+              address = internalRouterAddress;
+              prefixLength = 24;
+            }
+          ];
+          services.miniupnpd = {
+            enable = true;
+            externalInterface = "eth1";
+            internalIPs = [ "eth2" ];
+            appendConfig = ''
+              ext_ip=${externalRouterAddress}
+            '';
+          };
+        };
 
-    client2 = { pkgs, ... }: {
-      imports = [ transmissionConfig ];
+      client1 =
+        { pkgs, nodes, ... }:
+        {
+          imports = [ transmissionConfig ];
+          environment.systemPackages = [ pkgs.miniupnpc ];
+
+          virtualisation.vlans = [ 2 ];
+          networking.interfaces.eth0.ipv4.addresses = [ ];
+          networking.interfaces.eth1.ipv4.addresses = [
+            {
+              address = internalClient1Address;
+              prefixLength = 24;
+            }
+          ];
+          networking.defaultGateway = internalRouterAddress;
+          networking.firewall.enable = false;
+        };
 
-      virtualisation.vlans = [ 1 ];
-      networking.interfaces.eth0.ipv4.addresses = [];
-      networking.interfaces.eth1.ipv4.addresses = [
-        { address = externalClient2Address; prefixLength = 24; }
-      ];
-      networking.firewall.enable = false;
+      client2 =
+        { pkgs, ... }:
+        {
+          imports = [ transmissionConfig ];
+
+          virtualisation.vlans = [ 1 ];
+          networking.interfaces.eth0.ipv4.addresses = [ ];
+          networking.interfaces.eth1.ipv4.addresses = [
+            {
+              address = externalClient2Address;
+              prefixLength = 24;
+            }
+          ];
+          networking.firewall.enable = false;
+        };
     };
-  };
-
-  testScript = { nodes, ... }: ''
-      start_all()
-
-      # Wait for network and miniupnpd.
-      router.systemctl("start network-online.target")
-      router.wait_for_unit("network-online.target")
-      router.wait_for_unit("miniupnpd")
-
-      # Create the torrent.
-      tracker.succeed("mkdir ${download-dir}/data")
-      tracker.succeed(
-          "cp ${file} ${download-dir}/data/test.tar.bz2"
-      )
-      tracker.succeed(
-          "transmission-create ${download-dir}/data/test.tar.bz2 --private --tracker http://${externalTrackerAddress}:6969/announce --outfile /tmp/test.torrent"
-      )
-      tracker.succeed("chmod 644 /tmp/test.torrent")
-
-      # Start the tracker.  !!! use a less crappy tracker
-      tracker.systemctl("start network-online.target")
-      tracker.wait_for_unit("network-online.target")
-      tracker.wait_for_unit("opentracker.service")
-      tracker.wait_for_open_port(6969)
-
-      # Start the initial seeder.
-      tracker.succeed(
-          "transmission-remote --add /tmp/test.torrent --no-portmap --no-dht --download-dir ${download-dir}/data"
-      )
-
-      # Now we should be able to download from the client behind the NAT.
-      tracker.wait_for_unit("httpd")
-      client1.systemctl("start network-online.target")
-      client1.wait_for_unit("network-online.target")
-      client1.succeed("transmission-remote --add http://${externalTrackerAddress}/test.torrent >&2 &")
-      client1.wait_for_file("${download-dir}/test.tar.bz2")
-      client1.succeed(
-          "cmp ${download-dir}/test.tar.bz2 ${file}"
-      )
-
-      # Bring down the initial seeder.
-      tracker.stop_job("transmission")
-
-      # Now download from the second client.  This can only succeed if
-      # the first client created a NAT hole in the router.
-      client2.systemctl("start network-online.target")
-      client2.wait_for_unit("network-online.target")
-      client2.succeed(
-          "transmission-remote --add http://${externalTrackerAddress}/test.torrent --no-portmap --no-dht >&2 &"
-      )
-      client2.wait_for_file("${download-dir}/test.tar.bz2")
-      client2.succeed(
-          "cmp ${download-dir}/test.tar.bz2 ${file}"
-      )
-    '';
-})
+
+    testScript =
+      { nodes, ... }:
+      ''
+        start_all()
+
+        # Wait for network and miniupnpd.
+        router.systemctl("start network-online.target")
+        router.wait_for_unit("network-online.target")
+        router.wait_for_unit("miniupnpd")
+
+        # Create the torrent.
+        tracker.succeed("mkdir ${download-dir}/data")
+        tracker.succeed(
+            "cp ${file} ${download-dir}/data/test.tar.bz2"
+        )
+        tracker.succeed(
+            "transmission-create ${download-dir}/data/test.tar.bz2 --private --tracker http://${externalTrackerAddress}:6969/announce --outfile /tmp/test.torrent"
+        )
+        tracker.succeed("chmod 644 /tmp/test.torrent")
+
+        # Start the tracker.  !!! use a less crappy tracker
+        tracker.systemctl("start network-online.target")
+        tracker.wait_for_unit("network-online.target")
+        tracker.wait_for_unit("opentracker.service")
+        tracker.wait_for_open_port(6969)
+
+        # Start the initial seeder.
+        tracker.succeed(
+            "transmission-remote --add /tmp/test.torrent --no-portmap --no-dht --download-dir ${download-dir}/data"
+        )
+
+        # Now we should be able to download from the client behind the NAT.
+        tracker.wait_for_unit("httpd")
+        client1.systemctl("start network-online.target")
+        client1.wait_for_unit("network-online.target")
+        client1.succeed("transmission-remote --add http://${externalTrackerAddress}/test.torrent >&2 &")
+        client1.wait_for_file("${download-dir}/test.tar.bz2")
+        client1.succeed(
+            "cmp ${download-dir}/test.tar.bz2 ${file}"
+        )
+
+        # Bring down the initial seeder.
+        tracker.stop_job("transmission")
+
+        # Now download from the second client.  This can only succeed if
+        # the first client created a NAT hole in the router.
+        client2.systemctl("start network-online.target")
+        client2.wait_for_unit("network-online.target")
+        client2.succeed(
+            "transmission-remote --add http://${externalTrackerAddress}/test.torrent --no-portmap --no-dht >&2 &"
+        )
+        client2.wait_for_file("${download-dir}/test.tar.bz2")
+        client2.succeed(
+            "cmp ${download-dir}/test.tar.bz2 ${file}"
+        )
+      '';
+  }
+)
