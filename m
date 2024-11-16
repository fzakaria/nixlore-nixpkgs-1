From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/i18n: add extraLocales option
Date: Sat, 16 Nov 2024 15:03:45 +0000
Message-ID: <356477.patch.073e4bd689e0@nixpkgs.nixlore.dev>
In-Reply-To: <356477@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477/commits/073e4bd689e0f8294d10d7a7b6885da34342331a
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/i18n.nix | 33 +++++++++++++++++++++++++--------
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
index d36d4c3ecdfd..0213274ec3a6 100644
--- a/nixos/modules/config/i18n.nix
+++ b/nixos/modules/config/i18n.nix
@@ -42,6 +42,17 @@
         '';
       };
 
+      extraLocales = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
+        default = [ ];
+        example = [ "nl_NL.UTF-8" ];
+        description = ''
+          Additional locales that the system should support, besides the ones
+          configured with {option}`i18n.defaultLocale` and
+          {option}`i18n.extraLocaleSettings`.
+        '';
+      };
+
       extraLocaleSettings = lib.mkOption {
         type = lib.types.attrsOf lib.types.str;
         default = { };
@@ -67,18 +78,24 @@
                 "en_US.UTF-8"
                 config.i18n.defaultLocale
               ]
+              ++ config.i18n.extraLocales
               ++ (lib.attrValues (lib.filterAttrs (n: v: n != "LANGUAGE") config.i18n.extraLocaleSettings))
             )
         );
         defaultText = lib.literalExpression ''
-          lib.unique
-            (builtins.map (l: (lib.replaceStrings [ "utf8" "utf-8" "UTF8" ] [ "UTF-8" "UTF-8" "UTF-8" ] l) + "/UTF-8") (
-              [
-                "C.UTF-8"
-                "en_US.UTF-8"
-                config.i18n.defaultLocale
-              ] ++ (lib.attrValues (lib.filterAttrs (n: v: n != "LANGUAGE") config.i18n.extraLocaleSettings))
-            ))
+          lib.unique (
+            builtins.map
+              (l: (lib.replaceStrings [ "utf8" "utf-8" "UTF8" ] [ "UTF-8" "UTF-8" "UTF-8" ] l) + "/UTF-8")
+              (
+                [
+                  "C.UTF-8"
+                  "en_US.UTF-8"
+                  config.i18n.defaultLocale
+                ]
+                ++ config.i18n.extraLocales
+                ++ (lib.attrValues (lib.filterAttrs (n: v: n != "LANGUAGE") config.i18n.extraLocaleSettings))
+              )
+          )
         '';
         example = [
           "en_US.UTF-8/UTF-8"
