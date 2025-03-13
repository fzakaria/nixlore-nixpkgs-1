From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/26] nixosTests.actual: migrate to runTest
Date: Thu, 13 Mar 2025 22:58:50 +0000
Message-ID: <389675.patch.832fbbde0012@nixpkgs.nixlore.dev>
In-Reply-To: <389675@nixpkgs.nixlore.dev>
References: <389675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389675/commits/832fbbde0012a9559ecadf6293091e04187b5e08
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part Of #386873
---
 nixos/tests/actual.nix    | 30 ++++++++++++++----------------
 nixos/tests/all-tests.nix |  2 +-
 2 files changed, 15 insertions(+), 17 deletions(-)

diff --git a/nixos/tests/actual.nix b/nixos/tests/actual.nix
index b8ee303f8127..26ddcb3d236e 100644
--- a/nixos/tests/actual.nix
+++ b/nixos/tests/actual.nix
@@ -1,18 +1,16 @@
-import ./make-test-python.nix (
-  { lib, ... }:
-  {
-    name = "actual";
-    meta.maintainers = [ lib.maintainers.oddlama ];
+{ lib, ... }:
+{
+  name = "actual";
+  meta.maintainers = [ lib.maintainers.oddlama ];
 
-    nodes.machine =
-      { ... }:
-      {
-        services.actual.enable = true;
-      };
+  nodes.machine =
+    { ... }:
+    {
+      services.actual.enable = true;
+    };
 
-    testScript = ''
-      machine.wait_for_open_port(3000)
-      machine.succeed("curl -fvvv -Ls http://localhost:3000/ | grep 'Actual'")
-    '';
-  }
-)
+  testScript = ''
+    machine.wait_for_open_port(3000)
+    machine.succeed("curl -fvvv -Ls http://localhost:3000/ | grep 'Actual'")
+  '';
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b29572378e22..917777d1ce2d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -148,7 +148,7 @@ in {
   aaaaxy = runTest ./aaaaxy.nix;
   acme = import ./acme/default.nix { inherit runTest; };
   acme-dns = runTest ./acme-dns.nix;
-  actual = handleTest ./actual.nix {};
+  actual = runTest ./actual.nix;
   adguardhome = runTest ./adguardhome.nix;
   aesmd = runTestOn ["x86_64-linux"] ./aesmd.nix;
   agate = runTest ./web-servers/agate.nix;
