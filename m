From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/i18n: refactor aggregated locales into a variable
Date: Sat, 16 Nov 2024 15:03:49 +0000
Message-ID: <356477.patch.07dde5f4c468@nixpkgs.nixlore.dev>
In-Reply-To: <356477@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477/commits/07dde5f4c4682fe96b645724f6f46277c964871e
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/i18n.nix | 39 ++++++++++++++---------------------
 1 file changed, 16 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
index 0a46c193b473..782d645cab07 100644
--- a/nixos/modules/config/i18n.nix
+++ b/nixos/modules/config/i18n.nix
@@ -4,6 +4,16 @@
   pkgs,
   ...
 }:
+let
+  aggregatedLocales =
+    builtins.map
+      (l: (lib.replaceStrings [ "utf8" "utf-8" "UTF8" ] [ "UTF-8" "UTF-8" "UTF-8" ] l) + "/UTF-8")
+      (
+        [ config.i18n.defaultLocale ]
+        ++ config.i18n.extraLocales
+        ++ (lib.attrValues (lib.filterAttrs (n: v: n != "LANGUAGE") config.i18n.extraLocaleSettings))
+      );
+in
 {
   ###### interface
 
@@ -71,17 +81,11 @@
         type = lib.types.listOf lib.types.str;
         visible = false;
         default = lib.unique (
-          builtins.map
-            (l: (lib.replaceStrings [ "utf8" "utf-8" "UTF8" ] [ "UTF-8" "UTF-8" "UTF-8" ] l) + "/UTF-8")
-            (
-              [
-                "C.UTF-8"
-                "en_US.UTF-8"
-                config.i18n.defaultLocale
-              ]
-              ++ config.i18n.extraLocales
-              ++ (lib.attrValues (lib.filterAttrs (n: v: n != "LANGUAGE") config.i18n.extraLocaleSettings))
-            )
+          [
+            "C.UTF-8/UTF-8"
+            "en_US.UTF-8/UTF-8"
+          ]
+          ++ aggregatedLocales
         );
         example = [
           "en_US.UTF-8/UTF-8"
@@ -104,18 +108,7 @@
 
   config = {
     warnings =
-      lib.optional
-        (
-          (lib.subtractLists config.i18n.supportedLocales (
-            builtins.map
-              (l: (lib.replaceStrings [ "utf8" "utf-8" "UTF8" ] [ "UTF-8" "UTF-8" "UTF-8" ] l) + "/UTF-8")
-              (
-                [ config.i18n.defaultLocale ]
-                ++ config.i18n.extraLocales
-                ++ (lib.attrValues (lib.filterAttrs (n: v: n != "LANGUAGE") config.i18n.extraLocaleSettings))
-              )
-          )) != [ ]
-        )
+      lib.optional ((lib.subtractLists config.i18n.supportedLocales aggregatedLocales) != [ ])
         ''
           `i18n.supportedLocales` is deprecated in favor of `i18n.extraLocales`,
           and it seems you are using `i18n.supportedLocales` and forgot to
