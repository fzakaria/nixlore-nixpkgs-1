From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.magic-wormhole-mailbox-server: migrate to runTest
Date: Tue, 01 Apr 2025 12:11:02 +0000
Message-ID: <395158.patch.cfb9ae236b12@nixpkgs.nixlore.dev>
In-Reply-To: <395158@nixpkgs.nixlore.dev>
References: <395158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395158/commits/cfb9ae236b12e59e3a9ce258e6e4f165efe41a02
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

part of #386873
---
 nixos/tests/all-tests.nix                     |  2 +-
 nixos/tests/magic-wormhole-mailbox-server.nix | 74 +++++++++----------
 2 files changed, 34 insertions(+), 42 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2623f7cb2409..de00b68f3b87 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -676,7 +676,7 @@ in {
   ly = handleTest ./ly.nix {};
   maddy = discoverTests (import ./maddy { inherit handleTest; });
   maestral = handleTest ./maestral.nix {};
-  magic-wormhole-mailbox-server = handleTest ./magic-wormhole-mailbox-server.nix {};
+  magic-wormhole-mailbox-server = runTest ./magic-wormhole-mailbox-server.nix;
   magnetico = handleTest ./magnetico.nix {};
   mailcatcher = runTest ./mailcatcher.nix;
   mailhog = handleTest ./mailhog.nix {};
diff --git a/nixos/tests/magic-wormhole-mailbox-server.nix b/nixos/tests/magic-wormhole-mailbox-server.nix
index c6979db791f2..baf6d54564fb 100644
--- a/nixos/tests/magic-wormhole-mailbox-server.nix
+++ b/nixos/tests/magic-wormhole-mailbox-server.nix
@@ -1,47 +1,39 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
-  {
-    name = "magic-wormhole-mailbox-server";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ mmahut ];
-    };
-
-    nodes = {
-      server =
-        { ... }:
-        {
-          networking.firewall.allowedTCPPorts = [ 4000 ];
-          services.magic-wormhole-mailbox-server.enable = true;
-        };
-
-      client_alice =
-        { ... }:
-        {
-          networking.firewall.enable = false;
-          environment.systemPackages = [ pkgs.magic-wormhole ];
-        };
+{ lib, ... }:
+{
+  name = "magic-wormhole-mailbox-server";
+  meta.maintainers = [ lib.maintainers.mmahut ];
 
-      client_bob =
-        { ... }:
-        {
-          environment.systemPackages = [ pkgs.magic-wormhole ];
-        };
+  nodes = {
+    server = {
+      networking.firewall.allowedTCPPorts = [ 4000 ];
+      services.magic-wormhole-mailbox-server.enable = true;
     };
+    client_alice =
+      { pkgs, ... }:
+      {
+        networking.firewall.enable = false;
+        environment.systemPackages = [ pkgs.magic-wormhole ];
+      };
+    client_bob =
+      { pkgs, ... }:
+      {
+        environment.systemPackages = [ pkgs.magic-wormhole ];
+      };
+  };
 
-    testScript = ''
-      start_all()
+  testScript = ''
+    start_all()
 
-      # Start the wormhole relay server
-      server.wait_for_unit("magic-wormhole-mailbox-server.service")
-      server.wait_for_open_port(4000)
+    # Start the wormhole relay server
+    server.wait_for_unit("magic-wormhole-mailbox-server.service")
+    server.wait_for_open_port(4000)
 
-      # Create a secret file and send it to Bob
-      client_alice.succeed("echo mysecret > secretfile")
-      client_alice.succeed("wormhole --relay-url=ws://server:4000/v1 send -0 secretfile >&2 &")
+    # Create a secret file and send it to Bob
+    client_alice.succeed("echo mysecret > secretfile")
+    client_alice.succeed("wormhole --relay-url=ws://server:4000/v1 send -0 secretfile >&2 &")
 
-      # Retrieve a secret file from Alice and check its content
-      client_bob.succeed("wormhole --relay-url=ws://server:4000/v1 receive -0 --accept-file")
-      client_bob.succeed("grep mysecret secretfile")
-    '';
-  }
-)
+    # Retrieve a secret file from Alice and check its content
+    client_bob.succeed("wormhole --relay-url=ws://server:4000/v1 receive -0 --accept-file")
+    client_bob.succeed("grep mysecret secretfile")
+  '';
+}
