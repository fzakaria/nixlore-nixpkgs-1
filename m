From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] formats.envvars: init
Date: Sat, 10 Feb 2024 02:10:29 +0000
Message-ID: <287633.patch.2424bb7de8ef@nixpkgs.nixlore.dev>
In-Reply-To: <287633@nixpkgs.nixlore.dev>
References: <287633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287633/commits/2424bb7de8ef70c9b98f0967d9f12560d4e0a741
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats.nix | 52 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 950547c4f001..a8e2fb6b57d3 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -473,4 +473,56 @@ rec {
     '') {};
   };
 
+  envvars = {
+    export ? false
+  , listToStringSep ? ","
+  , listToStringFn ? lib.concatStringsSep listToStringSep
+  , boolToStringFn ? lib.boolToString
+  }: {
+    type = with lib.types; let
+      unescapedType = addCheck (attrsOf str) (attrs: (lib.attrNames attrs) == [ "_type" "value" ] && attrs._type == "unescaped");
+      valueType = nullOr (oneOf [
+        bool
+        float
+        int
+        path
+        str
+        unescapedType
+      ]);
+      valueType' = (either valueType (listOf valueType)) // {
+        description = "Environment variable";
+      };
+    in attrsOf valueType';
+
+    lib = {
+      mkUnescaped = value: {
+        _type = "unescaped";
+        inherit value;
+      };
+    };
+
+    generate = name: value: let
+      valueToString = v: let
+        innerListValues = replaceChar: v':
+          if lib.isAttrs v'
+            then v'.value
+          else lib.replaceStrings [ replaceChar ] [ "\\${replaceChar}" ] (
+            if lib.isBool v'
+              then boolToStringFn v'
+            else toString v');
+      in if lib.isList v
+        then if lib.any lib.isAttrs v
+          then ''"${listToStringFn (map (innerListValues "\"") v)}"''
+        else "'${listToStringFn (map (innerListValues "\'") v)}'"
+      else if lib.isAttrs v
+        then ''"${v.value}"''
+      else "'${if lib.isBool v then boolToStringFn v else toString v}'";
+    in pkgs.writeText name (lib.pipe value [
+      (lib.filterAttrs (_: v: v != null))
+      (lib.mapAttrsToList (n: v: "${n}=${valueToString v}"))
+      (xs: if export then (map (s: "export " + s)) xs else xs)
+      (map (s: s + "\n"))
+      lib.concatStrings
+    ]);
+  };
 }
