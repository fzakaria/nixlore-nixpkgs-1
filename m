From: "n" <twohexed@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/picom: update configuration format
Date: Thu, 20 Mar 2025 16:15:47 +0000
Message-ID: <391600.patch.147e3f02b7ec@nixpkgs.nixlore.dev>
In-Reply-To: <391600@nixpkgs.nixlore.dev>
References: <391600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391600/commits/147e3f02b7ec994f1a7925adda328cf97ffb1f2b
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re-submitting #379151
---
 nixos/modules/services/x11/picom.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
index e75ec5c2019f..8c13da610142 100644
--- a/nixos/modules/services/x11/picom.nix
+++ b/nixos/modules/services/x11/picom.nix
@@ -24,18 +24,18 @@ let
   # It either serializes a top-level definition "key: { values };"
   # or an expression "key = { values };"
   mkAttrsString =
-    top:
+    top: toList:
     mapAttrsToList (
       k: v:
       let
-        sep = if (top && isAttrs v) then ":" else "=";
+        sep = if (top && isAttrs v) then ": " else " = ";
       in
-      "${escape [ sep ] k}${sep}${mkValueString v};"
+      "${escape [ sep ] k}${sep}${mkValueString toList v};"
     );
 
   # This serializes a Nix expression to the libconfig format.
   mkValueString =
-    v:
+    top: v:
     if types.bool.check v then
       boolToString v
     else if types.int.check v then
@@ -43,11 +43,13 @@ let
     else if types.float.check v then
       toString v
     else if types.str.check v then
-      "\"${escape [ "\"" ] v}\""
-    else if builtins.isList v then
-      "[ ${concatMapStringsSep " , " mkValueString v} ]"
+      ''"${escape [ ''"'' ] v}"''
+    else if (builtins.isList v && top) then
+      "( ${concatMapStringsSep " ,\n" (mkValueString false) v} )" # it's LIST according to libconfig settings (ARRAY!=LIST)
+    else if (builtins.isList v && (!top)) then
+      "[ ${concatMapStringsSep " , " (mkValueString false) v} ]" # it's ARRAY according to libconfig settings (ARRAY!=LIST)
     else if types.attrs.check v then
-      "{ ${concatStringsSep " " (mkAttrsString false v)} }"
+      "{ ${concatStringsSep "\n" (mkAttrsString false false v)} }"
     else
       throw ''
         invalid expression used in option services.picom.settings:
