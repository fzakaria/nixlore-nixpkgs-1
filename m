From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] format
Date: Wed, 26 Mar 2025 09:32:30 +0000
Message-ID: <393345.patch.cd93c5963651@nixpkgs.nixlore.dev>
In-Reply-To: <393345@nixpkgs.nixlore.dev>
References: <393345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393345/commits/cd93c596365171122edf1c1e51c53c472fc2d03f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/service/portable/service.nix       | 33 +++++---
 .../modules/system/service/portable/test.nix  | 18 ++--
 .../system/service/systemd/service.nix        | 36 ++++----
 .../modules/system/service/systemd/system.nix | 82 ++++++++++---------
 nixos/modules/system/service/systemd/test.nix | 73 +++++++++++------
 5 files changed, 138 insertions(+), 104 deletions(-)

diff --git a/nixos/modules/system/service/portable/service.nix b/nixos/modules/system/service/portable/service.nix
index 76c0441ab3a0..58772320abb6 100644
--- a/nixos/modules/system/service/portable/service.nix
+++ b/nixos/modules/system/service/portable/service.nix
@@ -1,15 +1,20 @@
-{ lib, config, options, ... }:
+{
+  lib,
+  config,
+  options,
+  ...
+}:
 let
   inherit (lib) mkOption types;
   pathOrStr = types.coercedTo types.path (x: "${x}") types.str;
   program =
-    types.coercedTo
-      (types.package // {
+    types.coercedTo (
+      types.package
+      // {
         # require mainProgram for this conversion
-        check = v: v.type or null == "derivation" && v?meta.mainProgram;
-      })
-      lib.getExe
-      pathOrStr
+        check = v: v.type or null == "derivation" && v ? meta.mainProgram;
+      }
+    ) lib.getExe pathOrStr
     // {
       description = "main program, path or command";
       descriptionClass = "conjunction";
@@ -18,11 +23,13 @@ in
 {
   options = {
     services = mkOption {
-      type = types.attrsOf (types.submoduleWith {
-        modules = [
-          ./service.nix
-        ];
-      });
+      type = types.attrsOf (
+        types.submoduleWith {
+          modules = [
+            ./service.nix
+          ];
+        }
+      );
       description = ''
         A collection of [modular services](https://nixos.org/manual/nixos/unstable/#modular-services) that are configured in one go.
 
@@ -44,7 +51,7 @@ in
         description = ''
           Arguments to pass to the `executable`.
         '';
-        default = [];
+        default = [ ];
       };
     };
   };
diff --git a/nixos/modules/system/service/portable/test.nix b/nixos/modules/system/service/portable/test.nix
index 82f2cdba1628..b4a29122fca7 100644
--- a/nixos/modules/system/service/portable/test.nix
+++ b/nixos/modules/system/service/portable/test.nix
@@ -32,7 +32,9 @@ let
       };
       service3 = {
         process = {
-          executable = dummyPkg "cowsay-ng" // { meta.mainProgram = "cowsay"; };
+          executable = dummyPkg "cowsay-ng" // {
+            meta.mainProgram = "cowsay";
+          };
           args = [ "!" ];
         };
       };
