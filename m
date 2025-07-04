From: "Lily Ballard" <lily@ballards.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] lib/types.nix: implement getSubOptions for either
Date: Fri, 04 Jul 2025 03:54:50 +0000
Message-ID: <422272.patch.8895863b02ad@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272/commits/8895863b02ad583f01bd106262bd4b9ae6ee416b
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also implement getSubModules and substSubModules. Because either is key
to any recursively-defined type (such as `(pkgs.formats.json {}).type`),
we can't just blindly recurse into both sides or we'll hit infinite
recursion on a recursive type. To that end, this implementation only
recurses into a child type if that type is submodule or another either.
This means we'll generate documentation for `either str submodule` but
not for `either str (attrsOf submodule)`.

This change allows us to generate documentation for a bunch of options
that are currently being missed.
---
 lib/types.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index e57ceafcbaa4..dbbf0848d347 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1439,6 +1439,9 @@ let
       # Either value of type `t1` or `t2`.
       either =
         t1: t2:
+        let
+          isEitherOrSubmodule = t: t.name == "either" || t.name == "submodule";
+        in
         mkOptionType rec {
           name = "either";
           description =
@@ -1520,6 +1523,32 @@ let
               t2
             ];
           };
+          # We have to be really careful of recursively-defined types here. either is the type used
+          # to allow finitely-sized values for recursively-defined types, so we have to put limits
+          # on how we recurse when looking for submodules. To that end, we'll look for submodule
+          # children, and only recurse into either itself. This means `either str submodule` will
+          # work, and `either str (attrsOf submodule)` won't, but that's better than nothing.
+          getSubOptions =
+            prefix:
+            lib.recursiveUpdateUntil
+              (
+                _: a: b:
+                lib.isOption a || lib.isOption b
+              )
+              (optionalAttrs (isEitherOrSubmodule t2) (t2.getSubOptions prefix))
+              (optionalAttrs (isEitherOrSubmodule t1) (t1.getSubOptions prefix));
+          getSubModules =
+            let
+              t1sm = if isEitherOrSubmodule t1 then t1.getSubModules else null;
+              t2sm = if isEitherOrSubmodule t2 then t2.getSubModules else null;
+            in
+            if t1sm == null then t2sm else t1sm;
+          substSubModules =
+            m:
+            let
+              t1sm = if isEitherOrSubmodule t1 then t1.getSubModules else null;
+            in
+            if t1sm == null then either t1 (t2.substSubModules m) else either (t1.substSubModules m) t2;
           nestedTypes.left = t1;
           nestedTypes.right = t2;
         };
