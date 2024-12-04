From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/networking: fix flaky scripted.dhcpSimple test
Date: Wed, 04 Dec 2024 18:27:42 +0000
Message-ID: <361834.patch.92df50f4d045@nixpkgs.nixlore.dev>
In-Reply-To: <361834@nixpkgs.nixlore.dev>
References: <361834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361834/commits/92df50f4d045a9e1ae98642934bcf2b1c7fa5f56
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The underlying issue is unknown, but starting
the router first and then the client makes the test not flaky.
---
 nixos/tests/networking/networkd-and-scripted.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
index be73e543e284..96347b0fdf2e 100644
--- a/nixos/tests/networking/networkd-and-scripted.nix
+++ b/nixos/tests/networking/networkd-and-scripted.nix
@@ -120,12 +120,13 @@ let
         };
       };
       testScript = ''
-          start_all()
-
-          client.wait_for_unit("network.target")
+          router.start()
           router.systemctl("start network-online.target")
           router.wait_for_unit("network-online.target")
 
+          client.start()
+          client.wait_for_unit("network.target")
+
           with subtest("Wait until we have an ip address on each interface"):
               client.wait_until_succeeds("ip addr show dev enp1s0 | grep -q '192.168.1'")
               client.wait_until_succeeds("ip addr show dev enp1s0 | grep -q 'fd00:1234:5678:1:'")
