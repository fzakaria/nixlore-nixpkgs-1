From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rust: fix splicing for rust hooks
Date: Mon, 30 Dec 2024 15:24:01 +0000
Message-ID: <369424.patch.db4cf6cb1dd0@nixpkgs.nixlore.dev>
In-Reply-To: <369424@nixpkgs.nixlore.dev>
References: <369424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369424/commits/db4cf6cb1dd04630efa35706050884d18a700374
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a long standing issue where rust hooks behave differently when used inside buildRustPackage vs inside mkDerivation, which lead to surprising behavior, like for example the package being built for the wrong paltform or the linker not being found especially in cross compilation scenarios.

The reason for this inconsitency was, that buildRustPackage consumed the hooks in a non-spliced form, via [this inherit statement](https://github.com/NixOS/nixpkgs/blob/4506ece030a0c82d078edd0360ea8af6b4d94035/pkgs/development/compilers/rust/make-rust-platform.nix#L60), and therefore the usual platform shift on the hooks introduced by putting them in `nativeBuildInputs` was not applied here.

Thoug whenever the hook was used inside other builders like `mkDerivation` the platform shift did apply correctly as the hook was consumed via the spliced package set, introducing the inconsitecy.

Because of the wrong (non-spliced) use in buildRustPackage, most rust hooks have been designed with the wrong build/host/target shift in mind which is fixed by this change.

Due to the inconsitent behavior between different builders, workarounds like `rust.envVars`, which were previously introduced, likely become obsolete by this change.

This likely fixes a bunch of cross compilation issues for rust packages that are not based on `buildRustPackage` but instead consume the hooks directly.

Done:
- ensure that `buildRustPackage` consumes spliced hooks by using makeScopeWithSplicing' in make-rust-platform.nix.
- refactor hooks to make them refer to correct build/host/target packages.
- remove `rust.envVars` workaround from all rust hooks
- implement tests for most rust hooks in /pkgs/test/rut-hooks

The newly added tests can be executed for native as well as cross compilation via:
```
nix-build -A tests.rust-hooks -A pkgsCross.riscv64.tests.rust-hooks
```
---
 .../rust/build-rust-package/default.nix       |   1 +
 .../rust/hooks/cargo-build-hook.sh            |   4 +-
 .../rust/hooks/cargo-check-hook.sh            |   4 +-
 .../rust/hooks/cargo-nextest-hook.sh          |   2 +-
 pkgs/build-support/rust/hooks/default.nix     |  43 ++++----
 .../rust/hooks/maturin-build-hook.sh          |   4 +-
 .../compilers/rust/make-rust-platform.nix     | 102 +++++++++--------
 pkgs/test/default.nix                         |   2 +
 pkgs/test/rust-hooks/default.nix              | 104 ++++++++++++++++++
 pkgs/test/rust-hooks/hello/Cargo.lock         |   7 ++
 pkgs/test/rust-hooks/hello/Cargo.toml         |   6 +
 pkgs/test/rust-hooks/hello/src/hello.rs       |   3 +
 pkgs/test/rust-hooks/hello/src/lib.rs         |   1 +
 pkgs/test/rust-hooks/hello/src/main.rs        |   5 +
 pkgs/test/rust-hooks/hello/tests/my_test.rs   |   6 +
 15 files changed, 216 insertions(+), 78 deletions(-)
 create mode 100644 pkgs/test/rust-hooks/default.nix
 create mode 100644 pkgs/test/rust-hooks/hello/Cargo.lock
 create mode 100644 pkgs/test/rust-hooks/hello/Cargo.toml
 create mode 100644 pkgs/test/rust-hooks/hello/src/hello.rs
 create mode 100644 pkgs/test/rust-hooks/hello/src/lib.rs
 create mode 100644 pkgs/test/rust-hooks/hello/src/main.rs
 create mode 100644 pkgs/test/rust-hooks/hello/tests/my_test.rs

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 909ec8f4c05f..7a34c4df28f7 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -185,6 +185,7 @@ stdenv.mkDerivation (
         cargoInstallHook
         cargoSetupHook
         rustc
+        cargo
       ];
 
     buildInputs =
diff --git a/pkgs/build-support/rust/hooks/cargo-build-hook.sh b/pkgs/build-support/rust/hooks/cargo-build-hook.sh
index 749ebed8b01b..d372d3a3f9d3 100644
--- a/pkgs/build-support/rust/hooks/cargo-build-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-build-hook.sh
@@ -19,7 +19,7 @@ cargoBuildHook() {
 
     local flagsArray=(
         "-j" "$NIX_BUILD_CORES"
-        "--target" "@rustHostPlatformSpec@"
+        "--target" "@rustcTarget@"
         "--offline"
     )
 
@@ -38,7 +38,7 @@ cargoBuildHook() {
     concatTo flagsArray cargoBuildFlags
 
     echoCmd 'cargoBuildHook flags' "${flagsArray[@]}"
-    @setEnv@ cargo build "${flagsArray[@]}"
+    cargo build "${flagsArray[@]}"
 
     if [ -n "${buildAndTestSubdir-}" ]; then
         popd
diff --git a/pkgs/build-support/rust/hooks/cargo-check-hook.sh b/pkgs/build-support/rust/hooks/cargo-check-hook.sh
index 965e2b451447..55055b3d55aa 100644
--- a/pkgs/build-support/rust/hooks/cargo-check-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-check-hook.sh
@@ -30,7 +30,7 @@ cargoCheckHook() {
     fi
 
     flagsArray+=(
-        "--target" "@rustHostPlatformSpec@"
+        "--target" "@rustcTarget@"
         "--offline"
     )
 
@@ -38,7 +38,7 @@ cargoCheckHook() {
     concatTo flagsArray cargoTestFlags checkFlags checkFlagsArray
 
     echoCmd 'cargoCheckHook flags' "${flagsArray[@]}"
-    @setEnv@ cargo test "${flagsArray[@]}"
+    cargo test "${flagsArray[@]}"
 
     if [[ -n "${buildAndTestSubdir-}" ]]; then
         popd
diff --git a/pkgs/build-support/rust/hooks/cargo-nextest-hook.sh b/pkgs/build-support/rust/hooks/cargo-nextest-hook.sh
index 4719d1bad8ae..9d9b90976b22 100644
--- a/pkgs/build-support/rust/hooks/cargo-nextest-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-nextest-hook.sh
@@ -10,7 +10,7 @@ cargoNextestHook() {
     fi
 
     local flagsArray=(
-        "--target" "@rustHostPlatformSpec@"
+        "--target" "@rustcTarget@"
         "--offline"
     )
 
diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index 35d2e9844dae..f8feb79000ab 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -4,17 +4,19 @@
   cargo,
   cargo-nextest,
   clang,
+  diffutils,
   lib,
   makeSetupHook,
   maturin,
   rust,
   rustc,
   stdenv,
+  pkgsTargetTarget,
 
   # This confusingly-named parameter indicates the *subdirectory of
   # `target/` from which to copy the build artifacts.  It is derived
   # from a stdenv platform (or a JSON file).
-  target ? stdenv.hostPlatform.rust.cargoShortTarget,
+  target ? stdenv.targetPlatform.rust.cargoShortTarget,
 }:
 
 {
@@ -22,9 +24,8 @@
     { }:
     makeSetupHook {
       name = "cargo-build-hook.sh";
-      propagatedBuildInputs = [ cargo ];
       substitutions = {
-        inherit (rust.envVars) rustHostPlatformSpec setEnv;
+        inherit (stdenv.targetPlatform.rust) rustcTarget;
       };
     } ./cargo-build-hook.sh
   ) { };
@@ -33,9 +34,8 @@
     { }:
     makeSetupHook {
       name = "cargo-check-hook.sh";
-      propagatedBuildInputs = [ cargo ];
       substitutions = {
-        inherit (rust.envVars) rustHostPlatformSpec setEnv;
+        inherit (stdenv.targetPlatform.rust) rustcTarget;
       };
     } ./cargo-check-hook.sh
   ) { };
@@ -44,7 +44,6 @@
     { }:
     makeSetupHook {
       name = "cargo-install-hook.sh";
-      propagatedBuildInputs = [ ];
       substitutions = {
         targetSubdirectory = target;
       };
@@ -55,12 +54,9 @@
     { }:
     makeSetupHook {
       name = "cargo-nextest-hook.sh";
-      propagatedBuildInputs = [
-        cargo
-        cargo-nextest
-      ];
+      propagatedBuildInputs = [ cargo-nextest ];
       substitutions = {
-        inherit (rust.envVars) rustHostPlatformSpec;
+        inherit (stdenv.targetPlatform.rust) rustcTarget;
       };
     } ./cargo-nextest-hook.sh
   ) { };
@@ -75,19 +71,20 @@
 
         # Specify the stdenv's `diff` by abspath to ensure that the user's build
         # inputs do not cause us to find the wrong `diff`.
-        diff = "${lib.getBin buildPackages.diffutils}/bin/diff";
+        diff = "${lib.getBin diffutils}/bin/diff";
 
-        cargoConfig = ''
-          [target."${stdenv.buildPlatform.rust.rustcTarget}"]
-          "linker" = "${rust.envVars.ccForBuild}"
-          ${lib.optionalString (stdenv.buildPlatform.config != stdenv.hostPlatform.config) ''
+        cargoConfig =
+          lib.optionalString (stdenv.hostPlatform.config != stdenv.targetPlatform.config) ''
+            [target."${stdenv.targetPlatform.rust.rustcTarget}"]
+            "linker" = "${pkgsTargetTarget.stdenv.cc}/bin/${pkgsTargetTarget.stdenv.cc.targetPrefix}cc"
+          ''
+          + ''
             [target."${stdenv.hostPlatform.rust.rustcTarget}"]
-            "linker" = "${rust.envVars.ccForHost}"
-          ''}
-          "rustflags" = [ "-C", "target-feature=${
-            if stdenv.hostPlatform.isStatic then "+" else "-"
-          }crt-static" ]
-        '';
+            "linker" = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
+            "rustflags" = [ "-C", "target-feature=${
+              if pkgsTargetTarget.stdenv.targetPlatform.isStatic then "+" else "-"
+            }crt-static" ]
+          '';
       };
     } ./cargo-setup-hook.sh
   ) { };
@@ -102,7 +99,7 @@
         pkgsHostTarget.rustc
       ];
       substitutions = {
-        inherit (rust.envVars) rustTargetPlatformSpec setEnv;
+        inherit (stdenv.targetPlatform.rust) rustcTarget;
       };
     } ./maturin-build-hook.sh
   ) { };
