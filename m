From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.cassandra_4: add back
Date: Sat, 05 Jul 2025 06:35:13 +0000
Message-ID: <422624.patch.d0cf026275ec@nixpkgs.nixlore.dev>
In-Reply-To: <422624@nixpkgs.nixlore.dev>
References: <422624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422624/commits/d0cf026275ec1fa3e6bfe7485e6d15c2e5248f69
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix | 4 ++--
 nixos/tests/cassandra.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 11d6afa5478e..67096fdf1342 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -290,9 +290,9 @@ in
   calibre-server = import ./calibre-server.nix { inherit pkgs runTest; };
   canaille = runTest ./canaille.nix;
   castopod = runTest ./castopod.nix;
-  cassandra = runTest {
+  cassandra_4 = runTest {
     imports = [ ./cassandra.nix ];
-    _module.args.getPackage = pkgs: pkgs.cassandra;
+    _module.args.getPackage = pkgs: pkgs.cassandra_4;
   };
   centrifugo = runTest ./centrifugo.nix;
   ceph-multi-node = runTestOn [ "aarch64-linux" "x86_64-linux" ] ./ceph-multi-node.nix;
diff --git a/nixos/tests/cassandra.nix b/nixos/tests/cassandra.nix
index 1c689fb7e043..08038d4a6354 100644
--- a/nixos/tests/cassandra.nix
+++ b/nixos/tests/cassandra.nix
@@ -1,7 +1,7 @@
 {
   pkgs,
   lib,
-  getPackage ? pkgs: pkgs.cassandra_4,
+  getPackage ? pkgs: pkgs.cassandra,
   ...
 }:
 let
