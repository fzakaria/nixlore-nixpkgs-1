From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.filterAttrs: Use zipAttrsWith
Date: Wed, 27 Mar 2024 00:41:23 +0000
Message-ID: <299345.patch.40b6d868580a@nixpkgs.nixlore.dev>
In-Reply-To: <299345@nixpkgs.nixlore.dev>
References: <299345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299345/commits/40b6d868580a28a2f7d8e02354b174f517c7d9fa
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably more efficient, although *NOTHING* beats avoiding
`filterAttrs`. Unlike `mapAttrs`, `filterAttrs` is almost always
*strict* all attribute values.

The "spine" or `attrNames` part of the attrset can *not* be returned
before calling the predicate on all attributes!

Avoid `filterAttrs` whenever possible.
---
 lib/attrsets.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 8c4abaf2a2a9..4bd1e4b96c09 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -640,7 +640,11 @@ rec {
   filterAttrs =
     pred:
     set:
-    listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));
+    zipAttrsWith
+      (name: values: head values)
+      (mapAttrsToList
+        (k: v: if pred k v then { ${k} = v; } else { })
+        set);
 
 
   /**
