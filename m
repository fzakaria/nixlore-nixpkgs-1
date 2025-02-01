From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.networking.networkd.bond: fix flakiness
Date: Sat, 01 Feb 2025 02:58:18 +0000
Message-ID: <378428.patch.f38d462b9b57@nixpkgs.nixlore.dev>
In-Reply-To: <378428@nixpkgs.nixlore.dev>
References: <378428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378428/commits/f38d462b9b5771a8e429bb34d46275754f32398d
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to do the virtio link setup prior to `network.target`, since
systemd-networkd orders itself before `network.target`. So in order for
the bond to properly enslave the two virtio links, they should be
configured as a part of `network-pre.target`.
---
 nixos/tests/networking/networkd-and-scripted.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
index 3f89df818281..f2211738db2b 100644
--- a/nixos/tests/networking/networkd-and-scripted.nix
+++ b/nixos/tests/networking/networkd-and-scripted.nix
@@ -248,7 +248,7 @@ let
                 ethtool -s enp1s0 speed 1000 duplex full
                 ethtool -s enp2s0 speed 1000 duplex full
               '';
-              wantedBy = [ "network.target" ];
+              wantedBy = [ "network-pre.target" ];
             };
           };
       in
@@ -264,11 +264,11 @@ let
               client2.wait_for_unit("network.target")
 
           with subtest("Test bonding"):
-              client1.wait_until_succeeds("ping -c 2 192.168.1.1")
-              client1.wait_until_succeeds("ping -c 2 192.168.1.2")
+              client1.wait_until_succeeds("ping -c2 -w2 192.168.1.1")
+              client1.wait_until_succeeds("ping -c2 -w2 192.168.1.2")
 
-              client2.wait_until_succeeds("ping -c 2 192.168.1.1")
-              client2.wait_until_succeeds("ping -c 2 192.168.1.2")
+              client2.wait_until_succeeds("ping -c2 -w2 192.168.1.1")
+              client2.wait_until_succeeds("ping -c2 -w2 192.168.1.2")
 
           with subtest("Verify bonding mode"):
               for client in client1, client2:
