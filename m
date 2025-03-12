From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cargoSetupHook: set cargo target linker via env
Date: Wed, 12 Mar 2025 12:26:21 +0000
Message-ID: <389204.patch.d00db58034c8@nixpkgs.nixlore.dev>
In-Reply-To: <389204@nixpkgs.nixlore.dev>
References: <389204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389204/commits/d00db58034c898a7e40941d6c5d1478ff6358b89
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a couple of builds which ship an invalid linker config via their .cargo/config.toml

Permanent fix for https://github.com/NixOS/nixpkgs/pull/387733

Replaces https://github.com/NixOS/nixpkgs/pull/386191

Why: see my comment https://github.com/NixOS/nixpkgs/pull/386191#issuecomment-2716350836
---
 .../rust/hooks/cargo-setup-hook.sh            |  2 ++
 pkgs/build-support/rust/hooks/default.nix     | 11 +++++---
 .../build-support/rust/hooks/test/default.nix | 25 +++++++++++++++++--
 3 files changed, 32 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
index 1c779a6541d8..1e029da7c324 100644
--- a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
@@ -36,6 +36,8 @@ cargoSetupPostUnpackHook() {
     @cargoConfig@
 EOF
 
+    export CARGO_TARGET_@cargoEnvVarTarget@_LINKER=@cargoTargetLinker@
+
     echo "Finished cargoSetupPostUnpackHook"
 }
 
diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index 76baa7d18168..fed32d9ca4d0 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -102,12 +102,14 @@
         # inputs do not cause us to find the wrong `diff`.
         diff = "${lib.getBin diffutils}/bin/diff";
 
+        inherit (stdenv.targetPlatform.rust) cargoEnvVarTarget;
+
+        cargoTargetLinker = "${pkgsTargetTarget.stdenv.cc}/bin/${pkgsTargetTarget.stdenv.cc.targetPrefix}cc";
+
         cargoConfig =
-          lib.optionalString (stdenv.hostPlatform.config != stdenv.targetPlatform.config) ''
-            [target."${stdenv.targetPlatform.rust.rustcTarget}"]
-            "linker" = "${pkgsTargetTarget.stdenv.cc}/bin/${pkgsTargetTarget.stdenv.cc.targetPrefix}cc"
+          # TODO: set host linker via environment variable instead (like the target linker above),
+          #       because .cargo/config.toml is overridden by some projects
           ''
-          + ''
             [target."${stdenv.hostPlatform.rust.rustcTarget}"]
             "linker" = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
             "rustflags" = [ "-C", "target-feature=${
@@ -118,6 +120,7 @@
       passthru.tests =
         {
           test = tests.rust-hooks.cargoSetupHook;
+          invalid-config = tests.rust-hooks.cargoSetupHook-invalid-config;
         }
         // lib.optionalAttrs (stdenv.isLinux) {
           testCross = pkgsCross.riscv64.tests.rust-hooks.cargoSetupHook;
diff --git a/pkgs/build-support/rust/hooks/test/default.nix b/pkgs/build-support/rust/hooks/test/default.nix
index 505c3edd577a..8a5e62d378b3 100644
--- a/pkgs/build-support/rust/hooks/test/default.nix
+++ b/pkgs/build-support/rust/hooks/test/default.nix
@@ -1,9 +1,12 @@
 {
+  cargo,
+  lib,
+  runCommand,
   rustPlatform,
   stdenv,
-  cargo,
+  writeText,
 }:
-{
+rec {
   /*
     test each hook individually, to make sure that:
       - each hook works properly outside of buildRustPackage
@@ -26,6 +29,24 @@
     '';
   };
 
+  cargoSetupHook-invalid-config =
+    let
+      sys = lib.systems.elaborate stdenv.system;
+      invalidCargoConfig = writeText "invalid-cargo-config.toml" ''
+        [target.${sys.linuxArch}-unknown-linux-gnu]
+        linker = "${sys.linuxArch}-linux-gnu-gcc"
+      '';
+      invalidSrc = runCommand "invalid-src" { } ''
+        cp -r ${./example-rust-project} $out
+        chmod -R +w $out
+        mkdir -p $out/.cargo
+        cp ${invalidCargoConfig} $out/.cargo/config.toml
+      '';
+    in
+    cargoSetupHook.overrideAttrs (old: {
+      src = invalidSrc;
+    });
+
   cargoBuildHook = stdenv.mkDerivation {
     name = "test-cargoBuildHook";
     src = ./example-rust-project;
