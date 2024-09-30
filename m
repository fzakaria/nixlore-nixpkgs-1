From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib: improve `filterAttrs`
Date: Mon, 30 Sep 2024 17:01:45 +0000
Message-ID: <345547.patch.c7c30eb4520d@nixpkgs.nixlore.dev>
In-Reply-To: <345547@nixpkgs.nixlore.dev>
References: <345547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345547/commits/c7c30eb4520d2c087249bcf238f08cb8a752f8e9
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Silvan Mosberger <contact@infinisil.com>
---
 lib/attrsets.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 8bb4ef972fd8..2e8e9a05599a 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -644,8 +644,7 @@ rec {
   filterAttrs =
     pred:
     set:
-    listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));
-
+    removeAttrs set (concatMap (name: if pred name set.${name} then [ ] else [ name ]) (attrNames set));
 
   /**
     Filter an attribute set recursively by removing all attributes for
