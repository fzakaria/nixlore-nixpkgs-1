From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/tests: systemd-resolved in stage 1
Date: Mon, 15 Apr 2024 16:51:01 +0000
Message-ID: <304322.patch.bfdba4d0812c@nixpkgs.nixlore.dev>
In-Reply-To: <304322@nixpkgs.nixlore.dev>
References: <304322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304322/commits/bfdba4d0812c080fc5d4667377e5d4afee88ba88
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/systemd-resolved.nix | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/systemd-resolved.nix b/nixos/tests/systemd-resolved.nix
index 64630b3e9909..3eedc17f4b34 100644
--- a/nixos/tests/systemd-resolved.nix
+++ b/nixos/tests/systemd-resolved.nix
@@ -41,6 +41,14 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     networking.useNetworkd = true;
     networking.useDHCP = false;
     systemd.network.networks."40-eth0".enable = false;
+
+    testing.initrdBackdoor = true;
+    boot.initrd = {
+      systemd.enable = true;
+      systemd.initrdBin = [ pkgs.iputils ];
+      network.enable = true;
+      services.resolved.enable = true;
+    };
   };
 
   testScript = { nodes, ... }: let
@@ -49,12 +57,19 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
   in ''
     start_all()
     server.wait_for_unit("multi-user.target")
-    client.wait_for_unit("multi-user.target")
 
-    query = client.succeed("resolvectl query example.com")
-    assert "${address4}" in query
-    assert "${address6}" in query
-    client.succeed("ping -4 -c 1 example.com")
-    client.succeed("ping -6 -c 1 example.com")
+    def test_client():
+        query = client.succeed("resolvectl query example.com")
+        assert "${address4}" in query
+        assert "${address6}" in query
+        client.succeed("ping -4 -c 1 example.com")
+        client.succeed("ping -6 -c 1 example.com")
+
+    client.wait_for_unit("initrd.target")
+    test_client()
+    client.switch_root()
+
+    client.wait_for_unit("multi-user.target")
+    test_client()
   '';
 })
