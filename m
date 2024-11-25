From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/manticore: fix mkKeyValueDefault
Date: Mon, 25 Nov 2024 17:20:54 +0000
Message-ID: <359059.patch.7388f02319f9@nixpkgs.nixlore.dev>
In-Reply-To: <359059@nixpkgs.nixlore.dev>
References: <359059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359059/commits/7388f02319f9a5bd0f2ce26d0850b4086070d766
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
