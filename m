From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos.formats: add arguments format
Date: Thu, 21 Dec 2023 18:56:30 +0000
Message-ID: <275877.patch.f83aa8681cc8@nixpkgs.nixlore.dev>
In-Reply-To: <275877@nixpkgs.nixlore.dev>
References: <275877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275877/commits/f83aa8681cc8c8181dd3a3445573bdebdbc1eb3c
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix        | 42 +++++++++++++++++++++++++++++++++++++--
 pkgs/pkgs-lib/formats.nix | 18 +++++++++++++++++
 2 files changed, 58 insertions(+), 2 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index d20abb6264ab..3a98c5edabbb 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -902,8 +902,46 @@ rec {
     _type = "lua-inline";
     inherit expr;
   };
-}
-// {
+
+  ## -- SHELL ARGUMENT GENERATORS --
+
+  mkShellArgument = {prefix ? "--", sep ? " ", enablePrefix? "", disablePrefix ? null, ...}: k: v:
+    let
+      err = t: v: abort
+        ("generators.mkShellArguments: " +
+         "${t} not supported: ${toPretty {} v}");
+    in if isInt v then "${prefix}${k}${sep}${toString v}"
+    else if lib.isDerivation v then "${prefix}${k}${sep}${toString v}"
+    else if lib.isString v then "${prefix}${k}${sep}${v}"
+    else if lib.isBool v then (
+      if disablePrefix == null then "${prefix}${k}${sep}${if v then "true" else "false"}"
+      else "${prefix}${if v then enablePrefix else disablePrefix}${k}"
+    )
+    else if null == v then ""
+    else if isAttrs v then err "attrsets" v
+    else if isFunction v then err "functions" v
+    else if isFloat v then floatToString v
+    else err "this value is" (toString v);
+
+  /* Generate a bash arguments line, where every argument is prefixed with prefix,
+   * arguments will be delimited by argSep, and every argument consists of key k and value v, separated
+   * by sep.
+   *
+   * If disablePrefix is null, then boolean values will be passed literally:
+   * mkShellArguments {} { arg = true; }
+   * > --arg true
+   *
+   * If not, then true argument will be passed literally, and false will be prefixed:
+   * mkShellArguments {} { a = true; b = false, disablePrefix = "disable-" }
+   * > --a --disable-b
+   */
+  mkShellArguments = {argSep ? " ", ...} @ opts:
+  let mkArgument' = k: v:
+    if lib.isList v then (map (mkShellArgument opts k) v)
+    else [(mkShellArgument opts k v)];
+  in attrs:
+    concatStringsSep argSep (lib.concatLists (mapAttrsToList (mkArgument') attrs));
+} // {
   /**
     Generates JSON from an arbitrary (non-function) value.
     For more information see the documentation of the builtin.
diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index a38b92f9444f..0809ecbb29e4 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -1110,4 +1110,22 @@ optionalAttrs allowAliases aliases
       generate = name: value: jsonFormat.generate name (mapAttrs (_: transform) value);
     };
 
+  # It doesn't require any of pkgs, but still uses nix module type system.
+  shellArgs = opts: {
+    type = let
+      singleValue = [
+        bool
+        float
+        int
+        path
+        str
+      ];
+      valueType = oneOf (singleValue ++ [
+        (listOf (oneOf singleValue))
+      ]) // {
+        description = "Shell argument value";
+      };
+    in attrsOf valueType;
+    generateSystemd = attrs: lib.generators.mkShellArguments (opts // {argSep = "\\\n";}) attrs;
+  };
 }
