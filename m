From: "ibizaman" <ibizapeanut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] add specialized function for systemd with load credentials
Date: Fri, 19 Jul 2024 16:06:49 +0000
Message-ID: <328472.patch.acf5ebfcbc3d@nixpkgs.nixlore.dev>
In-Reply-To: <328472@nixpkgs.nixlore.dev>
References: <328472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328472/commits/acf5ebfcbc3d3264ab1f56f5b98eb8ded918e779
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix                        |  29 +++++
 lib/default.nix                         |   2 +-
 lib/tests/misc.nix                      |  31 ++++++
 nixos/lib/utils.nix                     |  15 ++-
 nixos/tests/genconfigoutofband-test.nix | 142 ++++++------------------
 5 files changed, 108 insertions(+), 111 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index cfad693c7664..fb593f12529b 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -2217,6 +2217,35 @@ rec {
     in
       listToAttrs (map genReplacement allSecrets);
 
+  updateToLoadCredentials = sourceField: rootDir: attrs:
+    let
+      hasPlaceholderField = v: isAttrs v && hasAttr sourceField v;
+
+      valueOrLoadCredential = path: value:
+        if ! (hasPlaceholderField value)
+        then value
+        else value // { ${sourceField} = rootDir + "/" + concatStringsSep "_" path; };
+    in
+      mapAttrsRecursiveCond' (v: ! (hasPlaceholderField v)) valueOrLoadCredential attrs;
+
+  getLoadCredentials = sourceField: attrs:
+    let
+      hasPlaceholderField = v: isAttrs v && hasAttr sourceField v;
+
+      addPathField = path: value:
+        if ! (hasPlaceholderField value)
+        then value
+        else value // { inherit path; };
+
+      secretsWithPath = mapAttrsRecursiveCond' (v: ! (hasPlaceholderField v)) addPathField attrs;
+
+      allSecrets = collect' (v: hasPlaceholderField v) secretsWithPath;
+
+      genLoadCredentials = secret:
+        "${concatStringsSep "_" secret.path}:${secret.${sourceField}}";
+    in
+      map genLoadCredentials allSecrets;
+
   # DEPRECATED
   zipWithNames = warn
     "lib.zipWithNames is a deprecated alias of lib.zipAttrsWithNames." zipAttrsWithNames;
diff --git a/lib/default.nix b/lib/default.nix
index c95f2a88a3e8..b923744fb3cd 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -90,7 +90,7 @@ let
       getBin getLib getStatic getDev getInclude getMan chooseDevOutputs zipWithNames zip
       recurseIntoAttrs dontRecurseIntoAttrs cartesianProduct cartesianProductOfSets
       mapCartesianProduct updateManyAttrsByPath listToAttrs hasAttr getAttr isAttrs intersectAttrs removeAttrs
-      replaceWithPlaceholder getPlaceholderReplacements;
+      replaceWithPlaceholder getPlaceholderReplacements getLoadCredentials updateToLoadCredentials;
     inherit (self.lists) singleton forEach map foldr fold foldl foldl' imap0 imap1
       filter ifilter0 concatMap flatten remove findSingle findFirst any all count
       optional optionals toList range replicate partition zipListsWith zipLists
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index e9383dd0f262..60f6c578835d 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -59,6 +59,7 @@ let
     getExe
     getExe'
     getLicenseFromSpdxIdOr
+    getLoadCredentials
     getPlaceholderReplacements
     groupBy
     groupBy'
@@ -112,6 +113,7 @@ let
     toShellVars
     types
     updateManyAttrsByPath
+    updateToLoadCredentials
     versions
     xor
     ;
@@ -2630,4 +2632,33 @@ runTests {
           }
         );
   };
+
+  testGetLoadCredentials = {
+    expected = [
+      "a_a:/my/secret/location-a.txt"
+      "c:/my/secret/location-c.txt"
+    ];
+
+    expr = getLoadCredentials "_secret" {
+      a.a._secret = "/my/secret/location-a.txt";
+      b = "/something/else";
+      c._secret = "/my/secret/location-c.txt";
+    };
+  };
+
+  testUpdateToLoadCredentials = {
+    expected = {
+      a.a._secret = "$rootDir/a_a";
+      a.a.other = "other";
+      b = "/something/else";
+      c._secret = "$rootDir/c";
+    };
+
+    expr = updateToLoadCredentials "_secret" "$rootDir" {
+      a.a._secret = "/my/secret/location-a.txt";
+      a.a.other = "other";
+      b = "/something/else";
+      c._secret = "/my/secret/location-c.txt";
+    };
+  };
 }
diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
index a8c3d99f087f..3a0b1e52cfb0 100644
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -12,6 +12,7 @@ let
     getExe
     getName
     getPlaceholderReplacements
+    getLoadCredentials
     hasPrefix
     hasSuffix
     imap0
@@ -33,6 +34,7 @@ let
     replaceStrings
     stringToCharacters
     types
+    updateToLoadCredentials
     ;
 
   inherit (lib.strings) toJSON normalizePath escapeC;
@@ -316,7 +318,7 @@ utils = rec {
 
   systemdUtils = {
     lib = import ./systemd-lib.nix { inherit lib config pkgs utils; };
-    unitOptions = import ./systemd-unit-options.nix { inherit lib systemdUtils; };
+    unitOptions = import ./systemd-unit-options.nix { inherit lib systemdUtils utils; };
     types = import ./systemd-types.nix { inherit lib systemdUtils pkgs; };
     network = {
       units = import ./systemd-network-units.nix { inherit lib systemdUtils; };
@@ -421,11 +423,20 @@ utils = rec {
         inherit sourceField fileWithPlaceholders configLocation replacements;
       };
 
+  genConfigOutOfBandSystemd = { config, configLocation, generator, sourceField ? "_secret" }:
+    {
+      loadCredentials = getLoadCredentials sourceField config;
+      preStart = genConfigOutOfBand {
+        inherit configLocation generator sourceField;
+        config = updateToLoadCredentials sourceField "$CREDENTIALS_DIRECTORY" config;
+      };
+    };
+
   genConfigOutOfBandFormatAdapter = format:
     format.generate;
 
   genConfigOutOfBandGeneratorAdapter = generator: name: value:
-    pkgs.writeText "generator " (generator value);
+    pkgs.writeText "generator-${name}" (generator value);
 
   replacePlaceholdersScript = { sourceField, fileWithPlaceholders, configLocation, replacements }:
     let
diff --git a/nixos/tests/genconfigoutofband-test.nix b/nixos/tests/genconfigoutofband-test.nix
index f73dcddb813b..81cf597b58f7 100644
--- a/nixos/tests/genconfigoutofband-test.nix
+++ b/nixos/tests/genconfigoutofband-test.nix
@@ -125,10 +125,16 @@ let
       '';
     };
 
-    otherUserGroupTmpFiles = rec {
+    otherUserGroupTmpFiles = let
       configLocation = "/var/lib/outOfBandConfig/config.json";
 
-      inherit wantedConfig;
+      config = utils.genConfigOutOfBandSystemd {
+        config = userConfig;
+        inherit configLocation;
+        generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON { });
+      };
+    in {
+      inherit configLocation wantedConfig;
 
       waitForUnit = "outOfBand.service";
 
@@ -143,39 +149,8 @@ let
 
           serviceConfig.User = "nobody";
           serviceConfig.Group = "nobody";
-          serviceConfig.LoadCredential = [
-            "a-secret.txt:/run/secrets/a-secret.txt"
-            "b-secret.txt:/run/secrets/b-secret.txt"
-            "e-secret.txt:/run/secrets/e-secret.txt"
-          ];
-          preStart = utils.genConfigOutOfBand {
-            config = lib.attrsets.updateManyAttrsByPath [
-              {
-                path = [
-                  "a"
-                  "a"
-                  "_secret"
-                ];
-                update = old: "$CREDENTIALS_DIRECTORY/a-secret.txt";
-              }
-              {
-                path = [
-                  "b"
-                  "_secret"
-                ];
-                update = old: "$CREDENTIALS_DIRECTORY/b-secret.txt";
-              }
-              {
-                path = [
-                  "e"
-                  "_secret"
-                ];
-                update = old: "$CREDENTIALS_DIRECTORY/e-secret.txt";
-              }
-            ] userConfig;
-            inherit configLocation;
-            generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON { });
-          };
+          serviceConfig.LoadCredential = config.loadCredentials;
+          preStart = config.preStart;
           script = "cat ${configLocation}";
         };
       };
@@ -185,7 +160,13 @@ let
       '';
     };
 
