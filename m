From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/i18n: support "all" for extraLocales
Date: Fri, 02 May 2025 07:35:51 +0000
Message-ID: <403567.patch.b94a794a6e5b@nixpkgs.nixlore.dev>
In-Reply-To: <403567@nixpkgs.nixlore.dev>
References: <403567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403567/commits/b94a794a6e5b9d0529440b31a82192a9a195f891
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/i18n.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
index 782d645cab07..42b91ff9628a 100644
--- a/nixos/modules/config/i18n.nix
+++ b/nixos/modules/config/i18n.nix
@@ -6,13 +6,15 @@
 }:
 let
   aggregatedLocales =
-    builtins.map
+    (builtins.map
       (l: (lib.replaceStrings [ "utf8" "utf-8" "UTF8" ] [ "UTF-8" "UTF-8" "UTF-8" ] l) + "/UTF-8")
       (
         [ config.i18n.defaultLocale ]
-        ++ config.i18n.extraLocales
+        ++ (lib.optionals (builtins.isList config.i18n.extraLocales) config.i18n.extraLocales)
         ++ (lib.attrValues (lib.filterAttrs (n: v: n != "LANGUAGE") config.i18n.extraLocaleSettings))
-      );
+      )
+    )
+    ++ (lib.optional (builtins.isString config.i18n.extraLocales) config.i18n.extraLocales);
 in
 {
   ###### interface
@@ -53,13 +55,14 @@ in
       };
 
       extraLocales = lib.mkOption {
-        type = lib.types.listOf lib.types.str;
+        type = lib.types.either (lib.types.listOf lib.types.str) (lib.types.enum [ "all" ]);
         default = [ ];
         example = [ "nl_NL.UTF-8" ];
         description = ''
           Additional locales that the system should support, besides the ones
           configured with {option}`i18n.defaultLocale` and
           {option}`i18n.extraLocaleSettings`.
+          Set this to `"all"` to install all available locales.
         '';
       };
 
@@ -108,7 +111,13 @@ in
 
   config = {
     warnings =
-      lib.optional ((lib.subtractLists config.i18n.supportedLocales aggregatedLocales) != [ ])
+      lib.optional
+        (
+          !(
+            (lib.subtractLists config.i18n.supportedLocales aggregatedLocales) == [ ]
+            || lib.any (x: x == "all") config.i18n.supportedLocales
+          )
+        )
         ''
           `i18n.supportedLocales` is deprecated in favor of `i18n.extraLocales`,
           and it seems you are using `i18n.supportedLocales` and forgot to
