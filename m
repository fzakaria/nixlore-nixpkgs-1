From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/26] nixosTests.zookeeper: migrate to runTest
Date: Fri, 14 Mar 2025 22:39:38 +0000
Message-ID: <389964.patch.1c825e3db490@nixpkgs.nixlore.dev>
In-Reply-To: <389964@nixpkgs.nixlore.dev>
References: <389964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389964/commits/1c825e3db490e1ed1eb2d921e51f4025173ae05a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part Of #386873
---
 nixos/tests/all-tests.nix |   2 +-
 nixos/tests/zookeeper.nix | 104 +++++++++++++++++++-------------------
 2 files changed, 52 insertions(+), 54 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7585bbcc90ee..99e80f0ec537 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1316,7 +1316,7 @@ in {
   };
   zipline = handleTest ./zipline.nix {};
   zoneminder = handleTest ./zoneminder.nix {};
-  zookeeper = handleTest ./zookeeper.nix {};
+  zookeeper = runTest ./zookeeper.nix;
   zram-generator = runTest ./zram-generator.nix;
   zrepl = runTest ./zrepl.nix;
   zsh-history = runTest ./zsh-history.nix;
diff --git a/nixos/tests/zookeeper.nix b/nixos/tests/zookeeper.nix
index 8442f021e051..b1fc0d3a8604 100644
--- a/nixos/tests/zookeeper.nix
+++ b/nixos/tests/zookeeper.nix
@@ -1,54 +1,52 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
-  let
-
-    perlEnv = pkgs.perl.withPackages (p: [ p.NetZooKeeper ]);
-
-  in
-  {
-    name = "zookeeper";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [
-        nequissimus
-        ztzg
-      ];
-    };
-
-    nodes = {
-      server =
-        { ... }:
-        {
-          services.zookeeper = {
-            enable = true;
-          };
-
-          networking.firewall.allowedTCPPorts = [ 2181 ];
+{ pkgs, ... }:
+let
+
+  perlEnv = pkgs.perl.withPackages (p: [ p.NetZooKeeper ]);
+
+in
+{
+  name = "zookeeper";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [
+      nequissimus
+      ztzg
+    ];
+  };
+
+  nodes = {
+    server =
+      { ... }:
+      {
+        services.zookeeper = {
+          enable = true;
         };
-    };
-
-    testScript = ''
-      start_all()
-
-      server.wait_for_unit("zookeeper")
-      server.wait_for_unit("network.target")
-      server.wait_for_open_port(2181)
-
-      server.wait_until_succeeds(
-          "${pkgs.zookeeper}/bin/zkCli.sh -server localhost:2181 create /foo bar"
-      )
-      server.wait_until_succeeds(
-          "${pkgs.zookeeper}/bin/zkCli.sh -server localhost:2181 set /foo hello"
-      )
-      server.wait_until_succeeds(
-          "${pkgs.zookeeper}/bin/zkCli.sh -server localhost:2181 get /foo | grep hello"
-      )
-
-      server.wait_until_succeeds(
-          "${perlEnv}/bin/perl -E 'use Net::ZooKeeper qw(:acls); $z=Net::ZooKeeper->new(q(localhost:2181)); $z->create(qw(/perl foo acl), ZOO_OPEN_ACL_UNSAFE) || die $z->get_error()'"
-      )
-      server.wait_until_succeeds(
-          "${perlEnv}/bin/perl -E 'use Net::ZooKeeper qw(:acls); $z=Net::ZooKeeper->new(q(localhost:2181)); $z->get(qw(/perl)) eq qw(foo) || die $z->get_error()'"
-      )
-    '';
-  }
-)
+
+        networking.firewall.allowedTCPPorts = [ 2181 ];
+      };
+  };
+
+  testScript = ''
+    start_all()
+
+    server.wait_for_unit("zookeeper")
+    server.wait_for_unit("network.target")
+    server.wait_for_open_port(2181)
+
+    server.wait_until_succeeds(
+        "${pkgs.zookeeper}/bin/zkCli.sh -server localhost:2181 create /foo bar"
+    )
+    server.wait_until_succeeds(
+        "${pkgs.zookeeper}/bin/zkCli.sh -server localhost:2181 set /foo hello"
+    )
+    server.wait_until_succeeds(
+        "${pkgs.zookeeper}/bin/zkCli.sh -server localhost:2181 get /foo | grep hello"
+    )
+
+    server.wait_until_succeeds(
+        "${perlEnv}/bin/perl -E 'use Net::ZooKeeper qw(:acls); $z=Net::ZooKeeper->new(q(localhost:2181)); $z->create(qw(/perl foo acl), ZOO_OPEN_ACL_UNSAFE) || die $z->get_error()'"
+    )
+    server.wait_until_succeeds(
+        "${perlEnv}/bin/perl -E 'use Net::ZooKeeper qw(:acls); $z=Net::ZooKeeper->new(q(localhost:2181)); $z->get(qw(/perl)) eq qw(foo) || die $z->get_error()'"
+    )
+  '';
+}
