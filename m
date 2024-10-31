From: "mnv" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/etcd: undo explicit network declaration
Date: Thu, 31 Oct 2024 12:55:03 +0000
Message-ID: <352599.patch.71efd6476876@nixpkgs.nixlore.dev>
In-Reply-To: <352599@nixpkgs.nixlore.dev>
References: <352599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352599/commits/71efd64768769cd47ce5999411a1db6d562d63d4
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/etcd/etcd.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/nixos/tests/etcd/etcd.nix b/nixos/tests/etcd/etcd.nix
index 3334cb0a4efc..1ffa5b100975 100644
--- a/nixos/tests/etcd/etcd.nix
+++ b/nixos/tests/etcd/etcd.nix
@@ -7,16 +7,7 @@ import ../make-test-python.nix ({ pkgs, ... } : {
 
   nodes = {
     node = { ... }: {
-      services.etcd = {
-        enable = true;
-        # Ensure etcd is ready to accept connections
-        extraConf = {
-          "initial-advertise-peer-urls" = "http://localhost:2380";
-          "listen-peer-urls" = "http://localhost:2380";
-          "listen-client-urls" = "http://localhost:2379";
-          "advertise-client-urls" = "http://localhost:2379";
-        };
-      };
+      services.etcd.enable = true;
     };
   };
 
@@ -28,7 +19,7 @@ import ../make-test-python.nix ({ pkgs, ... } : {
         node.wait_until_succeeds("etcdctl endpoint health")
 
     with subtest("should write and read some values to etcd"):
-        node.succeed("etcdctl --endpoints=http://localhost:2379 put /foo/bar 'Hello world'")
-        node.succeed("etcdctl --endpoints=http://localhost:2379 get /foo/bar | grep 'Hello world'")
+        node.succeed("etcdctl put /foo/bar 'Hello world'")
+        node.succeed("etcdctl get /foo/bar | grep 'Hello world'")
   '';
 })
