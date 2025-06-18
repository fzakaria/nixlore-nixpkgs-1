From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/bird: migrate to runTest and test both bird2 and bird3
Date: Wed, 18 Jun 2025 14:22:42 +0000
Message-ID: <417864.patch.5ba14682aea8@nixpkgs.nixlore.dev>
In-Reply-To: <417864@nixpkgs.nixlore.dev>
References: <417864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417864/commits/5ba14682aea80962c5109a02033611afc7f62510
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously only the default bird package was tested. This corrects that.

Inspired by the changes in #417549 from @adamcstephens.
---
 nixos/tests/all-tests.nix         |  9 ++++-
 nixos/tests/bird.nix              | 63 +++++++++++++++----------------
 pkgs/by-name/bi/bird2/package.nix |  2 +-
 pkgs/by-name/bi/bird3/package.nix |  2 +-
 4 files changed, 41 insertions(+), 35 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 32982001696b..606b2b090af2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -247,7 +247,14 @@ in
     _module.args.compression = "xz";
   };
   bind = runTest ./bind.nix;
-  bird = handleTest ./bird.nix { };
+  bird2 = import ./bird.nix {
+    inherit runTest;
+    package = pkgs.bird2;
+  };
+  bird3 = import ./bird.nix {
+    inherit runTest;
+    package = pkgs.bird3;
+  };
   birdwatcher = handleTest ./birdwatcher.nix { };
   bitbox-bridge = runTest ./bitbox-bridge.nix;
   bitcoind = runTest ./bitcoind.nix;
diff --git a/nixos/tests/bird.nix b/nixos/tests/bird.nix
index d6dccd0f71a3..e036983c6b54 100644
--- a/nixos/tests/bird.nix
+++ b/nixos/tests/bird.nix
@@ -1,18 +1,9 @@
-# This test does a basic functionality check for all bird variants and demonstrates a use
-# of the preCheckConfig option.
-
 {
-  system ? builtins.currentSystem,
-  pkgs ? import ../.. {
-    inherit system;
-    config = { };
-  },
+  runTest,
+  package,
 }:
 
 let
-  inherit (import ../lib/testing-python.nix { inherit system pkgs; }) makeTest;
-  inherit (pkgs.lib) optionalString;
-
   makeBirdHost =
     hostId:
     { pkgs, ... }:
@@ -33,6 +24,8 @@ let
       };
 
       services.bird = {
+        inherit package;
+
         enable = true;
 
         config = ''
@@ -106,31 +99,37 @@ let
       ];
     };
 in
-makeTest {
-  name = "bird";
+{
+  twoNodeOSPF = runTest {
+    name = "bird-twoNodeOSPF";
+
+    nodes.host1 = makeBirdHost "1";
+    nodes.host2 = makeBirdHost "2";
+
+    testScript = ''
+      start_all()
 
-  nodes.host1 = makeBirdHost "1";
-  nodes.host2 = makeBirdHost "2";
+      host1.wait_for_unit("bird.service")
+      host2.wait_for_unit("bird.service")
 
-  testScript = ''
-    start_all()
+      host1.succeed("bird --version")
+      host2.succeed("bird --version")
 
-    host1.wait_for_unit("bird.service")
-    host2.wait_for_unit("bird.service")
-    host1.succeed("systemctl reload bird.service")
+      host1.succeed("systemctl reload bird.service")
 
-    with subtest("Waiting for advertised IPv4 routes"):
-      host1.wait_until_succeeds("ip --json r | jq -e 'map(select(.dst == \"10.10.0.2\")) | any'")
-      host2.wait_until_succeeds("ip --json r | jq -e 'map(select(.dst == \"10.10.0.1\")) | any'")
-    with subtest("Waiting for advertised IPv6 routes"):
-      host1.wait_until_succeeds("ip --json -6 r | jq -e 'map(select(.dst == \"fdff::2\")) | any'")
-      host2.wait_until_succeeds("ip --json -6 r | jq -e 'map(select(.dst == \"fdff::1\")) | any'")
+      with subtest("Waiting for advertised IPv4 routes"):
+        host1.wait_until_succeeds("ip --json r | jq -e 'map(select(.dst == \"10.10.0.2\")) | any'")
+        host2.wait_until_succeeds("ip --json r | jq -e 'map(select(.dst == \"10.10.0.1\")) | any'")
+      with subtest("Waiting for advertised IPv6 routes"):
+        host1.wait_until_succeeds("ip --json -6 r | jq -e 'map(select(.dst == \"fdff::2\")) | any'")
+        host2.wait_until_succeeds("ip --json -6 r | jq -e 'map(select(.dst == \"fdff::1\")) | any'")
 
-    with subtest("Check fake routes in preCheckConfig do not exists"):
-      host1.fail("ip --json r | jq -e 'map(select(.dst == \"1.2.3.4\")) | any'")
-      host2.fail("ip --json r | jq -e 'map(select(.dst == \"1.2.3.4\")) | any'")
+      with subtest("Check fake routes in preCheckConfig do not exists"):
+        host1.fail("ip --json r | jq -e 'map(select(.dst == \"1.2.3.4\")) | any'")
+        host2.fail("ip --json r | jq -e 'map(select(.dst == \"1.2.3.4\")) | any'")
 
-      host1.fail("ip --json -6 r | jq -e 'map(select(.dst == \"fd00::\")) | any'")
-      host2.fail("ip --json -6 r | jq -e 'map(select(.dst == \"fd00::\")) | any'")
-  '';
+        host1.fail("ip --json -6 r | jq -e 'map(select(.dst == \"fd00::\")) | any'")
+        host2.fail("ip --json -6 r | jq -e 'map(select(.dst == \"fd00::\")) | any'")
+    '';
+  };
 }
diff --git a/pkgs/by-name/bi/bird2/package.nix b/pkgs/by-name/bi/bird2/package.nix
index eb908401a6a7..f38674666305 100644
--- a/pkgs/by-name/bi/bird2/package.nix
+++ b/pkgs/by-name/bi/bird2/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     "--runstatedir=/run/bird"
   ];
 
-  passthru.tests = nixosTests.bird;
+  passthru.tests = nixosTests.bird2;
 
   meta = {
     changelog = "https://gitlab.nic.cz/labs/bird/-/blob/v${version}/NEWS";
diff --git a/pkgs/by-name/bi/bird3/package.nix b/pkgs/by-name/bi/bird3/package.nix
index 39b44aa73bbe..b0ef754298f1 100644
--- a/pkgs/by-name/bi/bird3/package.nix
+++ b/pkgs/by-name/bi/bird3/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     "--runstatedir=/run/bird"
   ];
 
-  passthru.tests = nixosTests.bird;
+  passthru.tests = nixosTests.bird3;
 
   meta = {
     changelog = "https://gitlab.nic.cz/labs/bird/-/blob/v${version}/NEWS";
