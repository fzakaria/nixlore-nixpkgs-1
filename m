From: "ibizaman" <ibizapeanut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] fmt file
Date: Fri, 19 Jul 2024 16:06:51 +0000
Message-ID: <328472.patch.c459faa1188f@nixpkgs.nixlore.dev>
In-Reply-To: <328472@nixpkgs.nixlore.dev>
References: <328472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328472/commits/c459faa1188fd7ba3354781cee8e9d85d8447348
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/genconfigoutofband-test.nix | 301 +++++++++++++-----------
 1 file changed, 167 insertions(+), 134 deletions(-)

diff --git a/nixos/tests/genconfigoutofband-test.nix b/nixos/tests/genconfigoutofband-test.nix
index 6f850bfba086..064f132ef347 100644
--- a/nixos/tests/genconfigoutofband-test.nix
+++ b/nixos/tests/genconfigoutofband-test.nix
@@ -42,7 +42,9 @@ let
   tests = {
     replacePlaceholdersScriptJSON = {
       # Path with space on purpose!
-      configs = { "/var/lib/my config.json" = wantedConfig; };
+      configs = {
+        "/var/lib/my config.json" = wantedConfig;
+      };
 
       nodeConfig = {
         system.activationScripts.genOutOfBand =
@@ -70,7 +72,9 @@ let
     };
 
     jsonFormat = {
-      configs = { "/var/lib/config.json" = wantedConfig; };
+      configs = {
+        "/var/lib/config.json" = wantedConfig;
+      };
 
       nodeConfig = {
         system.activationScripts.genOutOfBand =
@@ -95,7 +99,9 @@ let
     };
 
     jsonGen = {
-      configs = { "/var/lib/config.json" = wantedConfig; };
+      configs = {
+        "/var/lib/config.json" = wantedConfig;
+      };
 
       nodeConfig = {
         system.activationScripts.genOutOfBand =
@@ -119,83 +125,93 @@ let
       '';
     };
 
-    otherUserGroupTmpFiles = let
-      configLocation = "/var/lib/outOfBandConfig/config.json";
-
-      config = utils.genConfigOutOfBandSystemd {
-        config = userConfig;
-        inherit configLocation;
-        generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON { });
-      };
-    in {
-      configs = { ${configLocation} = wantedConfig; };
-
-      waitForUnit = "outOfBand.service";
-
-      nodeConfig = {
-        systemd.tmpfiles.rules = [ "d /var/lib/outOfBandConfig 0770 nobody nobody" ];
-        systemd.services.outOfBand = {
-          wantedBy = [ "sysinit.target" ];
-          after = [ "sysinit.target" ];
-          unitConfig.DefaultDependencies = false;
-          serviceConfig.Type = "oneshot";
-          serviceConfig.RemainAfterExit = true;
+    otherUserGroupTmpFiles =
+      let
+        configLocation = "/var/lib/outOfBandConfig/config.json";
 
-          serviceConfig.User = "nobody";
-          serviceConfig.Group = "nobody";
-          serviceConfig.LoadCredential = config.loadCredentials;
-          preStart = config.preStart;
-          script = "cat ${configLocation}";
+        config = utils.genConfigOutOfBandSystemd {
+          config = userConfig;
+          inherit configLocation;
+          generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON { });
+        };
+      in
+      {
+        configs = {
+          ${configLocation} = wantedConfig;
         };
-      };
 
-      pythonParseFile = ''
-        gotConfig = json.loads(gotConfig)
-      '';
-    };
+        waitForUnit = "outOfBand.service";
+
+        nodeConfig = {
+          systemd.tmpfiles.rules = [ "d /var/lib/outOfBandConfig 0770 nobody nobody" ];
+          systemd.services.outOfBand = {
+            wantedBy = [ "sysinit.target" ];
+            after = [ "sysinit.target" ];
+            unitConfig.DefaultDependencies = false;
+            serviceConfig.Type = "oneshot";
+            serviceConfig.RemainAfterExit = true;
+
+            serviceConfig.User = "nobody";
+            serviceConfig.Group = "nobody";
+            serviceConfig.LoadCredential = config.loadCredentials;
+            preStart = config.preStart;
+            script = "cat ${configLocation}";
+          };
+        };
 
-    otherUserGroupStateDirectoryManual = let
-      config = utils.genConfigOutOfBandSystemd {
-        config = userConfig;
-        configLocation = "$STATE_DIRECTORY/my config.json";
-        generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON { });
+        pythonParseFile = ''
+          gotConfig = json.loads(gotConfig)
+        '';
       };
-    in {
-      # Path with space on purpose!.
-      # StateDirectory can't contain spaces.
-      configs = { "/var/lib/outOfBandConfig/my config.json" = wantedConfig; };
 
-      waitForUnit = "outOfBand.service";
-
-      nodeConfig = {
-        systemd.services.outOfBand = {
-          wantedBy = [ "sysinit.target" ];
-          after = [ "sysinit.target" ];
-          unitConfig.DefaultDependencies = false;
-          serviceConfig.Type = "oneshot";
-          serviceConfig.RemainAfterExit = true;
+    otherUserGroupStateDirectoryManual =
+      let
+        config = utils.genConfigOutOfBandSystemd {
+          config = userConfig;
+          configLocation = "$STATE_DIRECTORY/my config.json";
+          generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON { });
+        };
+      in
+      {
+        # Path with space on purpose!.
+        # StateDirectory can't contain spaces.
+        configs = {
+          "/var/lib/outOfBandConfig/my config.json" = wantedConfig;
+        };
 
-          serviceConfig.User = "nobody";
-          serviceConfig.Group = "nobody";
-          serviceConfig.StateDirectory = "outOfBandConfig";
-          serviceConfig.LoadCredential = config.loadCredentials;
-          preStart = config.preStart;
-          script = ''
-            echo "$STATE_DIRECTORY/my config.json"
-            cat "$STATE_DIRECTORY/my config.json"
-          '';
+        waitForUnit = "outOfBand.service";
+
+        nodeConfig = {
+          systemd.services.outOfBand = {
+            wantedBy = [ "sysinit.target" ];
+            after = [ "sysinit.target" ];
+            unitConfig.DefaultDependencies = false;
+            serviceConfig.Type = "oneshot";
+            serviceConfig.RemainAfterExit = true;
+
+            serviceConfig.User = "nobody";
+            serviceConfig.Group = "nobody";
+            serviceConfig.StateDirectory = "outOfBandConfig";
+            serviceConfig.LoadCredential = config.loadCredentials;
+            preStart = config.preStart;
+            script = ''
+              echo "$STATE_DIRECTORY/my config.json"
+              cat "$STATE_DIRECTORY/my config.json"
+            '';
+          };
         };
-      };
 
-      pythonParseFile = ''
-        gotConfig = json.loads(gotConfig)
-      '';
-    };
+        pythonParseFile = ''
+          gotConfig = json.loads(gotConfig)
+        '';
+      };
 
     otherUserGroupStateDirectoryModule = {
       # Path with space on purpose!.
       # StateDirectory can't contain spaces.
-      configs = { "/var/lib/outOfBandConfig/my config.json" = wantedConfig; };
+      configs = {
+        "/var/lib/outOfBandConfig/my config.json" = wantedConfig;
+      };
 
       waitForUnit = "outOfBand.service";
 
@@ -210,11 +226,13 @@ let
           serviceConfig.User = "nobody";
           serviceConfig.Group = "nobody";
           serviceConfig.StateDirectory = "outOfBandConfig";
-          outOfBandConfig = [{
-            name = "my config.json";
-            config = userConfig;
-            generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON { });
-          }];
+          outOfBandConfig = [
+            {
+              name = "my config.json";
+              config = userConfig;
+              generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON { });
+            }
+          ];
           script = ''
             echo "$STATE_DIRECTORY/my config.json"
             cat "$STATE_DIRECTORY/my config.json"
@@ -227,43 +245,49 @@ let
       '';
     };
 
-    dynamicUserManual = let
-      config = utils.genConfigOutOfBandSystemd {
-        config = userConfig;
-        configLocation = "$STATE_DIRECTORY/config.json";
-        generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON { });
-      };
-    in {
-      configs = { "/var/lib/private/outOfBandConfig/config.json" = wantedConfig; };
-
-      waitForUnit = "outOfBand.service";
-
-      nodeConfig = {
-        systemd.services.outOfBand = {
-          wantedBy = [ "sysinit.target" ];
-          after = [ "sysinit.target" ];
-          unitConfig.DefaultDependencies = false;
-          serviceConfig.Type = "oneshot";
-          serviceConfig.RemainAfterExit = true; # Allows wait_for_unit to work.
+    dynamicUserManual =
+      let
+        config = utils.genConfigOutOfBandSystemd {
+          config = userConfig;
+          configLocation = "$STATE_DIRECTORY/config.json";
+          generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON { });
+        };
+      in
+      {
+        configs = {
+          "/var/lib/private/outOfBandConfig/config.json" = wantedConfig;
+        };
 
-          serviceConfig.DynamicUser = true;
-          serviceConfig.StateDirectory = "outOfBandConfig";
-          serviceConfig.LoadCredential = config.loadCredentials;
-          preStart = config.preStart;
-          script = ''
-            echo $STATE_DIRECTORY/config.json
-            cat $STATE_DIRECTORY/config.json
-          '';
+        waitForUnit = "outOfBand.service";
+
+        nodeConfig = {
+          systemd.services.outOfBand = {
+            wantedBy = [ "sysinit.target" ];
+            after = [ "sysinit.target" ];
+            unitConfig.DefaultDependencies = false;
+            serviceConfig.Type = "oneshot";
+            serviceConfig.RemainAfterExit = true; # Allows wait_for_unit to work.
+
+            serviceConfig.DynamicUser = true;
+            serviceConfig.StateDirectory = "outOfBandConfig";
+            serviceConfig.LoadCredential = config.loadCredentials;
+            preStart = config.preStart;
+            script = ''
+              echo $STATE_DIRECTORY/config.json
+              cat $STATE_DIRECTORY/config.json
+            '';
+          };
         };
-      };
 
-      pythonParseFile = ''
-        gotConfig = json.loads(gotConfig)
-      '';
-    };
+        pythonParseFile = ''
+          gotConfig = json.loads(gotConfig)
+        '';
+      };
 
     dynamicUserModule = {
-      configs = { "/var/lib/outOfBandConfig/config.json" = wantedConfig; };
+      configs = {
+        "/var/lib/outOfBandConfig/config.json" = wantedConfig;
+      };
 
       waitForUnit = "outOfBand.service";
 
@@ -276,11 +300,13 @@ let
           serviceConfig.RemainAfterExit = true; # Allows wait_for_unit to work.
 
           serviceConfig.StateDirectory = "outOfBandConfig";
-          outOfBandConfig = [{
-            name = "config.json";
-            config = userConfig;
-            generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON { });
-          }];
+          outOfBandConfig = [
+            {
+              name = "config.json";
+              config = userConfig;
+              generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON { });
+            }
+          ];
           serviceConfig.DynamicUser = true;
           script = ''
             echo $STATE_DIRECTORY/config.json
