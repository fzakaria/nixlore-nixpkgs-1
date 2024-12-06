From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/networking: fix flaky scripted.dhcpSimple test
Date: Fri, 06 Dec 2024 07:01:27 +0000
Message-ID: <362324.patch.8d9ce6aa45a9@nixpkgs.nixlore.dev>
In-Reply-To: <362324@nixpkgs.nixlore.dev>
References: <362324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362324/commits/8d9ce6aa45a9a0bc08b18c04448de646747b36b1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The underlying issue is unknown, but starting
the router first and then the client makes the test not flaky.

(cherry picked from commit 92df50f4d045a9e1ae98642934bcf2b1c7fa5f56)
---
 nixos/tests/networking/networkd-and-scripted.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
index 1b6c12eb58b7..934943b8707c 100644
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
