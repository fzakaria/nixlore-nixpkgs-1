From: "Jack Rosenberg" <github@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/pangolin: init Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>
Date: Thu, 12 Jun 2025 13:36:14 +0000
Message-ID: <416148.patch.d3676c73e5b7@nixpkgs.nixlore.dev>
In-Reply-To: <416148@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148/commits/d3676c73e5b77dbb2eacf03b810f50efbe23b3a5
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                  |   1 +
 nixos/tests/pangolin.nix                   | 138 +++++++++++++++++++++
 pkgs/by-name/fo/fosrl-pangolin/package.nix |   6 +-
 3 files changed, 144 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/pangolin.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0415a43bcdfa..693a8efff969 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1142,6 +1142,7 @@ in
   pam-u2f = runTest ./pam/pam-u2f.nix;
   pam-ussh = runTest ./pam/pam-ussh.nix;
   pam-zfs-key = runTest ./pam/zfs-key.nix;
+  pangolin = runTest ./pangolin.nix;
   pantalaimon = runTest ./matrix/pantalaimon.nix;
   pantheon = runTest ./pantheon.nix;
   paperless = runTest ./paperless.nix;
diff --git a/nixos/tests/pangolin.nix b/nixos/tests/pangolin.nix
new file mode 100644
index 000000000000..696f3626cd4e
--- /dev/null
+++ b/nixos/tests/pangolin.nix
@@ -0,0 +1,138 @@
+{
+  lib,
+  pkgs,
+  ...
+}:
+let
+  # cant use .test, since that gets caught by traefik
+  domain = "nixos.eu";
+  secret = "1234567890";
+
+  dnsServerIP = nodes: nodes.dnsserver.networking.primaryIPAddress;
+
+in
+{
+  name = "pangolin";
+  meta.maintainers = with lib.maintainers; [
+    jackr
+    sigmasquadron
+  ];
+
+  # The full test is not yet implemented, but once upstream supports a way to
+  # configure Pangolin non-interactively, the full test will look like the following:
+  # - 'acme': ACME server to replace the real servers at Let's Encrypt.
+  # - 'dnsserver': The pebble challenge test server so we can use a private DNS
+  #                for everything here.
+  # - 'VPS': The Pangolin instance, running Gerbil, Traefik, and Badger as well.
+  # - 'privateHost': The private server running an HTTP server on its local
+  #                  network that will be tunnelled via Newt to the VPS.
+  # - 'client': An outside node that will test if the service hosted in
+  #             'privateHost' is publicly accessible.
+  # TODO: In the future, we should also have a machine to test the
+  #       functionality of Olm, as well as a split Pangolin/Gerbil
+  #       configuration once that is implemented into the module.
+  nodes = {
+    acme =
+      { nodes, ... }:
+      {
+        imports = [ ./common/acme/server ];
+        networking.nameservers = lib.mkForce [ (dnsServerIP nodes) ];
+      };
+
+    dnsserver =
+      { nodes, ... }:
+      {
+        networking = {
+          firewall.allowedTCPPorts = [
+            8055
+            53
+          ];
+          firewall.allowedUDPPorts = [ 53 ];
+
+          # nixos/lib/testing/network.nix will provide name resolution via /etc/hosts
+          # for all nodes based on their host names and domain
+          hostName = "dnsserver";
+          domain = "eu";
+        };
+        systemd.services.pebble-challtestsrv = {
+          description = "Pebble ACME challenge test server";
+          wantedBy = [ "network.target" ];
+          serviceConfig = {
+            ExecStart = "${lib.getExe' pkgs.pebble "pebble-challtestsrv"} -dns01 ':53' -defaultIPv6 '' -defaultIPv4 '${nodes.VPS.networking.primaryIPAddress}'";
+            # Required to bind on privileged ports.
+            AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+          };
+        };
+      };
+
+    VPS =
+      { nodes, ... }:
+      {
+        imports = [ ./common/acme/client ];
+        networking = {
+          inherit domain;
+          hosts.${nodes.VPS.networking.primaryIPAddress} = [
+            domain
+            "pangolin.${domain}"
+          ];
+          nameservers = lib.mkForce [ (dnsServerIP nodes) ];
+        };
+
+        environment = {
+          etc = {
+            "nixos/secrets/pangolin.env".text = ''
+              SERVER_SECRET=${secret}
+            '';
+          };
+        };
+
+        services = {
+          pangolin = {
+            enable = true;
+            baseDomain = domain;
+            letsEncryptEmail = "pangolin@${domain}";
+            openFirewall = true;
+            environmentFile = "/etc/nixos/secrets/pangolin.env";
+            settings = {
+              flags.enable_integration_api = true;
+            };
+          };
+          # set up local ca server, so we can get our certs signed without going on the internet
+          traefik.staticConfigOptions.certificatesResolvers.letsencrypt.acme.caServer =
+            lib.mkForce "https://${nodes.acme.test-support.acme.caDomain}/dir";
+        };
+      };
+
+  };
+  testScript = ''
+    ${(import ./acme/utils.nix).pythonUtils}
+
+    with subtest("start ACME and DNS server"):
+      acme.start()
+      wait_for_running(acme)
+      acme.wait_for_open_port(443)
+      dnsserver.start()
+      dnsserver.wait_for_open_port(53)
+
+    VPS.start()
+
+    with subtest("start Pangolin"):
+      VPS.wait_for_unit("pangolin.service")
+      VPS.wait_for_open_port(3000)
+      VPS.wait_for_open_port(3001)
+      VPS.wait_for_open_port(3002)
+      VPS.wait_for_open_port(3003)
+
+    with subtest("start Gerbil"):
+      VPS.wait_for_unit("gerbil.service")
+
+    with subtest("start Traefik"):
+      VPS.wait_for_unit("traefik.service")
+      VPS.wait_for_open_port(80)
+      VPS.wait_for_open_port(443)
+
+    with subtest("check traefik certs}"):
+      download_ca_certs(VPS, "acme.test")
+
+  '';
+}
diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
index bdc67f2c436b..897e0f1d1419 100644
--- a/pkgs/by-name/fo/fosrl-pangolin/package.nix
+++ b/pkgs/by-name/fo/fosrl-pangolin/package.nix
@@ -8,6 +8,7 @@
   inter,
   databaseType ? "sqlite",
   environmentVariables ? { },
+  nixosTests,
 }:
 
 assert lib.assertOneOf "databaseType" databaseType [
@@ -151,7 +152,10 @@ buildNpmPackage (finalAttrs: {
         }
       ];
 
-  passthru = { inherit databaseType; };
+  passthru = {
+    inherit databaseType;
+    tests = { inherit (nixosTests) pangolin; };
+  };
 
   meta = {
     description = "Tunneled reverse proxy server with identity and access control";
