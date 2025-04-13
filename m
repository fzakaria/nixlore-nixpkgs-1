From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flake.nix: Factor out makeFlakeLib
Date: Sun, 13 Apr 2025 11:24:01 +0000
Message-ID: <398332.patch.c78a827c206c@nixpkgs.nixlore.dev>
In-Reply-To: <398332@nixpkgs.nixlore.dev>
References: <398332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398332/commits/c78a827c206c3e25dd8eb9122baadf690013546e
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will make future changes to the `lib` attribute easier to
reason about.
---
 flake.nix | 111 +++++++++++++++++++++++++++---------------------------
 1 file changed, 56 insertions(+), 55 deletions(-)

diff --git a/flake.nix b/flake.nix
index d7e921f88de0..de646698a258 100644
--- a/flake.nix
+++ b/flake.nix
@@ -29,71 +29,72 @@
       */
       # DON'T USE lib.extend TO ADD NEW FUNCTIONALITY.
       # THIS WAS A MISTAKE. See the warning in lib/default.nix.
-      legacyFlakeLib = lib.extend (
-        final: prev: {
+      legacyFlakeLib = lib.extend (final: prev: makeFlakeLib final);
 
-          /**
-            Other NixOS-provided functionality, such as [`runTest`](https://nixos.org/manual/nixos/unstable/#sec-call-nixos-test-outside-nixos).
-            See also `lib.nixosSystem`.
-          */
-          nixos = import ./nixos/lib { lib = final; };
+      # TODO (@roberth): After 25.05, start deprecation of `makeFlakeLib final` behaviors, favoring `makeFlakeLib lib` behaviors.
+      makeFlakeLib = final: {
 
-          /**
-            Create a NixOS system configuration.
+        /**
+          Other NixOS-provided functionality, such as [`runTest`](https://nixos.org/manual/nixos/unstable/#sec-call-nixos-test-outside-nixos).
+          See also `lib.nixosSystem`.
+        */
+        nixos = import ./nixos/lib { lib = final; };
 
-            Example:
+        /**
+          Create a NixOS system configuration.
 
-                lib.nixosSystem {
-                  modules = [ ./configuration.nix ];
-                }
+          Example:
 
-            Inputs:
+              lib.nixosSystem {
+                modules = [ ./configuration.nix ];
+              }
 
-            - `modules` (list of paths or inline modules): The NixOS modules to include in the system configuration.
+          Inputs:
 
-            - `specialArgs` (attribute set): Extra arguments to pass to all modules, that are available in `imports` but can not be extended or overridden by the `modules`.
+          - `modules` (list of paths or inline modules): The NixOS modules to include in the system configuration.
 
-            - `modulesLocation` (path): A default location for modules that aren't passed by path, used for error messages.
+          - `specialArgs` (attribute set): Extra arguments to pass to all modules, that are available in `imports` but can not be extended or overridden by the `modules`.
 
-            Legacy inputs:
+          - `modulesLocation` (path): A default location for modules that aren't passed by path, used for error messages.
 
-            - `system`: Legacy alias for `nixpkgs.hostPlatform`, but this is already set in the generated `hardware-configuration.nix`, included by `configuration.nix`.
-            - `pkgs`: Legacy alias for `nixpkgs.pkgs`; use `nixpkgs.pkgs` and `nixosModules.readOnlyPkgs` instead.
-          */
-          nixosSystem =
-            args:
-            import ./nixos/lib/eval-config.nix (
-              {
-                lib = final;
-                # Allow system to be set modularly in nixpkgs.system.
-                # We set it to null, to remove the "legacy" entrypoint's
-                # non-hermetic default.
-                system = null;
-
-                modules = args.modules ++ [
-                  # This module is injected here since it exposes the nixpkgs self-path in as
-                  # constrained of contexts as possible to avoid more things depending on it and
-                  # introducing unnecessary potential fragility to changes in flakes itself.
-                  #
-                  # See: failed attempt to make pkgs.path not copy when using flakes:
-                  # https://github.com/NixOS/nixpkgs/pull/153594#issuecomment-1023287913
-                  (
-                    {
-                      config,
-                      pkgs,
-                      lib,
-                      ...
-                    }:
-                    {
-                      config.nixpkgs.flake.source = self.outPath;
-                    }
-                  )
-                ];
-              }
-              // builtins.removeAttrs args [ "modules" ]
-            );
-        }
-      );
+          Legacy inputs:
+
+          - `system`: Legacy alias for `nixpkgs.hostPlatform`, but this is already set in the generated `hardware-configuration.nix`, included by `configuration.nix`.
+          - `pkgs`: Legacy alias for `nixpkgs.pkgs`; use `nixpkgs.pkgs` and `nixosModules.readOnlyPkgs` instead.
+        */
+        nixosSystem =
+          args:
+          import ./nixos/lib/eval-config.nix (
+            {
+              lib = final;
+              # Allow system to be set modularly in nixpkgs.system.
+              # We set it to null, to remove the "legacy" entrypoint's
+              # non-hermetic default.
+              system = null;
+
+              modules = args.modules ++ [
+                # This module is injected here since it exposes the nixpkgs self-path in as
+                # constrained of contexts as possible to avoid more things depending on it and
+                # introducing unnecessary potential fragility to changes in flakes itself.
+                #
+                # See: failed attempt to make pkgs.path not copy when using flakes:
+                # https://github.com/NixOS/nixpkgs/pull/153594#issuecomment-1023287913
+                (
+                  {
+                    config,
+                    pkgs,
+                    lib,
+                    ...
+                  }:
+                  {
+                    config.nixpkgs.flake.source = self.outPath;
+                  }
+                )
+              ];
+            }
+            // builtins.removeAttrs args [ "modules" ]
+          );
+      };
 
       # The `lib` flake output attribute which isn't an unsound merger of the flake `lib` and the Nixpkgs standard library.
       newFlakeLib = {
