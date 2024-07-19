From: "ibizaman" <ibizapeanut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] fix linters
Date: Fri, 19 Jul 2024 16:06:48 +0000
Message-ID: <328472.patch.6f9cbe857796@nixpkgs.nixlore.dev>
In-Reply-To: <328472@nixpkgs.nixlore.dev>
References: <328472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328472/commits/6f9cbe857796c86bf841d2f10a26250f9b881b0a
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/utils.nix                     |   6 -
 nixos/tests/genconfigoutofband-test.nix | 227 ++++++++++++++++--------
 2 files changed, 153 insertions(+), 80 deletions(-)

diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
index 7916687d0cad..a8c3d99f087f 100644
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -4,22 +4,17 @@ let
   inherit (lib)
     any
     attrNames
-    collect'
     concatMapStringsSep
     concatStringsSep
     elem
-    escapeShellArg
     filter
     flatten
-    forEach
     getExe
     getName
     getPlaceholderReplacements
-    hasAttr
     hasPrefix
     hasSuffix
     imap0
-    imap1
     isAttrs
     isDerivation
     isFloat
@@ -29,7 +24,6 @@ let
     isString
     listToAttrs
     mapAttrs
-    mapAttrsRecursiveCond'
     mapAttrsToList
     nameValuePair
     optionalString
diff --git a/nixos/tests/genconfigoutofband-test.nix b/nixos/tests/genconfigoutofband-test.nix
index 7908a98765bf..f73dcddb813b 100644
--- a/nixos/tests/genconfigoutofband-test.nix
+++ b/nixos/tests/genconfigoutofband-test.nix
@@ -1,7 +1,8 @@
-{ system ? builtins.currentSystem
-, config ? {}
-, pkgs ? import ../.. { inherit system config; }
-, lib ? pkgs.lib
+{
+  system ? builtins.currentSystem,
+  config ? { },
+  pkgs ? import ../.. { inherit system config; },
+  lib ? pkgs.lib,
 }:
 
 let
@@ -46,13 +47,23 @@ let
       inherit wantedConfig;
 
       nodeConfig = {
-        system.activationScripts.genOutOfBand = pkgs.stringsWithDeps.stringAfter [ "aSecret" "bSecret" "eSecret" ] (utils.replacePlaceholdersScript {
-          sourceField = "_secret";
-          fileWithPlaceholders = pkgs.writeText "config.yaml.template"
-            (lib.generators.toJSON {} (lib.replaceWithPlaceholder "_secret" userConfig));
-          inherit configLocation;
-          replacements = lib.getPlaceholderReplacements "_secret" userConfig;
-        });
+        system.activationScripts.genOutOfBand =
+          pkgs.stringsWithDeps.stringAfter
+            [
+              "aSecret"
+              "bSecret"
+              "eSecret"
+            ]
+            (
+              utils.replacePlaceholdersScript {
+                sourceField = "_secret";
+                fileWithPlaceholders = pkgs.writeText "config.yaml.template" (
+                  lib.generators.toJSON { } (lib.replaceWithPlaceholder "_secret" userConfig)
+                );
+                inherit configLocation;
+                replacements = lib.getPlaceholderReplacements "_secret" userConfig;
+              }
+            );
       };
 
       pythonParseFile = ''
@@ -66,11 +77,20 @@ let
       inherit wantedConfig;
 
       nodeConfig = {
-        system.activationScripts.genOutOfBand = pkgs.stringsWithDeps.stringAfter [ "aSecret" "bSecret" "eSecret" ] (utils.genConfigOutOfBand {
-          config = userConfig;
-          inherit configLocation;
-          generator = utils.genConfigOutOfBandFormatAdapter (pkgs.formats.json {});
-        });
+        system.activationScripts.genOutOfBand =
+          pkgs.stringsWithDeps.stringAfter
+            [
+              "aSecret"
+              "bSecret"
+              "eSecret"
+            ]
+            (
+              utils.genConfigOutOfBand {
+                config = userConfig;
+                inherit configLocation;
+                generator = utils.genConfigOutOfBandFormatAdapter (pkgs.formats.json { });
+              }
+            );
       };
 
       pythonParseFile = ''
@@ -84,11 +104,20 @@ let
       inherit wantedConfig;
 
       nodeConfig = {
-        system.activationScripts.genOutOfBand = pkgs.stringsWithDeps.stringAfter [ "aSecret" "bSecret" "eSecret" ] (utils.genConfigOutOfBand {
-          config = userConfig;
-          inherit configLocation;
-          generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON {});
-        });
+        system.activationScripts.genOutOfBand =
+          pkgs.stringsWithDeps.stringAfter
+            [
+              "aSecret"
+              "bSecret"
+              "eSecret"
+            ]
+            (
+              utils.genConfigOutOfBand {
+                config = userConfig;
+                inherit configLocation;
+                generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON { });
+              }
+            );
       };
 
       pythonParseFile = ''
