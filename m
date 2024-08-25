From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/firewall: fix deprecation warning
Date: Sun, 25 Aug 2024 13:07:39 +0000
Message-ID: <337237.patch.c79443628569@nixpkgs.nixlore.dev>
In-Reply-To: <337237@nixpkgs.nixlore.dev>
References: <337237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337237/commits/c79443628569340d9f3e843e1b4581ad4924d36c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fa5ae18c143c299ad080be109d39cb2a29f906bb)
---
 nixos/tests/firewall.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/firewall.nix b/nixos/tests/firewall.nix
index 34e8bda60eef..ad418bb3341f 100644
--- a/nixos/tests/firewall.nix
+++ b/nixos/tests/firewall.nix
@@ -36,7 +36,7 @@ import ./make-test-python.nix ( { pkgs, nftables, ... } : {
     };
 
   testScript = { nodes, ... }: let
-    newSystem = nodes.walled2.config.system.build.toplevel;
+    newSystem = nodes.walled2.system.build.toplevel;
     unit = if nftables then "nftables" else "firewall";
   in ''
     start_all()
