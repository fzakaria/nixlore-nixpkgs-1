From: "traxys" <quentin+dev@familleboyer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib.types: Include the suboptions of both types for either
Date: Sun, 14 Jan 2024 18:25:19 +0000
Message-ID: <280989.patch.e067eb1f6da7@nixpkgs.nixlore.dev>
In-Reply-To: <280989@nixpkgs.nixlore.dev>
References: <280989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280989/commits/e067eb1f6da7994150f10854e5fd635ca8bd0e92
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows to correctly gather the sub options for types of the form
`either <type> (submodule {...})`.

This requires adding two new types: `eitherRecursive` and
`oneOfRecursive` that avoid infinite recursions for types like
configuration types that are often of the form `oneOf [atom (listOf
configType)]`
---
 lib/types.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index cea63c598321..d26982db6cc0 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -906,10 +906,16 @@ rec {
            then functor.type mt1 mt2
            else null;
       functor = (defaultFunctor name) // { wrapped = [ t1 t2 ]; };
+      getSubOptions = prefix: (t1.getSubOptions prefix) // (t2.getSubOptions prefix);
       nestedTypes.left = t1;
       nestedTypes.right = t2;
     };
 
+    # Handle recursive leaf types, avoiding an infinite recursion
+    eitherRecursive = t1: t2: (either t1 t2) // {
+      getSubOptions = _: {};
+    };
+
     # Any of the types in the given list
     oneOf = ts:
       let
@@ -917,6 +923,13 @@ rec {
         tail' = tail ts;
       in foldl' either head' tail';
 
+    # Handle recursive leaf types, avoiding an infinite recursion
+    oneOfRecursive = ts:
+      let
+        head' = if ts == [] then throw "types.oneOfRecursive needs to get at least one type in its argument" else head ts;
+        tail' = tail ts;
+      in foldl' eitherRecursive head' tail';
+
     # Either value of type `coercedType` or `finalType`, the former is
     # converted to `finalType` using `coerceFunc`.
     coercedTo = coercedType: coerceFunc: finalType:
