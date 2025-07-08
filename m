From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.neo4j: handleTest -> runTest
Date: Tue, 08 Jul 2025 16:51:16 +0000
Message-ID: <423536.patch.86a4304ae84f@nixpkgs.nixlore.dev>
In-Reply-To: <423536@nixpkgs.nixlore.dev>
References: <423536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423536/commits/86a4304ae84fc96ee679d48b7a11edb960c1dc17
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/neo4j.nix     | 21 ++++++++-------------
 2 files changed, 9 insertions(+), 14 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4fd1c64693ac..12c1a9c2c062 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -935,7 +935,7 @@ in
   };
   ndppd = runTest ./ndppd.nix;
   nebula = runTest ./nebula.nix;
-  neo4j = handleTest ./neo4j.nix { };
+  neo4j = runTest ./neo4j.nix;
   netbird = runTest ./netbird.nix;
   netdata = runTest ./netdata.nix;
   nimdow = runTest ./nimdow.nix;
diff --git a/nixos/tests/neo4j.nix b/nixos/tests/neo4j.nix
index 0b57f5b2e038..dea59a66be30 100644
--- a/nixos/tests/neo4j.nix
+++ b/nixos/tests/neo4j.nix
@@ -1,19 +1,14 @@
-import ./make-test-python.nix {
+{
   name = "neo4j";
 
-  nodes = {
-    server =
-      { ... }:
+  nodes.server = {
+    virtualisation.memorySize = 4096;
+    virtualisation.diskSize = 1024;
 
-      {
-        virtualisation.memorySize = 4096;
-        virtualisation.diskSize = 1024;
-
-        services.neo4j.enable = true;
-        # require tls certs to be available
-        services.neo4j.https.enable = false;
-        services.neo4j.bolt.enable = false;
-      };
+    services.neo4j.enable = true;
+    # require tls certs to be available
+    services.neo4j.https.enable = false;
+    services.neo4j.bolt.enable = false;
   };
 
   testScript = ''