-    otherUserGroupStateDirectory = {
+    otherUserGroupStateDirectory = let
+      config = utils.genConfigOutOfBandSystemd {
+        config = userConfig;
+        configLocation = "$STATE_DIRECTORY/my config.json";
+        generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON { });
+      };
+    in {
       # Path with space on purpose!.
       # StateDirectory can't contain spaces.
       configLocation = "/var/lib/outOfBandConfig/my config.json";
@@ -205,39 +186,8 @@ let
           serviceConfig.User = "nobody";
           serviceConfig.Group = "nobody";
           serviceConfig.StateDirectory = "outOfBandConfig";
-          serviceConfig.LoadCredential = [
-            "a-secret.txt:/run/secrets/a-secret.txt"
-            "b-secret.txt:/run/secrets/b-secret.txt"
-            "e-secret.txt:/run/secrets/e-secret.txt"
-          ];
-          preStart = utils.genConfigOutOfBand {
-            config = lib.attrsets.updateManyAttrsByPath [
-              {
-                path = [
-                  "a"
-                  "a"
-                  "_secret"
-                ];
-                update = old: "$CREDENTIALS_DIRECTORY/a-secret.txt";
-              }
-              {
-                path = [
-                  "b"
-                  "_secret"
-                ];
-                update = old: "$CREDENTIALS_DIRECTORY/b-secret.txt";
-              }
-              {
-                path = [
-                  "e"
-                  "_secret"
-                ];
-                update = old: "$CREDENTIALS_DIRECTORY/e-secret.txt";
-              }
-            ] userConfig;
-            configLocation = "$STATE_DIRECTORY/my config.json";
-            generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON { });
-          };
+          serviceConfig.LoadCredential = config.loadCredentials;
+          preStart = config.preStart;
           script = "cat \"$STATE_DIRECTORY/my config.json\"";
         };
       };
@@ -247,7 +197,13 @@ let
       '';
     };
 
-    dynamicUser = {
+    dynamicUser = let
+      config = utils.genConfigOutOfBandSystemd {
+        config = userConfig;
+        configLocation = "$STATE_DIRECTORY/config.json";
+        generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON { });
+      };
+    in {
       configLocation = "/var/lib/private/outOfBandConfig/config.json";
 
       inherit wantedConfig;
@@ -255,9 +211,6 @@ let
       waitForUnit = "outOfBand.service";
 
       nodeConfig = {
-        # # Needed so that the testScript can fine the config file.
-        # systemd.tmpfiles.rules = [ "d /var/lib/outOfBandConfig 0770 nobody nobody" ];
-
         systemd.services.outOfBand = {
           wantedBy = [ "sysinit.target" ];
           after = [ "sysinit.target" ];
@@ -267,40 +220,12 @@ let
 
           serviceConfig.DynamicUser = true;
           serviceConfig.StateDirectory = "outOfBandConfig";
-          serviceConfig.LoadCredential = [
-            "a-secret.txt:/run/secrets/a-secret.txt"
-            "b-secret.txt:/run/secrets/b-secret.txt"
-            "e-secret.txt:/run/secrets/e-secret.txt"
-          ];
-          preStart = utils.genConfigOutOfBand {
-            config = lib.attrsets.updateManyAttrsByPath [
-              {
-                path = [
-                  "a"
-                  "a"
-                  "_secret"
-                ];
-                update = old: "$CREDENTIALS_DIRECTORY/a-secret.txt";
-              }
-              {
-                path = [
-                  "b"
-                  "_secret"
-                ];
-                update = old: "$CREDENTIALS_DIRECTORY/b-secret.txt";
-              }
-              {
-                path = [
-                  "e"
-                  "_secret"
-                ];
-                update = old: "$CREDENTIALS_DIRECTORY/e-secret.txt";
-              }
-            ] userConfig;
-            configLocation = "$STATE_DIRECTORY/config.json";
-            generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON { });
-          };
-          script = "cat $STATE_DIRECTORY/config.json";
+          serviceConfig.LoadCredential = config.loadCredentials;
+          preStart = config.preStart;
+          script = ''
+            echo $STATE_DIRECTORY/config.json
+            cat $STATE_DIRECTORY/config.json
+          '';
         };
       };
 
@@ -308,7 +233,6 @@ let
         gotConfig = json.loads(gotConfig)
       '';
     };
-
   };
 
   mkTest =
@@ -350,9 +274,11 @@ let
             else
               ''
                 machine.wait_for_unit("${waitForUnit}")
+                print(machine.succeed("systemctl cat ${waitForUnit}"))
               ''
           )
           + ''
+            print(machine.succeed("ls -l '${configLocation}'"))
             gotConfig = machine.succeed("cat '${configLocation}'")
             print(gotConfig)
             ${pythonParseFile}
