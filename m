From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/26] nixos/auto-upgrade: run nixfmt
Date: Wed, 26 Feb 2025 01:37:49 +0000
Message-ID: <385143.patch.4e2110fc270a@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143/commits/4e2110fc270a4d2d838a956e4da2701d59525836
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/auto-upgrade.nix | 428 ++++++++++++++-------------
 1 file changed, 223 insertions(+), 205 deletions(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index 9288241ea0f5..85f584337005 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -10,18 +10,20 @@ let
   nixpkgs-cfg = config.nixpkgs;
   nixos-rebuild = "${config.system.build.nixos-rebuild}/bin/nixos-rebuild";
   upgradeFlag = if cfg.upgradeAll then "--upgrade-all" else "--upgrade";
-  upgradeScript = flags: pkgs.writeScript "upgrade-channels" ''
-    #!/bin/sh
-    set -euo pipefail
-
-    # Upgrade the channels if required, without spending any time building
-    ${nixos-rebuild} list-generations ${upgradeFlag} ${toString flags}
-
-    ${lib.optionalString (cfg.desync != {}) ''
-      # Upgrade the desync files
-      exec ${upgradeDesyncsPkg}/bin/nixos-upgrade-desyncs
-    ''}
-  '';
+  upgradeScript =
+    flags:
+    pkgs.writeScript "upgrade-channels" ''
+      #!/bin/sh
+      set -euo pipefail
+
+      # Upgrade the channels if required, without spending any time building
+      ${nixos-rebuild} list-generations ${upgradeFlag} ${toString flags}
+
+      ${lib.optionalString (cfg.desync != { }) ''
+        # Upgrade the desync files
+        exec ${upgradeDesyncsPkg}/bin/nixos-upgrade-desyncs
+      ''}
+    '';
   desyncFile = c: "/var/lib/nixos/desyncs/${lib.strings.escapeShellArg c}.nix";
   upgradeDesyncsPkg = pkgs.writeScriptBin "nixos-upgrade-desyncs" ''
     #!/bin/sh
@@ -31,27 +33,31 @@ let
 
     # Generate the new files
 
-    ${lib.concatMapStrings (c: let
-      file = desyncFile c;
-    in ''
-
-      # Upgrade ${file}
-      # There is no overlay nor configuration in the imports below.
-      # This is expected, as it evaluates the nixos configuration in exactly
-      # the same way as `nixos-rebuild` would have.
-      cp -f ${file} ${file}.old || true
-      ${pkgs.nix}/bin/nix-build \
-        -E '(import <nixpkgs/nixos> {})
-        .config.system.autoUpgrade.desync
-        .'${lib.strings.escapeShellArg (lib.strings.escapeNixString c)}'.desyncUpgradeScript' \
-        --out-link ${file} \
-        || \
-      ${pkgs.nix}/bin/nix-build \
-        -E '(import <nixpkgs/nixos> {})
-        .config.system.autoUpgrade.desync
-        .'${lib.strings.escapeShellArg (lib.strings.escapeNixString c)}'.upgradeFailedScript' \
-        --out-link ${file}
-    '') (lib.attrNames cfg.desync)}
+    ${lib.concatMapStrings (
+      c:
+      let
+        file = desyncFile c;
+      in
+      ''
+
+        # Upgrade ${file}
+        # There is no overlay nor configuration in the imports below.
+        # This is expected, as it evaluates the nixos configuration in exactly
+        # the same way as `nixos-rebuild` would have.
+        cp -f ${file} ${file}.old || true
+        ${pkgs.nix}/bin/nix-build \
+          -E '(import <nixpkgs/nixos> {})
+          .config.system.autoUpgrade.desync
+          .'${lib.strings.escapeShellArg (lib.strings.escapeNixString c)}'.desyncUpgradeScript' \
+          --out-link ${file} \
+          || \
+        ${pkgs.nix}/bin/nix-build \
+          -E '(import <nixpkgs/nixos> {})
+          .config.system.autoUpgrade.desync
+          .'${lib.strings.escapeShellArg (lib.strings.escapeNixString c)}'.upgradeFailedScript' \
+          --out-link ${file}
+      ''
+    ) (lib.attrNames cfg.desync)}
 
     # Check that the system configuration still builds properly
     if ${nixos-rebuild} build ${toString cfg.flags}; then
@@ -247,7 +253,7 @@ in
       };
 
       desync = lib.mkOption {
-        default = {};
+        default = { };
         description = ''
           A set of nixpkgs copies that can be updated independently of the main nixpkgs.
 
@@ -287,178 +293,190 @@ in
           ```
         '';
 
-        type = lib.types.attrsOf (lib.types.submodule ({ config, name, ... }: {
-          # Options for the end-user for configuring
-          options.defaultPath = lib.mkOption {
-            default = modulesPath + "/../..";
-            defaultText = "<Path of the nixpkgs evaluation the auto-upgrade module is part of>";
-            description = "Default path to use for the nixpkgs";
-            type = lib.types.path;
-          };
-
-          options.overlays = lib.mkOption {
-            default = [];
-            description = "Overlays to add to the nixpkgs evaluation for this desync";
-            # TODO: when upstreaming, factor out with the `overlayType` in nixos/modules/misc/nixpkgs.nix by putting it in lib/types.nix
-            type = lib.types.listOf (lib.mkOptionType {
-              name = "nixpkgs-overlay";
-              description = "nixpkgs overlay";
-              check = lib.isFunction;
-              merge = lib.mergeOneOption;
-            });
-          };
-
-          options.pkgsFor = lib.mkOption {
-            default = path: import path {
-              inherit (nixpkgs-cfg) config localSystem crossSystem;
-              overlays = config.overlays;
-            };
-            defaultText = ''
-              # Reuse the top-level nixpkgs configuration, except for overlays that would cause
-              # an infinite loop if a package from a desync were to be used in an overlay.
-              path: import path {
-                inherit (nixpkgs-cfg) config localSystem crossSystem;
-                overlays = config.system.autoUpgrade.desync.<name>.overlays;
-              }
-            '';
-            description = ''
-              The nixpkgs package set to attempt using.
-              It gets passed the path to the nixpkgs under test.
-
-              If the required builds pass with it, then the current nixpkgs will be saved
-              as a working version of nixpkgs.
-              If the required builds do not pass with it, then the current build will be
-              done with the last known working path of nixpkgs, still using this function.
-            '';
-            type = lib.types.functionTo lib.types.pkgs;
-          };
-
-          options.requireBuilds = lib.mkOption {
-            example = "pkgs: with pkgs; [ home-assistant matrix-synapse ]";
-            description = ''
-              The builds that must pass to consider this version of nixpkgs a working version.
-
-              If these builds do not pass, the last known working version of nixpkgs will be
-              used for it.
-            '';
-            type = lib.types.functionTo (lib.types.listOf lib.types.package);
-          };
-
-          options.maxDesyncAge = lib.mkOption {
-            default = 14;
-            description = ''
-              Maximum number of rebuilds and switches that a specific nixpkgs version can stay alive.
-
-              No limit if set to `null`.
-
-              This defaults to `14` in order to avoid packages silently becoming infinitely old with
-              this module simply enabled.
-            '';
-            type = lib.types.nullOr lib.types.int;
-          };
-
-          # Read-only options, defined here and for consumption by the end-user
-          options.desyncAge = lib.mkOption {
-            readOnly = true;
-            description = ''
-              The age (in number of rebuilds) of this nixpkgs version.
-            '';
-            type = lib.types.int;
-          };
-
-          options.path = lib.mkOption {
-            readOnly = true;
-            description = ''
-              The path to the last known-working version of nixpkgs that passes all
-              `requireBuilds`.
-
-              This option is read-only, and is the result of this package.
-            '';
-            type = lib.types.path;
-          };
-
-          options.pkgs = lib.mkOption {
-            readOnly = true;
-            description = ''
-              The last known-working version of nixpkgs that passes all `requireBuilds`.
-
-              This option is read-only, and is the result of this package.
-            '';
-            type = lib.types.pkgs;
-          };
-
-          # Internal options and configuration, to make this work
-          options.desyncUpgradeScript = lib.mkOption {
-            # Derivation called to upgrade the desync files.
-            # `$out` will be symlinked from `/var/lib/nixos/desyncs/${name}.nix by the `upgradeScript`
-            readOnly = true;
-            visible = false;
-            type = lib.types.package;
-          };
-
-          options.upgradeFailedScript = lib.mkOption {
-            # Derivation called when the latest upgrade failed.
-            # `$out` will be symlinked from `/var/lib/nixos/desyncs/${name}.nix by the `upgradeScript`
-            readOnly = true;
-            visible = false;
-            type = lib.types.package;
-          };
-
-          config = let
-            desync =
-              if builtins.pathExists /var/lib/nixos/desyncs/${name}.nix
-              then import /var/lib/nixos/desyncs/${name}.nix
-              else {
-                # If we have no desync saved, it means that any configuration that builds
-                # would necessarily be with the default path.
-                # This can happen eg. on the `nixos-rebuild` that adds the desync configuration
-                # to a nixos config, that would most likely not happen during an auto-upgrade.
-                desyncAge = 0;
-                path = config.defaultPath;
+        type = lib.types.attrsOf (
+          lib.types.submodule (
+            { config, name, ... }:
+            {
+              # Options for the end-user for configuring
+              options.defaultPath = lib.mkOption {
+                default = modulesPath + "/../..";
+                defaultText = "<Path of the nixpkgs evaluation the auto-upgrade module is part of>";
+                description = "Default path to use for the nixpkgs";
+                type = lib.types.path;
+              };
+
+              options.overlays = lib.mkOption {
+                default = [ ];
+                description = "Overlays to add to the nixpkgs evaluation for this desync";
+                # TODO: when upstreaming, factor out with the `overlayType` in nixos/modules/misc/nixpkgs.nix by putting it in lib/types.nix
+                type = lib.types.listOf (
+                  lib.mkOptionType {
+                    name = "nixpkgs-overlay";
+                    description = "nixpkgs overlay";
+                    check = lib.isFunction;
+                    merge = lib.mergeOneOption;
+                  }
+                );
+              };
+
+              options.pkgsFor = lib.mkOption {
+                default =
+                  path:
+                  import path {
+                    inherit (nixpkgs-cfg) config localSystem crossSystem;
+                    overlays = config.overlays;
+                  };
+                defaultText = ''
+                  # Reuse the top-level nixpkgs configuration, except for overlays that would cause
+                  # an infinite loop if a package from a desync were to be used in an overlay.
+                  path: import path {
+                    inherit (nixpkgs-cfg) config localSystem crossSystem;
+                    overlays = config.system.autoUpgrade.desync.<name>.overlays;
+                  }
+                '';
+                description = ''
+                  The nixpkgs package set to attempt using.
+                  It gets passed the path to the nixpkgs under test.
+
+                  If the required builds pass with it, then the current nixpkgs will be saved
+                  as a working version of nixpkgs.
+                  If the required builds do not pass with it, then the current build will be
+                  done with the last known working path of nixpkgs, still using this function.
+                '';
+                type = lib.types.functionTo lib.types.pkgs;
+              };
+
+              options.requireBuilds = lib.mkOption {
+                example = "pkgs: with pkgs; [ home-assistant matrix-synapse ]";
+                description = ''
+                  The builds that must pass to consider this version of nixpkgs a working version.
+
+                  If these builds do not pass, the last known working version of nixpkgs will be
+                  used for it.
+                '';
+                type = lib.types.functionTo (lib.types.listOf lib.types.package);
+              };
+
+              options.maxDesyncAge = lib.mkOption {
+                default = 14;
+                description = ''
+                  Maximum number of rebuilds and switches that a specific nixpkgs version can stay alive.
+
+                  No limit if set to `null`.
+
+                  This defaults to `14` in order to avoid packages silently becoming infinitely old with
+                  this module simply enabled.
+                '';
+                type = lib.types.nullOr lib.types.int;
+              };
+
+              # Read-only options, defined here and for consumption by the end-user
+              options.desyncAge = lib.mkOption {
+                readOnly = true;
+                description = ''
+                  The age (in number of rebuilds) of this nixpkgs version.
+                '';
+                type = lib.types.int;
               };
-          in {
-            desyncAge = desync.desyncAge;
-            path = desync.path;
-            pkgs = config.pkgsFor desync.path;
-
-            desyncUpgradeScript = pkgs.runCommand "nixos-desync-${name}" {} ''
-              #!/bin/sh
-              set -euo pipefail
-
-              # Force dependencies on `requireBuilds`
-              # ${lib.concatStringsSep " " (config.requireBuilds (config.pkgsFor (config.defaultPath)))}
-
-              # Write the result in `$out` if this passed
-              cat - > "$out" <<EOF
-              {
-                desyncAge = 0;
-                path = builtins.toPath ${
-                  # Convert the now-validated path into an absolute path in the store, then into a string
-                  lib.strings.escapeNixString (builtins.path { path = config.defaultPath; })
+
+              options.path = lib.mkOption {
+                readOnly = true;
+                description = ''
+                  The path to the last known-working version of nixpkgs that passes all
+                  `requireBuilds`.
+
+                  This option is read-only, and is the result of this package.
+                '';
+                type = lib.types.path;
+              };
+
+              options.pkgs = lib.mkOption {
+                readOnly = true;
+                description = ''
+                  The last known-working version of nixpkgs that passes all `requireBuilds`.
+
+                  This option is read-only, and is the result of this package.
+                '';
+                type = lib.types.pkgs;
+              };
+
+              # Internal options and configuration, to make this work
+              options.desyncUpgradeScript = lib.mkOption {
+                # Derivation called to upgrade the desync files.
+                # `$out` will be symlinked from `/var/lib/nixos/desyncs/${name}.nix by the `upgradeScript`
+                readOnly = true;
+                visible = false;
+                type = lib.types.package;
+              };
+
+              options.upgradeFailedScript = lib.mkOption {
+                # Derivation called when the latest upgrade failed.
+                # `$out` will be symlinked from `/var/lib/nixos/desyncs/${name}.nix by the `upgradeScript`
+                readOnly = true;
+                visible = false;
+                type = lib.types.package;
+              };
+
+              config =
+                let
+                  desync =
+                    if builtins.pathExists /var/lib/nixos/desyncs/${name}.nix then
+                      import /var/lib/nixos/desyncs/${name}.nix
+                    else
+                      {
+                        # If we have no desync saved, it means that any configuration that builds
+                        # would necessarily be with the default path.
+                        # This can happen eg. on the `nixos-rebuild` that adds the desync configuration
+                        # to a nixos config, that would most likely not happen during an auto-upgrade.
+                        desyncAge = 0;
+                        path = config.defaultPath;
+                      };
+                in
+                {
+                  desyncAge = desync.desyncAge;
+                  path = desync.path;
+                  pkgs = config.pkgsFor desync.path;
+
+                  desyncUpgradeScript = pkgs.runCommand "nixos-desync-${name}" { } ''
+                    #!/bin/sh
+                    set -euo pipefail
+
+                    # Force dependencies on `requireBuilds`
+                    # ${lib.concatStringsSep " " (config.requireBuilds (config.pkgsFor (config.defaultPath)))}
+
+                    # Write the result in `$out` if this passed
+                    cat - > "$out" <<EOF
+                    {
+                      desyncAge = 0;
+                      path = builtins.toPath ${
+                        # Convert the now-validated path into an absolute path in the store, then into a string
+                        lib.strings.escapeNixString (builtins.path { path = config.defaultPath; })
+                      };
+                    }
+                    EOF
+                  '';
+
+                  upgradeFailedScript = pkgs.runCommand "nixos-upgrade-failed-${name}" { } ''
+                    #!/bin/sh
+                    set -euo pipefail
+
+                    ${lib.optionalString (config.desyncAge >= config.maxDesyncAge) ''
+                      echo "Did not get any successful build for ${name} in the past ${config.desyncAge} rebuilds!" >&2
+                      exit 1
+                    ''}
+
+                    # Write the result in `$out` if this passed
+                    cat - > "$out" <<EOF
+                    {
+                      desyncAge = ${toString (config.desyncAge + 1)};
+                      path = builtins.toPath ${lib.strings.escapeNixString (config.path)};
+                    }
+                    EOF
+                  '';
                 };
-              }
-              EOF
-            '';
-
-            upgradeFailedScript = pkgs.runCommand "nixos-upgrade-failed-${name}" {} ''
-              #!/bin/sh
-              set -euo pipefail
-
-              ${lib.optionalString (config.desyncAge >= config.maxDesyncAge) ''
-                echo "Did not get any successful build for ${name} in the past ${config.desyncAge} rebuilds!" >&2
-                exit 1
-              ''}
-
-              # Write the result in `$out` if this passed
-              cat - > "$out" <<EOF
-              {
-                desyncAge = ${toString (config.desyncAge + 1)};
-                path = builtins.toPath ${lib.strings.escapeNixString (config.path)};
-              }
-              EOF
-            '';
-          };
-        }));
+            }
+          )
+        );
       };
 
     };
@@ -476,7 +494,7 @@ in
       }
     ];
 
-    environment.systemPackages = lib.optional (cfg.desync != {}) upgradeDesyncsPkg;
+    environment.systemPackages = lib.optional (cfg.desync != { }) upgradeDesyncsPkg;
 
     system.autoUpgrade.flags = (
       if cfg.flake == null then
