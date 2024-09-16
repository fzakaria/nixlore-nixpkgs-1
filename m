From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/frr: fix ping command
Date: Mon, 16 Sep 2024 09:23:00 +0000
Message-ID: <342259.patch.83cdec2e165c@nixpkgs.nixlore.dev>
In-Reply-To: <342259@nixpkgs.nixlore.dev>
References: <342259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342259/commits/83cdec2e165cc20610f5fae569bd499a002c5175
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 nixos/tests/frr.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/frr.nix b/nixos/tests/frr.nix
index 0d1a6a694a82..edd702dc60e6 100644
--- a/nixos/tests/frr.nix
+++ b/nixos/tests/frr.nix
@@ -99,6 +99,6 @@ import ./make-test-python.nix ({ pkgs, ... }:
                   gw.wait_until_succeeds("vtysh -c 'show ip route' | grep '^O>'")
 
           with subtest("Test ICMP"):
-              client.wait_until_succeeds("ping -c 3 server >&2")
+              client.wait_until_succeeds("ping -4 -c 3 server >&2")
         '';
     })
