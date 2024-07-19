From: "ibizaman" <ibizapeanut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] add support for systemd with user and dynamic user
Date: Fri, 19 Jul 2024 16:06:47 +0000
Message-ID: <328472.patch.e109505674e9@nixpkgs.nixlore.dev>
In-Reply-To: <328472@nixpkgs.nixlore.dev>
References: <328472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328472/commits/e109505674e92cc914140541643b713c4dad9921
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test_driver/machine.py |   2 +-
 nixos/lib/utils.nix                          |   8 +-
 nixos/tests/genconfigoutofband-test.nix      | 240 ++++++++++++++++---
 3 files changed, 211 insertions(+), 39 deletions(-)

diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
index 3a1d5bc1be76..ff8a789131ea 100644
--- a/nixos/lib/test-driver/test_driver/machine.py
+++ b/nixos/lib/test-driver/test_driver/machine.py
@@ -740,7 +740,7 @@ class Machine:
         """
 
         def check_file(_: Any) -> bool:
-            status, _ = self.execute(f"test -e {filename}")
+            status, _ = self.execute(f'test -e "{filename}"')
             return status == 0
 
         with self.nested(f"waiting for file '{filename}'"):
diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
index cff3786684ca..7916687d0cad 100644
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -438,7 +438,7 @@ utils = rec {
       replaceSecret = pattern: args:
         ''
           ${getExe pkgs.replace-secret} \
-            ${pattern} ${args.${sourceField}} ${configLocation} \
+            ${pattern} "${args.${sourceField}}" "${configLocation}" \
             --prefix="${args.prefix}" \
             --suffix="${args.suffix}" \
             --prefix-if-not-present="${args.prefixIfNotPresent}" \
@@ -448,9 +448,9 @@ utils = rec {
       ''
       set -euo pipefail
 
-      mkdir -p $(dirname ${configLocation})
-      rm -f ${configLocation}
-      install -Dm600 ${fileWithPlaceholders} ${configLocation}
+      test -d "$(dirname "${configLocation}")" || mkdir -p "$(dirname "${configLocation}")"
+      rm -f "${configLocation}"
+      install -Dm600 "${fileWithPlaceholders}" "${configLocation}"
       ''
       + concatStringsSep "\n" (mapAttrsToList replaceSecret replacements);
 };
diff --git a/nixos/tests/genconfigoutofband-test.nix b/nixos/tests/genconfigoutofband-test.nix
index a194411a8502..7908a98765bf 100644
--- a/nixos/tests/genconfigoutofband-test.nix
+++ b/nixos/tests/genconfigoutofband-test.nix
@@ -2,25 +2,30 @@
 , config ? {}
 , pkgs ? import ../.. { inherit system config; }
 , lib ? pkgs.lib
-, testing ? import ../lib/testing-python.nix { inherit system pkgs; }
 }:
 
 let
-  inherit (import ../lib/testing-python.nix { inherit system pkgs; }) makeTest;
   utils = import ../lib/utils.nix { inherit lib config pkgs; };
 
-  aSecret = pkgs.writeText "a-secret.txt" "Secret of A";
-  bSecret = pkgs.writeText "b-secret.txt" "Secret of B";
-  eSecret = pkgs.writeText "e-secret.txt" "prefix-abc";
+  writeSecretScript = name: value: ''
+    mkdir -p /run/secrets
+    touch /run/secrets/${name}
+    chmod 700 /run/secrets/${name}
+    echo "${value}" > /run/secrets/${name}
+  '';
+
+  aSecret = writeSecretScript "a-secret.txt" "Secret of A";
+  bSecret = writeSecretScript "b-secret.txt" "Secret of B";
+  eSecret = writeSecretScript "e-secret.txt" "prefix-abc";
 
   userConfig = {
-    a.a._secret = aSecret;
-    b._secret = bSecret;
+    a.a._secret = "/run/secrets/a-secret.txt";
+    b._secret = "/run/secrets/b-secret.txt";
     b.prefix = "prefix-";
     b.suffix = "-suffix";
     c = "not secret C";
     d.d = "not secret D";
-    e._secret = eSecret;
+    e._secret = "/run/secrets/e-secret.txt";
     e.prefixIfNotPresent = "prefix-";
     e.suffixIfNotPresent = "-suffix";
   };
@@ -34,17 +39,20 @@ let
   };
 
   tests = {
-    replacePlaceholdersScriptJSONTest = rec {
-      configLocation = "/var/lib/config.json";
+    replacePlaceholdersScriptJSON = rec {
+      # Path with space on purpose!
+      configLocation = "/var/lib/my config.json";
 
       inherit wantedConfig;
 
-      script = utils.replacePlaceholdersScript {
-        sourceField = "_secret";
-        fileWithPlaceholders = pkgs.writeText "config.yaml.template"
-          (lib.generators.toJSON {} (lib.replaceWithPlaceholder "_secret" userConfig));
-        inherit configLocation;
-        replacements = lib.getPlaceholderReplacements "_secret" userConfig;
+      nodeConfig = {
+        system.activationScripts.genOutOfBand = pkgs.stringsWithDeps.stringAfter [ "aSecret" "bSecret" "eSecret" ] (utils.replacePlaceholdersScript {
+          sourceField = "_secret";
+          fileWithPlaceholders = pkgs.writeText "config.yaml.template"
+            (lib.generators.toJSON {} (lib.replaceWithPlaceholder "_secret" userConfig));
+          inherit configLocation;
+          replacements = lib.getPlaceholderReplacements "_secret" userConfig;
+        });
       };
 
       pythonParseFile = ''
@@ -52,15 +60,17 @@ let
       '';
     };
 
-    genConfigOutOfBandJSONFormat = rec {
+    jsonFormat = rec {
       configLocation = "/var/lib/config.json";
 
       inherit wantedConfig;
 
-      script = utils.genConfigOutOfBand {
-        config = userConfig;
-        inherit configLocation;
-        generator = utils.genConfigOutOfBandFormatAdapter (pkgs.formats.json {});
+      nodeConfig = {
+        system.activationScripts.genOutOfBand = pkgs.stringsWithDeps.stringAfter [ "aSecret" "bSecret" "eSecret" ] (utils.genConfigOutOfBand {
+          config = userConfig;
+          inherit configLocation;
+          generator = utils.genConfigOutOfBandFormatAdapter (pkgs.formats.json {});
+        });
       };
 
       pythonParseFile = ''
@@ -68,30 +78,191 @@ let
       '';
     };
 
-    genConfigOutOfBandJSONGen = rec {
+    jsonGen = rec {
       configLocation = "/var/lib/config.json";
 
       inherit wantedConfig;
 
-      script = utils.genConfigOutOfBand {
-        config = userConfig;
-        inherit configLocation;
-        generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON {});
+      nodeConfig = {
+        system.activationScripts.genOutOfBand = pkgs.stringsWithDeps.stringAfter [ "aSecret" "bSecret" "eSecret" ] (utils.genConfigOutOfBand {
+          config = userConfig;
+          inherit configLocation;
+          generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON {});
+        });
+      };
+
+      pythonParseFile = ''
+        gotConfig = json.loads(gotConfig)
+      '';
+    };
+
+    otherUserGroupTmpFiles = rec {
+      configLocation = "/var/lib/outOfBandConfig/config.json";
+
+      inherit wantedConfig;
+
+      waitForUnit = "outOfBand.service";
+
+      nodeConfig = {
+        systemd.tmpfiles.rules = [ "d /var/lib/outOfBandConfig 0770 nobody nobody" ];
+        systemd.services.outOfBand = {
+          wantedBy = [ "sysinit.target" ];
+          after = [ "sysinit.target" ];
+          unitConfig.DefaultDependencies = false;
+          serviceConfig.Type = "oneshot";
+          serviceConfig.RemainAfterExit = true;
+
+          serviceConfig.User = "nobody";
+          serviceConfig.Group = "nobody";
+          serviceConfig.LoadCredential = [
+            "a-secret.txt:/run/secrets/a-secret.txt"
+            "b-secret.txt:/run/secrets/b-secret.txt"
+            "e-secret.txt:/run/secrets/e-secret.txt"
+          ];
+          preStart = utils.genConfigOutOfBand {
+            config = lib.attrsets.updateManyAttrsByPath [
+              {
+                path = [ "a" "a" "_secret" ];
+                update = old: "$CREDENTIALS_DIRECTORY/a-secret.txt"; 
+              }
+              {
+                path = [ "b" "_secret" ];
+                update = old: "$CREDENTIALS_DIRECTORY/b-secret.txt"; 
+              }
+              {
+                path = [ "e" "_secret" ];
+                update = old: "$CREDENTIALS_DIRECTORY/e-secret.txt"; 
+              }
+            ] userConfig;
+            inherit configLocation;
+            generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON {});
+          };
+          script = "cat ${configLocation}";
+        };
+      };
+
+      pythonParseFile = ''
+        gotConfig = json.loads(gotConfig)
+      '';
+    };
+
+    otherUserGroupStateDirectory = {
+      # Path with space on purpose!.
+      # StateDirectory can't contain spaces.
+      configLocation = "/var/lib/outOfBandConfig/my config.json";
+
+      inherit wantedConfig;
+
+      waitForUnit = "outOfBand.service";
+
+      nodeConfig = {
+        systemd.services.outOfBand = {
+          wantedBy = [ "sysinit.target" ];
+          after = [ "sysinit.target" ];
+          unitConfig.DefaultDependencies = false;
+          serviceConfig.Type = "oneshot";
+          serviceConfig.RemainAfterExit = true;
+
+          serviceConfig.User = "nobody";
+          serviceConfig.Group = "nobody";
+          serviceConfig.StateDirectory = "outOfBandConfig";
+          serviceConfig.LoadCredential = [
+            "a-secret.txt:/run/secrets/a-secret.txt"
+            "b-secret.txt:/run/secrets/b-secret.txt"
+            "e-secret.txt:/run/secrets/e-secret.txt"
+          ];
+          preStart = utils.genConfigOutOfBand {
+            config = lib.attrsets.updateManyAttrsByPath [
+              {
+                path = [ "a" "a" "_secret" ];
+                update = old: "$CREDENTIALS_DIRECTORY/a-secret.txt"; 
+              }
+              {
+                path = [ "b" "_secret" ];
+                update = old: "$CREDENTIALS_DIRECTORY/b-secret.txt"; 
+              }
+              {
+                path = [ "e" "_secret" ];
+                update = old: "$CREDENTIALS_DIRECTORY/e-secret.txt"; 
+              }
+            ] userConfig;
+            configLocation = "$STATE_DIRECTORY/my config.json";
+            generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON {});
+          };
+          script = "cat \"$STATE_DIRECTORY/my config.json\"";
+        };
+      };
+
+      pythonParseFile = ''
+        gotConfig = json.loads(gotConfig)
+      '';
+    };
+
+
+    dynamicUser = {
+      configLocation = "/var/lib/private/outOfBandConfig/config.json";
+
+      inherit wantedConfig;
+
+      waitForUnit = "outOfBand.service";
+
+      nodeConfig = {
+        # # Needed so that the testScript can fine the config file.
+        # systemd.tmpfiles.rules = [ "d /var/lib/outOfBandConfig 0770 nobody nobody" ];
+
+        systemd.services.outOfBand = {
+          wantedBy = [ "sysinit.target" ];
+          after = [ "sysinit.target" ];
+          unitConfig.DefaultDependencies = false;
+          serviceConfig.Type = "oneshot";
+          serviceConfig.RemainAfterExit = true; # Allows wait_for_unit to work.
+
+          serviceConfig.DynamicUser = true;
+          serviceConfig.StateDirectory = "outOfBandConfig";
+          serviceConfig.LoadCredential = [
+            "a-secret.txt:/run/secrets/a-secret.txt"
+            "b-secret.txt:/run/secrets/b-secret.txt"
+            "e-secret.txt:/run/secrets/e-secret.txt"
+          ];
+          preStart = utils.genConfigOutOfBand {
+            config = lib.attrsets.updateManyAttrsByPath [
+              {
+                path = [ "a" "a" "_secret" ];
+                update = old: "$CREDENTIALS_DIRECTORY/a-secret.txt"; 
+              }
+              {
+                path = [ "b" "_secret" ];
+                update = old: "$CREDENTIALS_DIRECTORY/b-secret.txt"; 
+              }
+              {
+                path = [ "e" "_secret" ];
+                update = old: "$CREDENTIALS_DIRECTORY/e-secret.txt"; 
+              }
+            ] userConfig;
+            configLocation = "$STATE_DIRECTORY/config.json";
+            generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON {});
+          };
+          script = "cat $STATE_DIRECTORY/config.json";
+        };
       };
 
       pythonParseFile = ''
         gotConfig = json.loads(gotConfig)
       '';
     };
+
+
   };
 
-  mkTest = name: { configLocation, wantedConfig, script, pythonParseFile }:
+  mkTest = name: { configLocation, wantedConfig, nodeConfig, pythonParseFile, waitForUnit ? null }:
     import ./make-test-python.nix ({ pkgs, ... }: {
       inherit name;
       meta.maintainers = with pkgs.lib.maintainers; [ ibizaman ];
-      nodes.machine = {
-        system.activationScripts.genOutOfBand = script;
-      };
+      nodes.machine = lib.mkMerge [{
+        system.activationScripts.aSecret = aSecret;
+        system.activationScripts.bSecret = bSecret;
+        system.activationScripts.eSecret = eSecret;
+      } nodeConfig];
 
       testScript = ''
         import json
@@ -101,9 +272,10 @@ let
         wantedConfig = json.loads('${lib.generators.toJSON {} wantedConfig}')
 
         machine.wait_for_file("${configLocation}")
-        print(machine.succeed("cat ${pkgs.writeText "replaceInTemplate" script}"))
-
-        gotConfig = machine.succeed("cat ${configLocation}")
+      '' + (if waitForUnit == null then "" else ''
+        machine.wait_for_unit("${waitForUnit}")
+      '') + ''
+        gotConfig = machine.succeed("cat '${configLocation}'")
         print(gotConfig)
         ${pythonParseFile}
 
@@ -114,4 +286,4 @@ let
     });
 in
 
-builtins.mapAttrs (k: v: mkTest k v) tests
+builtins.mapAttrs mkTest tests
