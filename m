From: "nick" <twohexed@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Update picom.nix
Date: Mon, 03 Feb 2025 18:19:49 +0000
Message-ID: <379151.patch.aef449e421c7@nixpkgs.nixlore.dev>
In-Reply-To: <379151@nixpkgs.nixlore.dev>
References: <379151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379151/commits/aef449e421c7ea840b833e241a90be60cc36d07e
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding conditions for `()` and a few code changes
---
 nixos/modules/services/x11/picom.nix | 65 ++++++++++++++--------------
 1 file changed, 33 insertions(+), 32 deletions(-)

diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
index e75ec5c2019f..6231178014cb 100644
--- a/nixos/modules/services/x11/picom.nix
+++ b/nixos/modules/services/x11/picom.nix
@@ -20,39 +20,40 @@ let
 
   mkDefaultAttrs = mapAttrs (n: v: mkDefault v);
 
-  # Basically a tinkered lib.generators.mkKeyValueDefault
-  # It either serializes a top-level definition "key: { values };"
-  # or an expression "key = { values };"
-  mkAttrsString =
-    top:
-    mapAttrsToList (
-      k: v:
-      let
-        sep = if (top && isAttrs v) then ":" else "=";
+  mkAttrsString = 
+    top: toList:
+      mapAttrsToList (
+        k: v: 
+        let
+          sep =
+            if (top && isAttrs v)
+            then ": "
+            else " = ";
       in
-      "${escape [ sep ] k}${sep}${mkValueString v};"
-    );
-
-  # This serializes a Nix expression to the libconfig format.
-  mkValueString =
-    v:
-    if types.bool.check v then
-      boolToString v
-    else if types.int.check v then
-      toString v
-    else if types.float.check v then
-      toString v
-    else if types.str.check v then
-      "\"${escape [ "\"" ] v}\""
-    else if builtins.isList v then
-      "[ ${concatMapStringsSep " , " mkValueString v} ]"
-    else if types.attrs.check v then
-      "{ ${concatStringsSep " " (mkAttrsString false v)} }"
-    else
-      throw ''
-        invalid expression used in option services.picom.settings:
-        ${v}
-      '';
+        "${escape [sep] k}${sep}${mkValueString toList v};"
+      );
+
+    # This serializes a Nix expression to the libconfig format.
+    mkValueString = top: v:
+      if types.bool.check v then 
+        boolToString v
+      else if types.int.check v then
+        toString v
+      else if types.float.check v then
+        toString v
+      else if types.str.check v then
+        ''"${escape [''"''] v}"''
+      else if (builtins.isList v && top) then
+        "( ${concatMapStringsSep " ,\n" (mkValueString false) v} )" # it's LIST according to libconfig settings (ARRAY!=LIST)
+      else if (builtins.isList v && (!top)) then
+        "[ ${concatMapStringsSep " , " (mkValueString false) v} ]" # it's ARRAY according to libconfig settings (ARRAY!=LIST)
+      else if types.attrs.check v then
+        "{ ${concatStringsSep "\n" (mkAttrsString false false v)} }"
+      else
+        throw ''
+          invalid expression used in option services.picom.settings:
+          ${v}
+        '';
 
   toConf = attrs: concatStringsSep "\n" (mkAttrsString true cfg.settings);
 
