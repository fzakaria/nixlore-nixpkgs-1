From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildLinux: structuralize passthru.tests and kernelTests
Date: Sat, 10 Feb 2024 05:45:52 +0000
Message-ID: <287659.patch.5070af666b4c@nixpkgs.nixlore.dev>
In-Reply-To: <287659@nixpkgs.nixlore.dev>
References: <287659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287659/commits/5070af666b4cdeda0238a79417dc50d5e5736063
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Present passthru.tests of the result package as an attribute set instead
of a list.

Recommend adding tests by overriding `passthru.tests` with
`overrideAttrs`.

Make the input argument kernelTests accept an attribute set instead of a
list.

Handle the previous override interface of kerneTests as a list with a
warning message and transform the elements into an attribute set in the
form `passthru.tests.extra-kernel-test-<0-based index>`.
---
 .../manual/release-notes/rl-2411.section.md   |  6 ++
 pkgs/os-specific/linux/kernel/generic.nix     | 74 ++++++++++++-------
 2 files changed, 53 insertions(+), 27 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index c4de4128b040..334b599a2918 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -72,6 +72,12 @@
 
 - `grafana` has been updated to version 11.1. This version doesn't support setting `http_addr` to a hostname anymore, an IP address is expected.
 
+- The build helper `buildLinux` now provides a structural `passthru.tests` for its result Linux kernel packages as an attribute set instead of a list.
+
+  Following the fix of `<kernel>.overrideAttrs` ([\#288154](https://github.com/NixOS/nixpkgs/pull/288154)), it is now recommended to override the `passthru.tests` attribute to add additional tests. For convenience, the input argument `kernelTests` has been preserved and updated to accept an attribute set by default.
+
+  For compatibility purposes, the previous usage of `kernelTests` as a list is still supported in this release. Test cases specified in this manner are accessible via `passthru.tests.extra-kernel-test-<0-based index>`. However, please note that this compatibility layer will be removed in future releases to ensure consistency of the `<pkg>.override` interface.
+
 - `wstunnel` has had a major version upgrade that entailed rewriting the program in Rust.
   The module was updated to accommodate for breaking changes.
   Breaking changes to the module API were minimised as much as possible,
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 4dcad7418971..45119b9b85a0 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -71,7 +71,10 @@ lib.makeOverridable ({ # The kernel source tarball.
 , autoModules ? stdenv.hostPlatform.linux-kernel.autoModules
 , preferBuiltin ? stdenv.hostPlatform.linux-kernel.preferBuiltin or false
 , kernelArch ? stdenv.hostPlatform.linuxArch
-, kernelTests ? []
+
+# The recommended way to add tests is to override `passthru.tests` with `overrideAttrs`.
+# Attribute kernelTests is preserved for convenience and compatibility.
+, kernelTests ? { }
 
 , stdenv ? args'.stdenv
 , buildPackages ? args'.buildPackages
@@ -240,26 +243,34 @@ kernel.overrideAttrs (finalAttrs: previousAttrs: {
       ]);
     });
 
-    tests = let
-      overridableKernel = finalAttrs.finalPackage // {
-        override = args:
-          lib.warn (
-            "override is stubbed for NixOS kernel tests, not applying changes these arguments: "
-            + toString (lib.attrNames (lib.toFunction args { }))
-          ) overridableKernel;
-      };
-      /* Certain arguments must be evaluated lazily; so that only the output(s) depend on them.
-         Original reproducer / simplified use case:
-       */
-      versionDoesNotDependOnPatchesEtcNixOS =
-        builtins.seq
-          (nixos ({ config, pkgs, ... }: {
-              boot.kernelPatches = [
-                (builtins.seq config.boot.kernelPackages.kernel.version { patch = pkgs.emptyFile; })
-              ];
-          })).config.boot.kernelPackages.kernel.outPath
-          emptyFile;
-      versionDoesNotDependOnPatchesEtc =
+    tests = {
+      nixos-test-kernel-generic =
+        let
+          overridableKernel = finalAttrs.finalPackage // {
+            override = args:
+              lib.warn (
+                "override is stubbed for NixOS kernel tests, not applying changes these arguments: "
+                + toString (lib.attrNames (lib.toFunction args { }))
+              ) overridableKernel;
+          };
+        in
+        nixosTests.kernel-generic.passthru.testsForKernel overridableKernel;
+
+      # Certain arguments must be evaluated lazily; so that only the output(s) depend on them.
+      # Original reproducer / simplified use case:
+
+      # # Disabled by default, because the infinite recursion is hard to understand. The other test's error is better and produces a shorter trace.
+      # # versionDoesNotDependOnPatchesEtcNixOS
+      # version-does-not-dependent-on-patches-etc-nixos =
+      #   builtins.seq
+      #     (nixos ({ config, pkgs, ... }: {
+      #         boot.kernelPatches = [
+      #           (builtins.seq config.boot.kernelPackages.kernel.version { patch = pkgs.emptyFile; })
+      #         ];
+      #     })).config.boot.kernelPackages.kernel.outPath
+      #     emptyFile;
+
+      version-does-not-dependent-on-patches-etc =
         builtins.seq
           (import ./generic.nix args' (args // (
           let explain = attrName:
@@ -276,12 +287,21 @@ kernel.overrideAttrs (finalAttrs: previousAttrs: {
             modDirVersion = throw (explain "modDirVersion");
           }))).version
           emptyFile;
-    in [
-      (nixosTests.kernel-generic.passthru.testsForKernel overridableKernel)
-      versionDoesNotDependOnPatchesEtc
-      # Disabled by default, because the infinite recursion is hard to understand. The other test's error is better and produces a shorter trace.
-      # versionDoesNotDependOnPatchesEtcNixOS
-    ] ++ kernelTests;
+    } // (
+      # Compatibility layer for legacy usage of kernelTests as a list.
+      # TODO: Convert to throw after 24.05 is released.
+      if builtins.isList kernelTests then
+        let
+          kernelTests' = lib.flatten kernelTests;
+        in
+        lib.warn
+          "buildLinux: kernelTests: expect an attribute set instead of a list."
+          (lib.listToAttrs (lib.genList (i: {
+            name = "extra-kernel-test-${toString i}";
+            value = lib.elemAt kernelTests' i;
+          }) (lib.length kernelTests')))
+      else kernelTests
+    );
   };
 
 }));