@@ -122,20 +151,30 @@ let
           preStart = utils.genConfigOutOfBand {
             config = lib.attrsets.updateManyAttrsByPath [
               {
-                path = [ "a" "a" "_secret" ];
-                update = old: "$CREDENTIALS_DIRECTORY/a-secret.txt"; 
+                path = [
+                  "a"
+                  "a"
+                  "_secret"
+                ];
+                update = old: "$CREDENTIALS_DIRECTORY/a-secret.txt";
               }
               {
-                path = [ "b" "_secret" ];
-                update = old: "$CREDENTIALS_DIRECTORY/b-secret.txt"; 
+                path = [
+                  "b"
+                  "_secret"
+                ];
+                update = old: "$CREDENTIALS_DIRECTORY/b-secret.txt";
               }
               {
-                path = [ "e" "_secret" ];
-                update = old: "$CREDENTIALS_DIRECTORY/e-secret.txt"; 
+                path = [
+                  "e"
+                  "_secret"
+                ];
+                update = old: "$CREDENTIALS_DIRECTORY/e-secret.txt";
               }
             ] userConfig;
             inherit configLocation;
-            generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON {});
+            generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON { });
           };
           script = "cat ${configLocation}";
         };
@@ -174,20 +213,30 @@ let
           preStart = utils.genConfigOutOfBand {
             config = lib.attrsets.updateManyAttrsByPath [
               {
-                path = [ "a" "a" "_secret" ];
-                update = old: "$CREDENTIALS_DIRECTORY/a-secret.txt"; 
+                path = [
+                  "a"
+                  "a"
+                  "_secret"
+                ];
+                update = old: "$CREDENTIALS_DIRECTORY/a-secret.txt";
               }
               {
-                path = [ "b" "_secret" ];
-                update = old: "$CREDENTIALS_DIRECTORY/b-secret.txt"; 
+                path = [
+                  "b"
+                  "_secret"
+                ];
+                update = old: "$CREDENTIALS_DIRECTORY/b-secret.txt";
               }
               {
-                path = [ "e" "_secret" ];
-                update = old: "$CREDENTIALS_DIRECTORY/e-secret.txt"; 
+                path = [
+                  "e"
+                  "_secret"
+                ];
+                update = old: "$CREDENTIALS_DIRECTORY/e-secret.txt";
               }
             ] userConfig;
             configLocation = "$STATE_DIRECTORY/my config.json";
-            generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON {});
+            generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON { });
           };
           script = "cat \"$STATE_DIRECTORY/my config.json\"";
         };
@@ -198,7 +247,6 @@ let
       '';
     };
 
