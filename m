From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/manticore: fix mkKeyValueDefault
Date: Mon, 25 Nov 2024 17:20:42 +0000
Message-ID: <359058.patch.17efcd39451d@nixpkgs.nixlore.dev>
In-Reply-To: <359058@nixpkgs.nixlore.dev>
References: <359058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359058/commits/17efcd39451dbcdd49c21a854fe77b45d7355761
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 78824546545f2c506d32eb0a2ea25aabb9ab9e3d)
---
 nixos/modules/services/search/manticore.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/search/manticore.nix b/nixos/modules/services/search/manticore.nix
index a8fcd9d0b382..885bfc3df521 100644
--- a/nixos/modules/services/search/manticore.nix
+++ b/nixos/modules/services/search/manticore.nix
@@ -8,7 +8,7 @@ let
   format = pkgs.formats.json { };
 
   toSphinx = {
-    mkKeyValue    ? mkKeyValueDefault {} "=",
+    mkKeyValue    ? generators.mkKeyValueDefault {} "=",
     listsAsDuplicateKeys ? true
   }: attrsOfAttrs:
     let