@@ -313,17 +339,20 @@ let
           serviceConfig.RemainAfterExit = true; # Allows wait_for_unit to work.
 
           serviceConfig.StateDirectory = "outOfBandConfig";
-          outOfBandConfig = [{
-            name = "config1.json";
-            config = userConfig;
-            generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON { });
-          } {
-            name = "config2.json";
-            config = {
-              config2._secret = "/run/secrets/a-secret.txt";
-            };
-            generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON { });
-          }];
+          outOfBandConfig = [
+            {
+              name = "config1.json";
+              config = userConfig;
+              generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON { });
+            }
+            {
+              name = "config2.json";
+              config = {
+                config2._secret = "/run/secrets/a-secret.txt";
+              };
+              generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON { });
+            }
+          ];
           script = ''
             echo $STATE_DIRECTORY/config1.json
             cat $STATE_DIRECTORY/config1.json
@@ -368,9 +397,11 @@ let
             start_all()
 
           ''
-          + (lib.concatStringsSep "\n" (lib.mapAttrsToList (c: _: ''
-            machine.wait_for_file("${c}")
-          '') configs))
+          + (lib.concatStringsSep "\n" (
+            lib.mapAttrsToList (c: _: ''
+              machine.wait_for_file("${c}")
+            '') configs
+          ))
           + (
             if waitForUnit == null then
               ""
@@ -380,17 +411,19 @@ let
                 print(machine.succeed("systemctl cat ${waitForUnit}"))
               ''
           )
-          + (lib.concatStringsSep "\n" (lib.mapAttrsToList (c: wantedConfig: ''
-            print(machine.succeed("ls -l '${c}'"))
-            gotConfig = machine.succeed("cat '${c}'")
-            print(gotConfig)
-            ${pythonParseFile}
-
-            wantedConfig = json.loads('${lib.generators.toJSON { } wantedConfig}')
-
-            if wantedConfig != gotConfig:
-              raise Exception("\nwantedConfig: {}\n!= gotConfig: {}".format(wantedConfig, gotConfig))
-          '') configs));
+          + (lib.concatStringsSep "\n" (
+            lib.mapAttrsToList (c: wantedConfig: ''
+              print(machine.succeed("ls -l '${c}'"))
+              gotConfig = machine.succeed("cat '${c}'")
+              print(gotConfig)
+              ${pythonParseFile}
+
+              wantedConfig = json.loads('${lib.generators.toJSON { } wantedConfig}')
+
+              if wantedConfig != gotConfig:
+                raise Exception("\nwantedConfig: {}\n!= gotConfig: {}".format(wantedConfig, gotConfig))
+            '') configs
+          ));
       }
     );
 in
