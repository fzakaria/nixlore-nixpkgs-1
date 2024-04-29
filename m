From: "Thomas" <thomas@mcth.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] Fixing package
Date: Mon, 29 Apr 2024 18:45:20 +0000
Message-ID: <307808.patch.dcd0108fc908@nixpkgs.nixlore.dev>
In-Reply-To: <307808@nixpkgs.nixlore.dev>
References: <307808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307808/commits/dcd0108fc908c92f0d1e9dd6eb9179757f83fd2a
X-GitHub-Login: tcheronneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/search/quickwit.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/search/quickwit.nix b/nixos/modules/services/search/quickwit.nix
index 7c8a49306c6f..25ac8dd81e98 100644
--- a/nixos/modules/services/search/quickwit.nix
+++ b/nixos/modules/services/search/quickwit.nix
@@ -7,11 +7,7 @@ let
 in
 {
   options.services.quickwit = {
-    package = mkOption {
-      type = types.package;
-      description = "Quickwit package to use.";
-      default = pkgs.quickwit;
-    };
+    package = mkPackageOptionMD pkgs "quickwit" { };
 
     enable = mkEnableOption "Quickwit search engine";
 
