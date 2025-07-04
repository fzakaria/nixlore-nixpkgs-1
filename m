From: "name_snrl" <Demogorgon-74@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs-lib/hocon: types refactoring
Date: Fri, 04 Jul 2025 17:56:56 +0000
Message-ID: <422474.patch.bee7871f9808@nixpkgs.nixlore.dev>
In-Reply-To: <422474@nixpkgs.nixlore.dev>
References: <422474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422474/commits/bee7871f9808825d15917cf52983475aca317de8
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I got error while trying to add list of attrs inside freeform type
submodule using `pkgs.formats.hocon { }).type` as type inside
`mkOption`.

I tried to fix it and initially came up with this:

```nix
{
  type =
    let
      includeType = lib.types.listOf (
        lib.mkOptionType {
          name = "hoconInclude";
          description = "hocon include statement";
          check = value: isAttrs value && value._type or null == "include";
          merge = lib.mergeEqualOption;
        }
      );
      type' =
        with lib.types;
        nullOr (oneOf [
          bool
          int
          float
          str
          path
          (listOf type')
          (attrsOf (either type' includeType))
        ])
        // {
          description = "HOCON value";
        };
    in
    lib.types.either type' includeType;
}
```

But then I realized: "It seems like there's no reason to implement
`includeType` inside top-level type, because it just represents a set
attribute from the base HOCON types." After that, I decided to just
reuse the type from the JSON format, since HOCON is essentially
human-readable JSON.

Regarding the types in lib: previously, `includeType` was defined as
`types.attrs` with an additional check:

```nix
{
  includeType = addCheck attrs (x: (x._type or null) == "include");
}
```

But as noted in [NixOS Manual](https://nixos.org/manual/nixos/unstable/#sec-option-types-basic)
it is depricated. So I created types that represents definitions for
each mk<Name> functions. So instead, I created types that correspond to
the definitions returned by the different `mk<Name>` functions. Also, I
used `types.listOf` for include type because, as far as I understand,
there's no way to use that type outside of a list
---
 pkgs/pkgs-lib/formats/hocon/default.nix | 54 ++++++++++++++++---------
 1 file changed, 35 insertions(+), 19 deletions(-)

diff --git a/pkgs/pkgs-lib/formats/hocon/default.nix b/pkgs/pkgs-lib/formats/hocon/default.nix
index 4adeaa14fd7b..f36211fd60e0 100644
--- a/pkgs/pkgs-lib/formats/hocon/default.nix
+++ b/pkgs/pkgs-lib/formats/hocon/default.nix
@@ -97,36 +97,52 @@ in
               optional = value.optional or false;
               _type = "substitution";
             };
-      };
 
+        types = {
+          hoconInclude = lib.types.listOf (
+            lib.mkOptionType {
+              name = "hoconInclude";
+              description = "hocon include statement";
+              check = value: lib.isAttrs value && value._type or null == "include";
+              merge = lib.mergeEqualOption;
+            }
+          );
+
+          hoconAppend = lib.mkOptionType {
+            name = "hoconAppend";
+            description = "hocon append";
+            check = value: lib.isAttrs value && value._type or null == "append";
+            merge = lib.mergeEqualOption;
+          };
+
+          hoconSubstitution = lib.mkOptionType {
+            name = "hoconSubstitution";
+            description = "hocon substitution";
+            check = value: lib.isAttrs value && value._type or null == "substitution";
+            merge = lib.mergeEqualOption;
+          };
+        };
+      };
     in
     {
       type =
         let
-          type' =
+          valueType =
             with lib.types;
-            let
-              atomType = nullOr (oneOf [
-                bool
-                float
-                int
-                path
-                str
-              ]);
-
-              includeType = addCheck attrs (x: (x._type or null) == "include");
-            in
-            (oneOf [
-              atomType
-              (addCheck (listOf atomType) (lib.all atomType.check))
-              (addCheck (listOf includeType) (lib.all includeType.check))
-              (attrsOf type')
+            nullOr (oneOf [
+              bool
+              int
+              float
+              str
+              path
+              (attrsOf valueType)
+              (listOf valueType)
             ])
             // {
               description = "HOCON value";
             };
         in
-        type';
+        valueType;
 
       lib = hoconLib;
 
