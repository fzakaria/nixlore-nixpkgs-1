From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/35] nixosTests.etcd: handleTest -> runTest
Date: Sat, 07 Jun 2025 10:25:16 +0000
Message-ID: <414711.patch.969bed3f901a@nixpkgs.nixlore.dev>
In-Reply-To: <414711@nixpkgs.nixlore.dev>
References: <414711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414711/commits/969bed3f901ad5c5f1cfb63baa11cf1c3c507aba
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/etcd/etcd.nix | 44 ++++++++++++++++-----------------------
 2 files changed, 19 insertions(+), 27 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 53b5af5bd38a..4bdee73b6f27 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -473,7 +473,7 @@ in
   activation-etc-overlay-mutable = runTest ./activation/etc-overlay-mutable.nix;
   activation-etc-overlay-immutable = runTest ./activation/etc-overlay-immutable.nix;
   activation-perlless = runTest ./activation/perlless.nix;
-  etcd = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./etcd/etcd.nix { };
+  etcd = runTestOn [ "aarch64-linux" "x86_64-linux" ] ./etcd/etcd.nix;
   etcd-cluster = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./etcd/etcd-cluster.nix { };
   etebase-server = runTest ./etebase-server.nix;
   etesync-dav = runTest ./etesync-dav.nix;
diff --git a/nixos/tests/etcd/etcd.nix b/nixos/tests/etcd/etcd.nix
index 74a46dddac44..9c423ef35185 100644
--- a/nixos/tests/etcd/etcd.nix
+++ b/nixos/tests/etcd/etcd.nix
@@ -1,30 +1,22 @@
 # This test runs simple etcd node
-import ../make-test-python.nix (
-  { pkgs, ... }:
-  {
-    name = "etcd";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ offline ];
-    };
+{ lib, ... }:
+{
+  name = "etcd";
+  meta.maintainers = with lib.maintainers; [ offline ];
 
-    nodes = {
-      node =
-        { ... }:
-        {
-          services.etcd.enable = true;
-        };
-    };
+  nodes.node = {
+    services.etcd.enable = true;
+  };
 
-    testScript = ''
-      with subtest("should start etcd node"):
-          node.start()
-          node.wait_for_unit("etcd.service")
-          # Add additional wait for actual readiness
-          node.wait_until_succeeds("etcdctl endpoint health")
+  testScript = ''
+    with subtest("should start etcd node"):
+        node.start()
+        node.wait_for_unit("etcd.service")
+        # Add additional wait for actual readiness
+        node.wait_until_succeeds("etcdctl endpoint health")
 
-      with subtest("should write and read some values to etcd"):
-          node.succeed("etcdctl put /foo/bar 'Hello world'")
-          node.succeed("etcdctl get /foo/bar | grep 'Hello world'")
-    '';
-  }
-)
+    with subtest("should write and read some values to etcd"):
+        node.succeed("etcdctl put /foo/bar 'Hello world'")
+        node.succeed("etcdctl get /foo/bar | grep 'Hello world'")
+  '';
+}
