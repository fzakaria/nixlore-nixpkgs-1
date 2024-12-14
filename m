From: "Thomas Gerbet" <thomas.gerbet@enalean.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/frr: Adjust hello-interval and dead-interval
Date: Sat, 14 Dec 2024 11:22:06 +0000
Message-ID: <365164.patch.9478b2f3e8d7@nixpkgs.nixlore.dev>
In-Reply-To: <365164@nixpkgs.nixlore.dev>
References: <365164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365164/commits/9478b2f3e8d7be47bbd0691afde74592d9b8cb82
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/365164#issuecomment-2572728393
---
 nixos/tests/frr.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/frr.nix b/nixos/tests/frr.nix
index f4cd68c9d315..21e61bd768aa 100644
--- a/nixos/tests/frr.nix
+++ b/nixos/tests/frr.nix
@@ -12,6 +12,10 @@ import ./make-test-python.nix (
     ifAddr = node: iface: (pkgs.lib.head node.networking.interfaces.${iface}.ipv4.addresses).address;
 
     ospfConf1 = ''
+      interface eth2
+        ip ospf hello-interval 1
+        ip ospf dead-interval 5
+      !
       router ospf
         network 192.168.0.0/16 area 0
     '';