diff --git a/pkgs/build-support/rust/hooks/maturin-build-hook.sh b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
index 899fc9e32e21..2039339fc80c 100644
--- a/pkgs/build-support/rust/hooks/maturin-build-hook.sh
+++ b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
@@ -20,7 +20,7 @@ maturinBuildHook() {
     local flagsArray=(
         "--jobs=$NIX_BUILD_CORES"
         "--offline"
-        "--target" "@rustTargetPlatformSpec@"
+        "--target" "@rustcTarget@"
         "--manylinux" "off"
         "--strip"
         "--release"
@@ -31,7 +31,7 @@ maturinBuildHook() {
     concatTo flagsArray maturinBuildFlags
 
     echoCmd 'maturinBuildHook flags' "${flagsArray[@]}"
-    @setEnv@ maturin build "${flagsArray[@]}"
+    maturin build "${flagsArray[@]}"
 
     if [ -n "${buildAndTestSubdir-}" ]; then
         popd
diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
index dfe97ead03ca..e7d0da9cbb5b 100644
--- a/pkgs/development/compilers/rust/make-rust-platform.nix
+++ b/pkgs/development/compilers/rust/make-rust-platform.nix
@@ -1,12 +1,13 @@
 {
   lib,
   buildPackages,
-  callPackage,
   callPackages,
   cargo-auditable,
   config,
   stdenv,
   runCommand,
+  generateSplicesForMkScope,
+  makeScopeWithSplicing',
 }@prev:
 
 {
@@ -17,59 +18,64 @@
   ...
 }:
 
-rec {
-  fetchCargoTarball = buildPackages.callPackage ../../../build-support/rust/fetch-cargo-tarball {
-    git = buildPackages.gitMinimal;
-    inherit cargo;
-  };
+(makeScopeWithSplicing' {
+  otherSplices = generateSplicesForMkScope "rustPlatform";
+  f =
+    self:
+    let
+      inherit (self) callPackage;
+    in
+    {
+      fetchCargoTarball = buildPackages.callPackage ../../../build-support/rust/fetch-cargo-tarball {
+        git = buildPackages.gitMinimal;
+        inherit cargo;
+      };
 
-  fetchCargoVendor = buildPackages.callPackage ../../../build-support/rust/fetch-cargo-vendor.nix {
-    inherit cargo;
-  };
+      fetchCargoVendor = buildPackages.callPackage ../../../build-support/rust/fetch-cargo-vendor.nix {
+        inherit cargo;
+      };
 
-  buildRustPackage = callPackage ../../../build-support/rust/build-rust-package {
-    inherit
-      stdenv
-      cargoBuildHook
-      cargoCheckHook
-      cargoInstallHook
-      cargoNextestHook
-      cargoSetupHook
-      fetchCargoTarball
-      fetchCargoVendor
-      importCargoLock
-      rustc
-      cargo
-      cargo-auditable
-      ;
-  };
+      buildRustPackage = callPackage ../../../build-support/rust/build-rust-package {
+        inherit
+          stdenv
+          rustc
+          cargo
+          cargo-auditable
+          ;
+      };
 
-  importCargoLock = buildPackages.callPackage ../../../build-support/rust/import-cargo-lock.nix {
-    inherit cargo;
-  };
+      importCargoLock = buildPackages.callPackage ../../../build-support/rust/import-cargo-lock.nix {
+        inherit cargo;
+      };
 
-  rustcSrc = callPackage ./rust-src.nix {
-    inherit runCommand rustc;
-  };
+      rustcSrc = callPackage ./rust-src.nix {
+        inherit runCommand rustc;
+      };
 
-  rustLibSrc = callPackage ./rust-lib-src.nix {
-    inherit runCommand rustc;
-  };
+      rustLibSrc = callPackage ./rust-lib-src.nix {
+        inherit runCommand rustc;
+      };
 
-  # Hooks
-  inherit
-    (callPackages ../../../build-support/rust/hooks {
-      inherit stdenv cargo rustc;
-    })
-    cargoBuildHook
-    cargoCheckHook
-    cargoInstallHook
-    cargoNextestHook
-    cargoSetupHook
-    maturinBuildHook
-    bindgenHook
-    ;
-}
+      # Hooks
+      inherit
+        (callPackages ../../../build-support/rust/hooks {
+          inherit
+            stdenv
+            cargo
+            rustc
+            callPackage
+            ;
+        })
+        cargoBuildHook
+        cargoCheckHook
+        cargoInstallHook
+        cargoNextestHook
+        cargoSetupHook
+        maturinBuildHook
+        bindgenHook
+        ;
+    };
+})
 // lib.optionalAttrs config.allowAliases {
   rust = {
     rustc = lib.warn "rustPlatform.rust.rustc is deprecated. Use rustc instead." rustc;
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 78b1ad61ea8e..7fc0943ba44e 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -210,4 +210,6 @@ with pkgs;
   substitute = recurseIntoAttrs (callPackage ./substitute { });
 
   build-environment-info = callPackage ./build-environment-info { };
+
+  rust-hooks = recurseIntoAttrs (callPackages ./rust-hooks { });
 }
diff --git a/pkgs/test/rust-hooks/default.nix b/pkgs/test/rust-hooks/default.nix
new file mode 100644
index 000000000000..edd2ee29e16d
--- /dev/null
+++ b/pkgs/test/rust-hooks/default.nix
@@ -0,0 +1,104 @@
+{
+  rustPlatform,
+  stdenv,
+  cargo,
+}:
+{
+  /*
+    test each hook individually, to make sure that:
+      - each hook works properly outside of buildRustPackage
+      - each hook is usable independantly from each other
+  */
+  cargoSetupHook = stdenv.mkDerivation {
+    name = "test-cargoSetupHook";
+    src = ./hello;
+    cargoVendorDir = "hello";
+    nativeBuildInputs = [
+      rustPlatform.cargoSetupHook
+      cargo
+    ];
+    buildPhase = ''
+      cargo build --profile release --target ${stdenv.hostPlatform.rust.rustcTarget}
+    '';
+    installPhase = ''
+      mkdir -p $out/bin
+      mv target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/hello $out/bin/
+    '';
+  };
+
+  cargoBuildHook = stdenv.mkDerivation {
+    name = "test-cargoBuildHook";
+    src = ./hello;
+    cargoBuildType = "release";
+    "CARGO_TARGET_${stdenv.hostPlatform.rust.cargoEnvVarTarget}_LINKER" =
+      "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
+    nativeBuildInputs = [
+      rustPlatform.cargoBuildHook
+      cargo
+    ];
+    installPhase = ''
+      mkdir -p $out/bin
+      mv target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/hello $out/bin/
+    '';
+  };
+
+  cargoInstallHook = stdenv.mkDerivation {
+    name = "test-cargoInstallHook";
+    src = ./hello;
+    cargoBuildType = "release";
+    "CARGO_TARGET_${stdenv.hostPlatform.rust.cargoEnvVarTarget}_LINKER" =
+      "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
+    nativeBuildInputs = [
+      rustPlatform.cargoInstallHook
+      cargo
+    ];
+    buildPhase = ''
+      cargo build --profile release --target ${stdenv.hostPlatform.rust.rustcTarget}
+      runHook postBuild
+    '';
+  };
+
+  cargoCheckHook = stdenv.mkDerivation {
+    name = "test-cargoCheckHook";
+    src = ./hello;
+    cargoBuildType = "release";
+    "CARGO_TARGET_${stdenv.hostPlatform.rust.cargoEnvVarTarget}_LINKER" =
+      "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
+    nativeBuildInputs = [
+      rustPlatform.cargoCheckHook
+      cargo
+    ];
+    buildPhase = ''
+      cargo build --profile release --target ${stdenv.hostPlatform.rust.rustcTarget}
+      runHook postBuild
+    '';
+    installPhase = ''
+      mkdir -p $out/bin
+      mv target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/hello $out/bin/
+    '';
+    cargoCheckType = "release";
+    doCheck = true;
+  };
+
+  cargoNextestHook = stdenv.mkDerivation {
+    name = "test-cargoNextestHook";
+    src = ./hello;
+    cargoBuildType = "release";
+    "CARGO_TARGET_${stdenv.hostPlatform.rust.cargoEnvVarTarget}_LINKER" =
+      "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
+    nativeBuildInputs = [
+      rustPlatform.cargoNextestHook
+      cargo
+    ];
+    buildPhase = ''
+      cargo build --profile release --target ${stdenv.hostPlatform.rust.rustcTarget}
+      runHook postBuild
+    '';
+    installPhase = ''
+      mkdir -p $out/bin
+      mv target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/hello $out/bin/
+    '';
+    cargoCheckType = "release";
+    doCheck = true;
+  };
+}
diff --git a/pkgs/test/rust-hooks/hello/Cargo.lock b/pkgs/test/rust-hooks/hello/Cargo.lock
new file mode 100644
index 000000000000..c3aedd7700aa
--- /dev/null
+++ b/pkgs/test/rust-hooks/hello/Cargo.lock
@@ -0,0 +1,7 @@
+# This file is automatically @generated by Cargo.
+# It is not intended for manual editing.
+version = 3
+
+[[package]]
+name = "hello"
+version = "0.1.0"
diff --git a/pkgs/test/rust-hooks/hello/Cargo.toml b/pkgs/test/rust-hooks/hello/Cargo.toml
new file mode 100644
index 000000000000..fe619478a68c
--- /dev/null
+++ b/pkgs/test/rust-hooks/hello/Cargo.toml
@@ -0,0 +1,6 @@
+[package]
+name = "hello"
+version = "0.1.0"
+edition = "2021"
+
+[dependencies]
diff --git a/pkgs/test/rust-hooks/hello/src/hello.rs b/pkgs/test/rust-hooks/hello/src/hello.rs
new file mode 100644
index 000000000000..0cc3ffdd382e
--- /dev/null
+++ b/pkgs/test/rust-hooks/hello/src/hello.rs
@@ -0,0 +1,3 @@
+pub fn hello() -> &'static str {
+    return "Hello, world!";
+}
diff --git a/pkgs/test/rust-hooks/hello/src/lib.rs b/pkgs/test/rust-hooks/hello/src/lib.rs
new file mode 100644
index 000000000000..152adf1c8a0a
--- /dev/null
+++ b/pkgs/test/rust-hooks/hello/src/lib.rs
@@ -0,0 +1 @@
+pub mod hello;
diff --git a/pkgs/test/rust-hooks/hello/src/main.rs b/pkgs/test/rust-hooks/hello/src/main.rs
new file mode 100644
index 000000000000..dee351b57801
--- /dev/null
+++ b/pkgs/test/rust-hooks/hello/src/main.rs
@@ -0,0 +1,5 @@
+mod hello;
+
+fn main() {
+    println!("{}", hello::hello());
+}
diff --git a/pkgs/test/rust-hooks/hello/tests/my_test.rs b/pkgs/test/rust-hooks/hello/tests/my_test.rs
new file mode 100644
index 000000000000..e84057a42caa
--- /dev/null
+++ b/pkgs/test/rust-hooks/hello/tests/my_test.rs
@@ -0,0 +1,6 @@
+use hello::hello;
+
+#[test]
+fn test_hello() {
+    assert_eq!(hello::hello(), "Hello, world!");
+}
