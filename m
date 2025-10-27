From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Mon, 27 Oct 2025 23:49:30 +0000
Message-ID: <422272.c3453836109@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3453836109
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah unless we have good reason to believe nobody actually uses such recursive types that would be broken, we really should avoid such potentially breaking changes. It's really discouraging to be met with random infinite recursions for a NixOS update.

Here's a quick draft of a recursion-limit based, backwards/forwards-compatible `getSubOptions`:

```diff
diff --git a/lib/types.nix b/lib/types.nix
index 4e20492909c7..f6c3cd11c799 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -99,6 +99,12 @@ let
       }is accessed, use `${lib.optionalString (loc != null) "type."}nestedTypes.elemType` instead.
     '' payload.elemType;
 
+  # Before getSubOptions.v2, no recursion limit could be specified, so we need to assume one
+  subOptionsv1Limit = 5;
+  subOptions =
+    type: args:
+    if type.getSubOptions ? v2 then type.getSubOptions.v2 args else type.getSubOptions args.prefix;
+
   checkDefsForError =
     check: loc: defs:
     let
@@ -728,7 +734,20 @@ let
           emptyValue = {
             value = [ ];
           };
-          getSubOptions = prefix: elemType.getSubOptions (prefix ++ [ "*" ]);
+          getSubOptions = {
+            __functor =
+              self: prefix:
+              self.v2 {
+                inherit prefix;
+                limit = subOptionsv1Limit;
+              };
+            v2 =
+              { prefix, limit }:
+              subOptions elemType {
+                prefix = prefix ++ [ "*" ];
+                limit = limit - 1;
+              };
+          };
           getSubModules = elemType.getSubModules;
           substSubModules = m: listOf (elemType.substSubModules m);
           functor = (elemTypeFunctor name { inherit elemType; }) // {
```

Note that `subOptionsv1Limit` can be set quite high: We don't care if docs blow up, as long as no infinite recursion is produced and we're not missing documentation.

But yeah some explicit recursion type would probably be even better, though harder to get right.
