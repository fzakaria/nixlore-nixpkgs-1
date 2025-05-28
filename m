From: "Maxwell Rupp" <gig@gignsky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/28] nixos/nufetch: cleaned up tests
Date: Wed, 28 May 2025 15:49:03 +0000
Message-ID: <411780.patch.53d961c90bc3@nixpkgs.nixlore.dev>
In-Reply-To: <411780@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780/commits/53d961c90bc34075020df6f63f6de354fe4184eb
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nufetch.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/nufetch.nix b/nixos/tests/nufetch.nix
index b5f956fa5a63..5638244e8beb 100644
--- a/nixos/tests/nufetch.nix
+++ b/nixos/tests/nufetch.nix
@@ -1,7 +1,7 @@
-{ pkgs, ... }:
+{ pkgs, lib, ... }:
 {
   name = "nufetch";
-  meta = with pkgs.lib.maintainers; {
+  meta = with lib.maintainers; {
     maintainers = [ gignsky ];
   };
   nodes.machine =
@@ -18,9 +18,6 @@
     machine.wait_for_unit("multi-user.target")
 
     nufetch_output = machine.succeed("nufetch")
-    machine.log(nufetch_output)
-
     neofetch_output = machine.succeed("neofetch")
-    machine.log(neofetch_output)
   '';
 }
