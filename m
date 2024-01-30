From: "sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] wait until keepalived has reloaded before querying journal about reload
Date: Tue, 30 Jan 2024 15:20:58 +0000
Message-ID: <285017.patch.2d7e28b76853@nixpkgs.nixlore.dev>
In-Reply-To: <285017@nixpkgs.nixlore.dev>
References: <285017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285017/commits/2d7e28b768536442ef3909a3a722ae64b1a85554
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/keepalived.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/keepalived.nix b/nixos/tests/keepalived.nix
index 2532c5ce87fb..e314e6450095 100644
--- a/nixos/tests/keepalived.nix
+++ b/nixos/tests/keepalived.nix
@@ -56,8 +56,8 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     with subtest("reload config"):
       node1.fail("ip addr show dev eth1 | grep -q 192.168.1.201")
       node1.succeed("${reloadSystem}/bin/switch-to-configuration test >&2")
-      node1.fail("journalctl -u keepalived | grep -q -i stopped")
-      node1.succeed("journalctl -u keepalived | grep -q -i reloaded")
       node1.wait_until_succeeds("ip addr show dev eth1 | grep -q 192.168.1.201")
+      node1.fail("journalctl -u keepalived | grep -q Stopped")
+      node1.succeed("journalctl -u keepalived | grep -q Reloaded")
   '';
 })
