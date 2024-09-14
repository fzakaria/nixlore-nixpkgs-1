From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/libreswan: fix test
Date: Sat, 14 Sep 2024 09:39:55 +0000
Message-ID: <341785.patch.f8ec1e4e824c@nixpkgs.nixlore.dev>
In-Reply-To: <341785@nixpkgs.nixlore.dev>
References: <341785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341785/commits/f8ec1e4e824c6b47a0ec0e50a4a2dc5c0e98b42b
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was broken by the introduction of automatic IPv6 addressing in the
test infrastructure.
---
 nixos/tests/libreswan.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/libreswan.nix b/nixos/tests/libreswan.nix
index 6dd9a845d19a..1a25c1e6d9af 100644
--- a/nixos/tests/libreswan.nix
+++ b/nixos/tests/libreswan.nix
@@ -37,6 +37,8 @@ let
     useDHCP = false;
     interfaces.eth1.ipv4.addresses = lib.mkVMOverride [];
     interfaces.eth2.ipv4.addresses = lib.mkVMOverride [];
+    interfaces.eth1.ipv6.addresses = lib.mkVMOverride [];
+    interfaces.eth2.ipv6.addresses = lib.mkVMOverride [];
     # open a port for testing
     firewall.allowedUDPPorts = [ 1234 ];
   };
