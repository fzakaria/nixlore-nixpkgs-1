From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] nixos/servarr: add options and env-var functions
Date: Fri, 21 Feb 2025 21:45:36 +0000
Message-ID: <384052.patch.2542b9e428ab@nixpkgs.nixlore.dev>
In-Reply-To: <384052@nixpkgs.nixlore.dev>
References: <384052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384052/commits/2542b9e428abb552ac1915576edac707399954d7
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/servarr/settings-options.nix         | 88 +++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 nixos/modules/services/misc/servarr/settings-options.nix

diff --git a/nixos/modules/services/misc/servarr/settings-options.nix b/nixos/modules/services/misc/servarr/settings-options.nix
new file mode 100644
index 000000000000..007deba75425
--- /dev/null
+++ b/nixos/modules/services/misc/servarr/settings-options.nix
@@ -0,0 +1,88 @@
+{ lib, pkgs }:
+{
+  mkServarrSettingsOptions =
+    name: port:
+    lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = (pkgs.formats.ini { }).type;
+        options = {
+          update = {
+            mechanism = lib.mkOption {
+              type =
+                with lib.types;
+                nullOr (enum [
+                  "external"
+                  "builtIn"
+                  "script"
+                ]);
+              description = "which update mechanism to use";
+              default = "external";
+            };
+            automatically = lib.mkOption {
+              type = lib.types.bool;
+              description = "Automatically download and install updates.";
+              default = false;
+            };
+          };
+          server = {
+            port = lib.mkOption {
+              type = lib.types.int;
+              description = "Port Number";
+              default = port;
+            };
+          };
+          log = {
+            analyticsEnabled = lib.mkOption {
+              type = lib.types.bool;
+              description = "Send Anonymous Usage Data";
+              default = false;
+            };
+          };
+        };
+      };
+      example = lib.options.literalExpression ''
+        {
+          update.mechanism = "internal";
+          server = {
+            urlbase = "localhost";
+            port = ${toString port};
+            bindaddress = "*";
+          };
+        }
+      '';
+      default = { };
+      description = ''
+        Attribute set of arbitrary config options.
+        Please consult the documentation at the [wiki](https://wiki.servarr.com/useful-tools#using-environment-variables-for-config).
+
+        WARNING: this configuration is stored in the world-readable Nix store!
+        For secrets use [](#opt-services.${name}.environmentFiles).
+      '';
+    };
+
+  mkServarrEnvironmentFiles =
+    name:
+    lib.mkOption {
+      type = lib.types.listOf lib.types.path;
+      default = [ ];
+      description = ''
+        Environment file to pass secret configuration values.
+        Each line must follow the `${lib.toUpper name}__SECTION__KEY=value` pattern.
+        Please consult the documentation at the [wiki](https://wiki.servarr.com/useful-tools#using-environment-variables-for-config).
+      '';
+    };
+
+  mkServarrSettingsEnvVars =
+    name: settings:
+    lib.pipe settings [
+      (lib.mapAttrsRecursive (
+        path: value:
+        lib.optionalAttrs (value != null) {
+          name = lib.toUpper "${name}__${lib.concatStringsSep "__" path}";
+          value = toString (if lib.isBool value then lib.boolToString value else value);
+        }
+      ))
+      (lib.collect (x: lib.isString x.name or false && lib.isString x.value or false))
+      lib.listToAttrs
+    ];
+}
