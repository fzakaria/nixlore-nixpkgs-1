From: "Danielle Lancashire" <dani@builds.terrible.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fish: fix reference to mapAttrsFlatten
Date: Sun, 12 May 2024 22:59:29 +0000
Message-ID: <311194.patch.f26c2aa2fcb0@nixpkgs.nixlore.dev>
In-Reply-To: <311194@nixpkgs.nixlore.dev>
References: <311194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311194/commits/f26c2aa2fcb024dbe736689dcf5ac4672cdd5943
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fish.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index 3a927300dc4c..b5a2d7d21c23 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -12,7 +12,7 @@ let
   );
 
   fishAliases = builtins.concatStringsSep "\n" (
-    builtins.mapAttrsFlatten (k: v: "alias ${k} ${builtins.escapeShellArg v}")
+    lib.mapAttrsFlatten (k: v: "alias ${k} ${builtins.escapeShellArg v}")
       (builtins.filterAttrs (k: v: v != null) cfg.shellAliases)
   );
 
