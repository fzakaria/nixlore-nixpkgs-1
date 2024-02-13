From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustPackage: add overrideRust attribute
Date: Tue, 13 Feb 2024 01:24:41 +0000
Message-ID: <288430.patch.c03bd49df78b@nixpkgs.nixlore.dev>
In-Reply-To: <288430@nixpkgs.nixlore.dev>
References: <288430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288430/commits/c03bd49df78b70a12dade2435d9601d180e866d0
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/rust/make-rust-platform.nix     | 62 ++++++++++++++++---
 1 file changed, 55 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
index e22cb6d594af..9050ed4849b5 100644
--- a/pkgs/development/compilers/rust/make-rust-platform.nix
+++ b/pkgs/development/compilers/rust/make-rust-platform.nix
@@ -7,22 +7,59 @@
 , ...
 }:
 
-rec {
-  rust = {
-    rustc = lib.warn "rustPlatform.rust.rustc is deprecated. Use rustc instead." rustc;
-    cargo = lib.warn "rustPlatform.rust.cargo is deprecated. Use cargo instead." cargo;
-  };
-
+let
   fetchCargoTarball = buildPackages.callPackage ../../../build-support/rust/fetch-cargo-tarball {
     git = buildPackages.gitMinimal;
     inherit cargo;
   };
 
-  buildRustPackage = callPackage ../../../build-support/rust/build-rust-package {
+  # Derivations built with `buildRustPackage` can already be overridden with
+  # `override`, `overrideAttrs`, and `overrideDerivation`.
+  # This function introduces `overrideRust` and it overrides the call to
+  # `buildRustPackage`.
+  makeOverridableRustPackage = f:
+    let
+      # Creates a functor with the same arguments as f
+      mirrorArgs = lib.mirrorFunctionArgs f;
+      transform = origArgs:
+      let
+        result = f origArgs;
+
+        overrideWith =
+          newArgs: origArgs // (
+            if lib.isFunction newArgs
+            then newArgs origArgs
+            else newArgs);
+
+        overrideRust = mirrorArgs (newArgs: makeOverridableRustPackage f (overrideWith newArgs));
+
+        # Change the result of the function call by applying g to it
+        overrideResult = g: makeOverridableRustPackage (mirrorArgs (newArgs: g (f newArgs))) origArgs;
+      in
+        if builtins.isAttrs result
+        then result // {
+          inherit overrideRust;
+        } // (lib.optionalAttrs (result ? override) {
+          override = newArgs: overrideResult (x: x.override newArgs);
+        })
+        else if builtins.isFunction result
+        # Note: `lib.mirrorFunctionArgs` transforms `result` into a functor
+        # while propagating its arguments.
+        then lib.mirrorFunctionArgs result result // {
+          inherit overrideRust;
+        }
+        else result;
+    in if builtins.isAttrs f
+       then f // (mirrorArgs transform)
+       else mirrorArgs transform;
+
+  buildRustPackageImpl = callPackage ../../../build-support/rust/build-rust-package {
     inherit stdenv cargoBuildHook cargoCheckHook cargoInstallHook cargoNextestHook cargoSetupHook
       fetchCargoTarball importCargoLock rustc cargo cargo-auditable;
   };
 
+  buildRustPackage = makeOverridableRustPackage buildRustPackageImpl;
+
   importCargoLock = buildPackages.callPackage ../../../build-support/rust/import-cargo-lock.nix { inherit cargo; };
 
   rustcSrc = callPackage ./rust-src.nix {
@@ -37,4 +74,15 @@ rec {
   inherit (callPackage ../../../build-support/rust/hooks {
     inherit stdenv cargo rustc;
   }) cargoBuildHook cargoCheckHook cargoInstallHook cargoNextestHook cargoSetupHook maturinBuildHook bindgenHook;
+
+in {
+  rust = {
+    rustc = lib.warn "rustPlatform.rust.rustc is deprecated. Use rustc instead." rustc;
+    cargo = lib.warn "rustPlatform.rust.cargo is deprecated. Use cargo instead." cargo;
+  };
+
+  inherit fetchCargoTarball buildRustPackage importCargoLock rustcSrc rustLibSrc;
+
+  # Hooks
+  inherit cargoBuildHook cargoCheckHook cargoInstallHook cargoNextestHook cargoSetupHook maturinBuildHook bindgenHook;
 }
