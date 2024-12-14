From: "Egor Savkin" <es@m-labs.hk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tests: network: update `nixosTests.networking.scripted.virtual` to match correct behavior
Date: Sat, 14 Dec 2024 14:49:50 +0000
Message-ID: <365199.patch.501356fc14d8@nixpkgs.nixlore.dev>
In-Reply-To: <365199@nixpkgs.nixlore.dev>
References: <365199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365199/commits/501356fc14d82fe9e839293c8645080ba1d79085
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, `stop network-addresses-X` should clean up the addresses without deleting the interfaces. And only `stop tap0-netdev` should fully delete the interfaces.

Signed-off-by: Egor Savkin <es@m-labs.hk>
(cherry picked from commit 8bda6ea01c1aea2e905301e36a1e1bf126ac2ea7)
---
 nixos/tests/networking/networkd-and-scripted.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
index 4b2b026af7d0..6924c8c78c47 100644
--- a/nixos/tests/networking/networkd-and-scripted.nix
+++ b/nixos/tests/networking/networkd-and-scripted.nix
@@ -851,11 +851,23 @@ let
               assert "02:de:ad:be:ef:01" in machine.succeed("ip link show dev tap0")
         '' # network-addresses-* only exist in scripted networking
         + lib.optionalString (!networkd) ''
-          with subtest("Test interfaces clean up"):
+          with subtest("Test interfaces' addresses clean up"):
               machine.succeed("systemctl stop network-addresses-tap0")
               machine.sleep(10)
               machine.succeed("systemctl stop network-addresses-tun0")
               machine.sleep(10)
+              residue = machine.succeed("ip tuntap list | sort").strip()
+              assert (
+                  residue == targetList
+              ), "Some virtual interface has been removed:\n{}".format(residue)
+              assert "192.168.1.1" not in machine.succeed("ip address show dev tap0"), "tap0 interface address has not been removed"
+              assert "192.168.1.2" not in machine.succeed("ip address show dev tun0"), "tun0 interface address has not been removed"
+
+          with subtest("Test interfaces clean up"):
+              machine.succeed("systemctl stop tap0-netdev")
+              machine.sleep(10)
+              machine.succeed("systemctl stop tun0-netdev")
+              machine.sleep(10)
               residue = machine.succeed("ip tuntap list")
               assert (
                   residue == ""