-
     dynamicUser = {
       configLocation = "/var/lib/private/outOfBandConfig/config.json";
 
@@ -227,20 +275,30 @@ let
           preStart = utils.genConfigOutOfBand {
             config = lib.attrsets.updateManyAttrsByPath [
               {
-                path = [ "a" "a" "_secret" ];
-                update = old: "$CREDENTIALS_DIRECTORY/a-secret.txt"; 
+                path = [
+                  "a"
+                  "a"
+                  "_secret"
+                ];
+                update = old: "$CREDENTIALS_DIRECTORY/a-secret.txt";
               }
               {
-                path = [ "b" "_secret" ];
-                update = old: "$CREDENTIALS_DIRECTORY/b-secret.txt"; 
+                path = [
+                  "b"
+                  "_secret"
+                ];
+                update = old: "$CREDENTIALS_DIRECTORY/b-secret.txt";
               }
               {
-                path = [ "e" "_secret" ];
-                update = old: "$CREDENTIALS_DIRECTORY/e-secret.txt"; 
+                path = [
+                  "e"
+                  "_secret"
+                ];
+                update = old: "$CREDENTIALS_DIRECTORY/e-secret.txt";
               }
             ] userConfig;
             configLocation = "$STATE_DIRECTORY/config.json";
-            generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON {});
+            generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON { });
           };
           script = "cat $STATE_DIRECTORY/config.json";
         };
@@ -251,39 +309,60 @@ let
       '';
     };
 
-
   };
 
-  mkTest = name: { configLocation, wantedConfig, nodeConfig, pythonParseFile, waitForUnit ? null }:
-    import ./make-test-python.nix ({ pkgs, ... }: {
-      inherit name;
-      meta.maintainers = with pkgs.lib.maintainers; [ ibizaman ];
-      nodes.machine = lib.mkMerge [{
-        system.activationScripts.aSecret = aSecret;
-        system.activationScripts.bSecret = bSecret;
-        system.activationScripts.eSecret = eSecret;
-      } nodeConfig];
-
-      testScript = ''
-        import json
-
-        start_all()
-
-        wantedConfig = json.loads('${lib.generators.toJSON {} wantedConfig}')
-
-        machine.wait_for_file("${configLocation}")
-      '' + (if waitForUnit == null then "" else ''
-        machine.wait_for_unit("${waitForUnit}")
-      '') + ''
-        gotConfig = machine.succeed("cat '${configLocation}'")
-        print(gotConfig)
-        ${pythonParseFile}
-
-        if wantedConfig != gotConfig:
-          raise Exception("\nwantedConfig: {}\n!= gotConfig: {}".format(wantedConfig, gotConfig))
-
-      '';
-    });
+  mkTest =
+    name:
+    {
+      configLocation,
+      wantedConfig,
+      nodeConfig,
+      pythonParseFile,
+      waitForUnit ? null,
+    }:
+    import ./make-test-python.nix (
+      { pkgs, ... }:
+      {
+        inherit name;
+        meta.maintainers = with pkgs.lib.maintainers; [ ibizaman ];
+        nodes.machine = lib.mkMerge [
+          {
+            system.activationScripts.aSecret = aSecret;
+            system.activationScripts.bSecret = bSecret;
+            system.activationScripts.eSecret = eSecret;
+          }
+          nodeConfig
+        ];
+
+        testScript =
+          ''
+            import json
+
+            start_all()
+
+            wantedConfig = json.loads('${lib.generators.toJSON { } wantedConfig}')
+
+            machine.wait_for_file("${configLocation}")
+          ''
+          + (
+            if waitForUnit == null then
+              ""
+            else
+              ''
+                machine.wait_for_unit("${waitForUnit}")
+              ''
+          )
+          + ''
+            gotConfig = machine.succeed("cat '${configLocation}'")
+            print(gotConfig)
+            ${pythonParseFile}
+
+            if wantedConfig != gotConfig:
+              raise Exception("\nwantedConfig: {}\n!= gotConfig: {}".format(wantedConfig, gotConfig))
+
+          '';
+      }
+    );
 in
 
 builtins.mapAttrs mkTest tests