@@ -43,12 +45,14 @@ let
     modules = [
       {
         options.services = mkOption {
-          type = types.attrsOf (types.submoduleWith {
-            class = "service";
-            modules = [
-              ./service.nix
-            ];
-          });
+          type = types.attrsOf (
+            types.submoduleWith {
+              class = "service";
+              modules = [
+                ./service.nix
+              ];
+            }
+          );
         };
       }
       exampleConfig
diff --git a/nixos/modules/system/service/systemd/service.nix b/nixos/modules/system/service/systemd/service.nix
index 01698f784e44..bf5473e04caf 100644
--- a/nixos/modules/system/service/systemd/service.nix
+++ b/nixos/modules/system/service/systemd/service.nix
@@ -5,8 +5,8 @@ in
 {
   imports = [
     ../portable/service.nix
-    (lib.mkAliasOptionModule ["systemd" "service"] ["systemd" "services" ""])
-    (lib.mkAliasOptionModule ["systemd" "socket"] ["systemd" "sockets" ""])
+    (lib.mkAliasOptionModule [ "systemd" "service" ] [ "systemd" "services" "" ])
+    (lib.mkAliasOptionModule [ "systemd" "socket" ] [ "systemd" "sockets" "" ])
   ];
   options = {
     systemd.services = mkOption {
@@ -19,14 +19,14 @@ in
         This means that the module has not been combined with the system configuration yet, no values can be read from this option.
         What you can do instead is define a module that reads from the module arguments (such as `config`) that are available when the module is merged into the system configuration.
       '';
-      type =
-        types.lazyAttrsOf
-          (types.deferredModuleWith {
-            staticModules = [
-              # TODO: Add modules for the purpose of generating documentation?
-            ];
-          });
-      default = {};
+      type = types.lazyAttrsOf (
+        types.deferredModuleWith {
+          staticModules = [
+            # TODO: Add modules for the purpose of generating documentation?
+          ];
+        }
+      );
+      default = { };
     };
     systemd.sockets = mkOption {
       description = ''
@@ -35,18 +35,20 @@ in
         See {option}`systemd.services`.
       '';
       type = types.lazyAttrsOf types.deferredModule;
-      default = {};
+      default = { };
     };
 
     # Also import systemd logic into sub-services
     # extends the portable `services` option
     services = mkOption {
-      type = types.attrsOf (types.submoduleWith {
-        class = "service";
-        modules = [
-          ./service.nix
-        ];
-      });
+      type = types.attrsOf (
+        types.submoduleWith {
+          class = "service";
+          modules = [
+            ./service.nix
+          ];
+        }
+      );
     };
   };
   config = {
diff --git a/nixos/modules/system/service/systemd/system.nix b/nixos/modules/system/service/systemd/system.nix
index 5c6e544ea963..24ea41d77cca 100644
--- a/nixos/modules/system/service/systemd/system.nix
+++ b/nixos/modules/system/service/systemd/system.nix
@@ -1,28 +1,34 @@
-{ lib, config, pkgs, ... }:
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
 
 let
   inherit (lib) concatMapAttrs mkOption types;
 
-  dash = before: after:
-    if after == ""
-    then before
-    else if before == ""
-    then after
-    else "${before}-${after}";
+  dash =
+    before: after:
+    if after == "" then
+      before
+    else if before == "" then
+      after
+    else
+      "${before}-${after}";
 
-  makeUnits = unitType: prefix: service:
-    concatMapAttrs
-      (unitName: unitModule: {
-        "${dash prefix unitName}" = { ... }: {
+  makeUnits =
+    unitType: prefix: service:
+    concatMapAttrs (unitName: unitModule: {
+      "${dash prefix unitName}" =
+        { ... }:
+        {
           imports = [ unitModule ];
         };
-      })
-      service.systemd.${unitType}
-    // concatMapAttrs
-      (subServiceName: subService:
-        makeUnits unitType (dash prefix subServiceName) subService
-      )
-      service.services;
+    }) service.systemd.${unitType}
+    // concatMapAttrs (
+      subServiceName: subService: makeUnits unitType (dash prefix subServiceName) subService
+    ) service.services;
 in
 {
   # First half of the magic: mix systemd logic into the otherwise abstract services
@@ -31,16 +37,18 @@ in
       description = ''
         A collection of NixOS [modular services](https://nixos.org/manual/nixos/unstable/#modular-services) that are configured as systemd services.
       '';
-      type = types.attrsOf (types.submoduleWith {
-        class = "service";
-        modules = [
-          ./service.nix
-        ];
-        specialArgs = {
-          # perhaps: features."systemd" = { };
-          inherit pkgs;
-        };
-      });
+      type = types.attrsOf (
+        types.submoduleWith {
+          class = "service";
+          modules = [
+            ./service.nix
+          ];
+          specialArgs = {
+            # perhaps: features."systemd" = { };
+            inherit pkgs;
+          };
+        }
+      );
       default = { };
       visible = "shallow";
     };
@@ -48,18 +56,12 @@ in
 
   # Second half of the magic: siphon units that were defined in isolation to the system
   config = {
-    systemd.services =
-      concatMapAttrs
-        (serviceName: topLevelService:
-          makeUnits "services" serviceName topLevelService
-        )
-        config.system.services;
+    systemd.services = concatMapAttrs (
+      serviceName: topLevelService: makeUnits "services" serviceName topLevelService
+    ) config.system.services;
 
-    systemd.sockets =
-      concatMapAttrs
-        (serviceName: topLevelService:
-          makeUnits "sockets" serviceName topLevelService
-        )
-        config.system.services;
+    systemd.sockets = concatMapAttrs (
+      serviceName: topLevelService: makeUnits "sockets" serviceName topLevelService
+    ) config.system.services;
   };
 }
diff --git a/nixos/modules/system/service/systemd/test.nix b/nixos/modules/system/service/systemd/test.nix
index 76eaebe19069..b393763edbe5 100644
--- a/nixos/modules/system/service/systemd/test.nix
+++ b/nixos/modules/system/service/systemd/test.nix
@@ -1,54 +1,73 @@
 # Run:
 #   nix-build -A nixosTests.modularService
 
-{ evalSystem, runCommand, hello, ... }:
+{
+  evalSystem,
+  runCommand,
+  hello,
+  ...
+}:
 
 let
-  machine = evalSystem ({ lib, ... }: {
+  machine = evalSystem (
+    { lib, ... }:
+    {
 
-    # Test input
+      # Test input
 
-    system.services.foo = {
-      process = {
-        executable = hello;
-        args = [ "--greeting" "hoi" ];
-      };
-    };
-    system.services.bar = {
-      process = {
-        executable = hello;
-        args = [ "--greeting" "hoi" ];
-      };
-      systemd.service = {
-        serviceConfig.X-Bar = "lol crossbar whatever";
+      system.services.foo = {
+        process = {
+          executable = hello;
+          args = [
+            "--greeting"
+            "hoi"
+          ];
+        };
       };
-      services.db = {
+      system.services.bar = {
         process = {
           executable = hello;
-          args = [ "--greeting" "Hi, I'm a database, would you believe it" ];
+          args = [
+            "--greeting"
+            "hoi"
+          ];
         };
         systemd.service = {
-          serviceConfig.RestartSec = "42";
+          serviceConfig.X-Bar = "lol crossbar whatever";
+        };
+        services.db = {
+          process = {
+            executable = hello;
+            args = [
+              "--greeting"
+              "Hi, I'm a database, would you believe it"
+            ];
+          };
+          systemd.service = {
+            serviceConfig.RestartSec = "42";
+          };
         };
       };
-    };
 
-    # irrelevant stuff
-    system.stateVersion = "25.05";
-    fileSystems."/".device = "/test/dummy";
-    boot.loader.grub.enable = false;
-  });
+      # irrelevant stuff
+      system.stateVersion = "25.05";
+      fileSystems."/".device = "/test/dummy";
+      boot.loader.grub.enable = false;
+    }
+  );
 
   inherit (machine.config.system.build) toplevel;
 in
-  runCommand "test-modular-service-systemd-units" {
+runCommand "test-modular-service-systemd-units"
+  {
     passthru = {
       inherit
         machine
         toplevel
         ;
     };
-  } ''
+  }
+  ''
     echo ${toplevel}/etc/systemd/system/foo.service:
     cat -n ${toplevel}/etc/systemd/system/foo.service
     (
