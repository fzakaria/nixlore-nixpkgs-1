From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/tests/headscale: set dns.base_domain
Date: Fri, 11 Oct 2024 21:03:57 +0000
Message-ID: <347991.patch.b5cb8fb06306@nixpkgs.nixlore.dev>
In-Reply-To: <347991@nixpkgs.nixlore.dev>
References: <347991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347991/commits/b5cb8fb063065d7c6ddaacc33f28d2cf5e0049cd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise the test fails with

    dns.base_domain must be set when using MagicDNS
---
 nixos/tests/headscale.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/headscale.nix b/nixos/tests/headscale.nix
index 80188b65dbfc..15f7c7be2ae5 100644
--- a/nixos/tests/headscale.nix
+++ b/nixos/tests/headscale.nix
@@ -38,6 +38,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
                 region_id = 999;
                 stun_listen_addr = "0.0.0.0:${toString stunPort}";
               };
+              dns.base_domain = "tailnet";
             };
           };
           nginx = {
@@ -77,6 +78,6 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
 
       # Check that they are reachable from the tailnet
       peer1.wait_until_succeeds("tailscale ping peer2")
-      peer2.wait_until_succeeds("tailscale ping peer1")
+      peer2.wait_until_succeeds("tailscale ping peer1.tailnet")
     '';
   })
