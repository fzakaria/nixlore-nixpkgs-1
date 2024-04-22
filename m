From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flake/nixoSystem: Deprecate unneeded arguments
Date: Mon, 22 Apr 2024 12:03:31 +0000
Message-ID: <305985.patch.ca79243416ff@nixpkgs.nixlore.dev>
In-Reply-To: <305985@nixpkgs.nixlore.dev>
References: <305985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305985/commits/ca79243416ff9e58912740f57430d2761449e45b
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of these were already legacy in eval-config, while others
were unnecessary and are confusing to users, while better alternatives
are available.
---
 flake.nix | 35 ++++++++++++++++++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/flake.nix b/flake.nix
index b22cf56a9b5f..4be5998873a7 100644
--- a/flake.nix
+++ b/flake.nix
@@ -10,6 +10,14 @@
 
       forAllSystems = lib.genAttrs lib.systems.flakeExposed;
 
+      deprecatedArg =
+        fn: v: attrName: msg: lib.warnIf (v?${attrName}) (
+        let
+          pos = builtins.unsafeGetAttrPos attrName v;
+        in
+          "${fn} was called with argument '${attrName}'${lib.optionalString (pos != null) ", defined at ${pos.file}:${pos.line}:${pos.column}"}, which is deprecated. ${msg}"
+        );
+
       jobs = forAllSystems (system: import ./pkgs/top-level/release.nix {
         nixpkgs = self;
         inherit system;
@@ -20,7 +28,32 @@
 
         nixos = import ./nixos/lib { lib = final; };
 
-        nixosSystem = args:
+        nixosSystem = args@{
+          # required
+          modules,
+          # optional (note the use of null; the actual defaults are controlled by eval-config)
+          specialArgs ? null,
+          # advanced, use with care
+          baseModules ? null, modulesLocation ? null, prefix ? null, lib ? final, extraModules ? null,
+          # deprecated (bindings ignored, but passed to eval-config)
+          check ? null, extraArgs ? null, pkgs ? null, system ? null,
+        }:
+          deprecatedArg "nixpkgs.lib.nixosSystem" args "system"
+            "Define nixpkgs.hostPlatform = ${lib.strings.escapeNixString system}; in your configuration instead, if nixos-generate-config didn't already put it in hardware-configuration.nix for you."
+          deprecatedArg "nixpkgs.lib.nixosSystem" args "check" "Define _module.args.check in your configuration instead."
+          deprecatedArg "nixpkgs.lib.nixosSystem" args "extraArgs" "Define _module.args.args in your configuration instead."
+          deprecatedArg "nixpkgs.lib.nixosSystem" args "pkgs" ''
+            Import nixpkgs.nixosModules.readOnlyPkgs and define nixpkgs.pkgs instead. For example:
+
+                nixpkgs.lib.nixosSystem {
+                  modules = [
+                    ./configuration.nix
+                    nixpkgs.nixosModules.readOnlyPkgs
+                    { nixpkgs.pkgs = nixpkgs.legacyPackages.x86_64-linux; }
+                  ];
+                }
+          ''
+
           import ./nixos/lib/eval-config.nix (
             {
               lib = final;
