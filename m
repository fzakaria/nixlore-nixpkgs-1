From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/35] nixosTests.cadvisor: handleTest -> runTest
Date: Sat, 07 Jun 2025 10:24:53 +0000
Message-ID: <414711.patch.2e4fac6dfdbc@nixpkgs.nixlore.dev>
In-Reply-To: <414711@nixpkgs.nixlore.dev>
References: <414711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414711/commits/2e4fac6dfdbc71b35708aef46c546b2dd2ae38b4
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/cadvisor.nix  | 58 ++++++++++++++++++---------------------
 2 files changed, 27 insertions(+), 33 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a800736e4b8d..06500d90ec97 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -283,7 +283,7 @@ in
   buildkite-agents = runTest ./buildkite-agents.nix;
   c2fmzq = runTest ./c2fmzq.nix;
   caddy = runTest ./caddy.nix;
-  cadvisor = handleTestOn [ "x86_64-linux" ] ./cadvisor.nix { };
+  cadvisor = runTestOn [ "x86_64-linux" ] ./cadvisor.nix;
   cage = runTest ./cage.nix;
   cagebreak = runTest ./cagebreak.nix;
   calibre-web = runTest ./calibre-web.nix;
diff --git a/nixos/tests/cadvisor.nix b/nixos/tests/cadvisor.nix
index d558bc3007ec..f63f900362d5 100644
--- a/nixos/tests/cadvisor.nix
+++ b/nixos/tests/cadvisor.nix
@@ -1,39 +1,33 @@
-import ./make-test-python.nix (
-  { lib, pkgs, ... }:
-  {
-    name = "cadvisor";
-    meta.maintainers = with lib.maintainers; [ offline ];
+{ lib, ... }:
+{
+  name = "cadvisor";
+  meta.maintainers = with lib.maintainers; [ offline ];
 
-    nodes = {
-      machine =
-        { ... }:
-        {
-          services.cadvisor.enable = true;
-        };
+  nodes = {
+    machine = {
+      services.cadvisor.enable = true;
+    };
 
-      influxdb =
-        { lib, ... }:
-        {
-          services.cadvisor.enable = true;
-          services.cadvisor.storageDriver = "influxdb";
-          services.influxdb.enable = true;
-        };
+    influxdb = {
+      services.cadvisor.enable = true;
+      services.cadvisor.storageDriver = "influxdb";
+      services.influxdb.enable = true;
     };
+  };
 
-    testScript = ''
-      start_all()
-      machine.wait_for_unit("cadvisor.service")
-      machine.succeed("curl -f http://localhost:8080/containers/")
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("cadvisor.service")
+    machine.succeed("curl -f http://localhost:8080/containers/")
 
-      influxdb.wait_for_unit("influxdb.service")
+    influxdb.wait_for_unit("influxdb.service")
 
-      # create influxdb database
-      influxdb.succeed(
-          'curl -f -XPOST http://localhost:8086/query --data-urlencode "q=CREATE DATABASE root"'
-      )
+    # create influxdb database
+    influxdb.succeed(
+        'curl -f -XPOST http://localhost:8086/query --data-urlencode "q=CREATE DATABASE root"'
+    )
 
-      influxdb.wait_for_unit("cadvisor.service")
-      influxdb.succeed("curl -f http://localhost:8080/containers/")
-    '';
-  }
-)
+    influxdb.wait_for_unit("cadvisor.service")
+    influxdb.succeed("curl -f http://localhost:8080/containers/")
+  '';
+}
