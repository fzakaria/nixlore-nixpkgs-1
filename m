From: "sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] keepalived: test failover
Date: Tue, 30 Jan 2024 15:20:55 +0000
Message-ID: <285017.patch.f91f1ea61b7f@nixpkgs.nixlore.dev>
In-Reply-To: <285017@nixpkgs.nixlore.dev>
References: <285017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285017/commits/f91f1ea61b7f73d19dd70e12648dccc5a14647ee
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/keepalived.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/tests/keepalived.nix b/nixos/tests/keepalived.nix
index ce291514591f..36751038d1c5 100644
--- a/nixos/tests/keepalived.nix
+++ b/nixos/tests/keepalived.nix
@@ -39,5 +39,11 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     node2.wait_until_succeeds("ip addr show dev eth1 | grep -q 192.168.1.200")
     node1.fail("ip addr show dev eth1 | grep -q 192.168.1.200")
     node1.succeed("ping -c1 192.168.1.200")
+
+    with subtest("failover"):
+      node2.block()
+      node1.wait_until_succeeds("ip addr show dev eth1 | grep -q 192.168.1.200")
+      node2.unblock()
+      node1.wait_until_fails("ip addr show dev eth1 | grep -q 192.168.1.200")
   '';
 })
