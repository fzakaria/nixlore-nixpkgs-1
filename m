From: "nick" <twohexed@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] modified picom.nix
Date: Mon, 03 Feb 2025 18:19:51 +0000
Message-ID: <379151.patch.e8a6c13edd98@nixpkgs.nixlore.dev>
In-Reply-To: <379151@nixpkgs.nixlore.dev>
References: <379151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379151/commits/e8a6c13edd98a2ecaa20654d357745d8cd204fd7
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/picom.nix | 62 ++++++++++++++--------------
 1 file changed, 30 insertions(+), 32 deletions(-)

diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
index 02c7a219234c..8c13da610142 100644
--- a/nixos/modules/services/x11/picom.nix
+++ b/nixos/modules/services/x11/picom.nix
@@ -23,40 +23,38 @@ let
   # Basically a tinkered lib.generators.mkKeyValueDefault
   # It either serializes a top-level definition "key: { values };"
   # or an expression "key = { values };"
-  mkAttrsString = 
+  mkAttrsString =
     top: toList:
-      mapAttrsToList (
-        k: v: 
-        let
-          sep =
-            if (top && isAttrs v)
-            then ": "
-            else " = ";
+    mapAttrsToList (
+      k: v:
+      let
+        sep = if (top && isAttrs v) then ": " else " = ";
       in
-        "${escape [sep] k}${sep}${mkValueString toList v};"
-      );
-
-    # This serializes a Nix expression to the libconfig format.
-    mkValueString = top: v:
-      if types.bool.check v then 
-        boolToString v
-      else if types.int.check v then
-        toString v
-      else if types.float.check v then
-        toString v
-      else if types.str.check v then
-        ''"${escape [''"''] v}"''
-      else if (builtins.isList v && top) then
-        "( ${concatMapStringsSep " ,\n" (mkValueString false) v} )" # it's LIST according to libconfig settings (ARRAY!=LIST)
-      else if (builtins.isList v && (!top)) then
-        "[ ${concatMapStringsSep " , " (mkValueString false) v} ]" # it's ARRAY according to libconfig settings (ARRAY!=LIST)
-      else if types.attrs.check v then
-        "{ ${concatStringsSep "\n" (mkAttrsString false false v)} }"
-      else
-        throw ''
-          invalid expression used in option services.picom.settings:
-          ${v}
-        '';
+      "${escape [ sep ] k}${sep}${mkValueString toList v};"
+    );
+
+  # This serializes a Nix expression to the libconfig format.
+  mkValueString =
+    top: v:
+    if types.bool.check v then
+      boolToString v
+    else if types.int.check v then
+      toString v
+    else if types.float.check v then
+      toString v
+    else if types.str.check v then
+      ''"${escape [ ''"'' ] v}"''
+    else if (builtins.isList v && top) then
+      "( ${concatMapStringsSep " ,\n" (mkValueString false) v} )" # it's LIST according to libconfig settings (ARRAY!=LIST)
+    else if (builtins.isList v && (!top)) then
+      "[ ${concatMapStringsSep " , " (mkValueString false) v} ]" # it's ARRAY according to libconfig settings (ARRAY!=LIST)
+    else if types.attrs.check v then
+      "{ ${concatStringsSep "\n" (mkAttrsString false false v)} }"
+    else
+      throw ''
+        invalid expression used in option services.picom.settings:
+        ${v}
+      '';
 
   toConf = attrs: concatStringsSep "\n" (mkAttrsString true cfg.settings);
 
