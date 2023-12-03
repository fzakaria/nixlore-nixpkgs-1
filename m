From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] nixos/tsm-client: drop own `checkIUnique` for `allUnique`
Date: Sun, 03 Dec 2023 15:35:30 +0000
Message-ID: <271888.patch.fe96d79adf3f@nixpkgs.nixlore.dev>
In-Reply-To: <271888@nixpkgs.nixlore.dev>
References: <271888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271888/commits/fe96d79adf3ff2ca15d21163972639fd4964f589
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/tsm-client.nix | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/programs/tsm-client.nix b/nixos/modules/programs/tsm-client.nix
index e9e8d14c0e4c..bf240ea64cb3 100644
--- a/nixos/modules/programs/tsm-client.nix
+++ b/nixos/modules/programs/tsm-client.nix
@@ -2,23 +2,13 @@
 
 let
 
-  inherit (builtins) length map;
   inherit (lib.attrsets) attrNames filterAttrs hasAttr mapAttrs mapAttrsToList optionalAttrs;
+  inherit (lib.lists) allUnique map;
   inherit (lib.modules) mkDefault mkIf;
   inherit (lib.options) literalExpression mkEnableOption mkOption mkPackageOption;
   inherit (lib.strings) concatLines optionalString toLower;
   inherit (lib.types) addCheck attrsOf lines nonEmptyStr nullOr path port str strMatching submodule;
 
-  # Checks if given list of strings contains unique
-  # elements when compared without considering case.
-  # Type: checkIUnique :: [string] -> bool
-  # Example: checkIUnique ["foo" "Foo"] => false
-  checkIUnique = lst:
-    let
-      lenUniq = l: length (lib.lists.unique l);
-    in
-      lenUniq lst == lenUniq (map toLower lst);
-
   # TSM rejects servername strings longer than 64 chars.
   servernameType = strMatching ".{1,64}";
 
@@ -110,7 +100,7 @@ let
       # differ only by upper and lower case.
       type = addCheck
         (attrsOf (nullOr str))
-        (attrs: checkIUnique (attrNames attrs));
+        (attrs: allUnique (map toLower (attrNames attrs)));
       default = {};
       example.compression = "yes";
       example.passwordaccess = null;
@@ -238,7 +228,7 @@ let
 
   assertions = [
     {
-      assertion = checkIUnique (mapAttrsToList (k: v: v.name) cfg.servers);
+      assertion = allUnique (mapAttrsToList (k: v: toLower v.name) cfg.servers);
       message = ''
         TSM servernames contain duplicate name
         (note that case doesn't matter!)
