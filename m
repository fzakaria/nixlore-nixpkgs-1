From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] rustPlatform.buildRustPackage: integrate cargo-c
Date: Sun, 16 Mar 2025 23:26:17 +0000
Message-ID: <390528.patch.6bf27fccb187@nixpkgs.nixlore.dev>
In-Reply-To: <390528@nixpkgs.nixlore.dev>
References: <390528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390528/commits/6bf27fccb1872b5c868fd55f6bce2114ef603e13
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/build-rust-package/default.nix       | 59 +++++++++++++++-
 .../rust/hooks/cargo-c-build-hook.sh          | 46 ++++++++++++
 .../rust/hooks/cargo-c-check-hook.sh          | 43 ++++++++++++
 .../rust/hooks/cargo-c-fixup-hook.sh          | 16 +++++
 .../rust/hooks/cargo-c-install-hook.sh        | 39 +++++++++++
 .../rust/hooks/cargo-c-setup-hook.sh          | 28 ++++++++
 pkgs/build-support/rust/hooks/default.nix     | 70 +++++++++++++++++++
 .../compilers/rust/make-rust-platform.nix     |  5 ++
 8 files changed, 305 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/build-support/rust/hooks/cargo-c-build-hook.sh
 create mode 100644 pkgs/build-support/rust/hooks/cargo-c-check-hook.sh
 create mode 100644 pkgs/build-support/rust/hooks/cargo-c-fixup-hook.sh
 create mode 100644 pkgs/build-support/rust/hooks/cargo-c-install-hook.sh
 create mode 100644 pkgs/build-support/rust/hooks/cargo-c-setup-hook.sh

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 665546481217..316166334c1b 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -9,12 +9,18 @@
   cargoInstallHook,
   cargoNextestHook,
   cargoSetupHook,
+  cargoCSetupHook,
+  cargoCBuildHook,
+  cargoCCheckHook,
+  cargoCInstallHook,
+  cargoCFixupHook,
   cargo,
   cargo-auditable,
   buildPackages,
   rustc,
   libiconv,
   windows,
+  testers,
 }:
 
 lib.extendMkDerivation {
@@ -61,6 +67,8 @@ lib.extendMkDerivation {
       checkFeatures ? buildFeatures,
       useNextest ? false,
       auditable ? !cargo-auditable.meta.broken,
+      buildCAPI ? buildCAPIOnly,
+      buildCAPIOnly ? false,
 
       depsExtraArgs ? { },
 
@@ -72,6 +80,8 @@ lib.extendMkDerivation {
       ...
     }@args:
 
+    assert buildCAPIOnly -> buildCAPI;
+
     lib.optionalAttrs (stdenv.hostPlatform.isDarwin && buildType == "debug") {
       RUSTFLAGS = "-C split-debuginfo=packed " + (args.RUSTFLAGS or "");
     }
@@ -150,6 +160,13 @@ lib.extendMkDerivation {
           cargoSetupHook
           rustc
           cargo
+        ]
+        ++ lib.optionals buildCAPI [
+          cargoCSetupHook
+          cargoCBuildHook
+          cargoCCheckHook
+          cargoCInstallHook
+          cargoCFixupHook
         ];
 
       buildInputs =
@@ -184,5 +201,45 @@ lib.extendMkDerivation {
         # default to Rust's platforms
         platforms = lib.intersectLists meta.platforms or lib.platforms.all rustc.targetPlatforms;
       };
-    };
+    }
+    // lib.optionalAttrs (buildCAPI) (
+      {
+        # separate outputs by default for C libraries
+        outputs =
+          args.outputs or [
+            "out"
+            "dev"
+          ];
+
+        # check pkg-config modules for C libraries
+        passthru = args.passthru or { } // {
+          tests = args.passthru.tests or { } // {
+            pkg-config =
+              args.passthru.tests.pkg-config or (lib.warnIfNot (finalAttrs ? meta.pkgConfigModules)
+                "buildRustPackage: No pkg-config modules defined in meta.pkgConfigModules for ${args.pname}"
+                (testers.testMetaPkgConfig finalAttrs.finalPackage)
+              );
+          };
+        };
+      }
+      // lib.optionalAttrs (buildCAPIOnly) {
+        buildPhase =
+          args.buildPhase or ''
+            runHook preBuild
+            runHook postBuild
+          '';
+
+        checkPhase =
+          args.checkPhase or ''
+            runHook preCheck
+            runHook postCheck
+          '';
+
+        installPhase =
+          args.installPhase or ''
+            runHook preInstall
+            runHook postInstall
+          '';
+      }
+    );
 }
diff --git a/pkgs/build-support/rust/hooks/cargo-c-build-hook.sh b/pkgs/build-support/rust/hooks/cargo-c-build-hook.sh
new file mode 100644
index 000000000000..1b0b378b1255
--- /dev/null
+++ b/pkgs/build-support/rust/hooks/cargo-c-build-hook.sh
@@ -0,0 +1,46 @@
+# shellcheck shell=bash disable=SC2514,SC2164
+
+cargoCBuildHook() {
+  echo "Executing cargoCBuildHook"
+
+  # let stdenv handle stripping
+  export "CARGO_PROFILE_${cargoBuildType@U}_STRIP"=false
+
+  if [ -n "${buildAndTestSubdir-}" ]; then
+    # ensure the output doesn't end up in the subdirectory
+    CARGO_TARGET_DIR="$(pwd)/target"
+    export CARGO_TARGET_DIR
+
+    pushd "${buildAndTestSubdir}"
+  fi
+
+  local -a flagsArray
+  concatTo flagsArray cargoCFlags cargoCInstallFlags
+
+  if [ "${cargoBuildType}" != "debug" ]; then
+    flagsArray+=("--profile" "${cargoBuildType}")
+  fi
+
+  if [ -n "${cargoBuildNoDefaultFeatures-}" ]; then
+    flagsArray+=("--no-default-features")
+  fi
+
+  if [ -n "${cargoBuildFeatures-}" ]; then
+    flagsArray+=("--features=$(concatStringsSep "," cargoBuildFeatures)")
+  fi
+
+  concatTo flagsArray cargoBuildFlags
+
+  echoCmd 'cargoCBuildHook flags' "${flagsArray[@]}"
+  @setEnv@ cargo cbuild "${flagsArray[@]}"
+
+  if [ -n "${buildAndTestSubdir-}" ]; then
+    popd
+  fi
+
+  echo "Finished cargoCBuildHook"
+}
+
+if [ -z "${dontCargoCBuild-}" ]; then
+  postBuildHooks+=(cargoCBuildHook)
+fi
diff --git a/pkgs/build-support/rust/hooks/cargo-c-check-hook.sh b/pkgs/build-support/rust/hooks/cargo-c-check-hook.sh
new file mode 100644
index 000000000000..52b7fb855afd
--- /dev/null
+++ b/pkgs/build-support/rust/hooks/cargo-c-check-hook.sh
@@ -0,0 +1,43 @@
+cargoCCheckHook() {
+  echo "Executing cargoCCheckHook"
+
+  if [ -n "${buildAndTestSubdir-}" ]; then
+    pushd "${buildAndTestSubdir}"
+  fi
+
+  local -a flagsArray
+  concatTo flagsArray cargoCFlags
+
+  export RUST_TEST_THREADS="$NIX_BUILD_CORES"
+  if [ -n "${dontUseCargoParallelTests-}" ]; then
+    RUST_TEST_THREADS=1
+  fi
+
+  if [ "${cargoCheckType}" != "debug" ]; then
+    flagsArray+=("--profile" "${cargoCheckType}")
+  fi
+
+  if [ -n "${cargoCheckNoDefaultFeatures-}" ]; then
+    flagsArray+=("--no-default-features")
+  fi
+
+  if [ -n "${cargoCheckFeatures-}" ]; then
+    flagsArray+=("--features=$(concatStringsSep "," cargoCheckFeatures)")
+  fi
+
+  prependToVar checkFlags --
+  concatTo flagsArray cargoTestFlags checkFlags checkFlagsArray
+
+  echoCmd 'cargoCCheckHook flags' "${flagsArray[@]}"
+  @setEnv@ cargo ctest "${flagsArray[@]}"
+
+  if [ -n "${buildAndTestSubdir-}" ]; then
+    popd
+  fi
+
+  echo "Finished cargoCCheckHook"
+}
+
+if [ -z "${dontCargoCCheck-}"]; then
+  postCheckHooks+=(cargoCCheckHook)
+fi
diff --git a/pkgs/build-support/rust/hooks/cargo-c-fixup-hook.sh b/pkgs/build-support/rust/hooks/cargo-c-fixup-hook.sh
new file mode 100644
index 000000000000..aea258738899
--- /dev/null
+++ b/pkgs/build-support/rust/hooks/cargo-c-fixup-hook.sh
@@ -0,0 +1,16 @@
+# shellcheck shell=bash disable=SC2514
+
+cargoCFixupHook() {
+  echo "Executing cargoCFixupHook"
+
+  # remove static library archives
+  if [ -z "${dontDisableStatic-}" ]; then
+    find "${!outputLib}/lib" \( -type f -o -type l \) -name '*.@staticLibrary@' -delete
+  fi
+
+  echo "Finished cargoCFixupHook"
+}
+
+if [ -z "${dontCargoCFixup-}"]; then
+  postFixupHooks+=(cargoCFixupHook)
+fi
diff --git a/pkgs/build-support/rust/hooks/cargo-c-install-hook.sh b/pkgs/build-support/rust/hooks/cargo-c-install-hook.sh
new file mode 100644
index 000000000000..a713ca41eb4e
--- /dev/null
+++ b/pkgs/build-support/rust/hooks/cargo-c-install-hook.sh
@@ -0,0 +1,39 @@
+# shellcheck shell=bash disable=SC2164
+
+cargoCInstallHook() {
+  echo "Executing cargoCInstallHook"
+
+  if [ -n "${buildAndTestSubdir-}" ]; then
+    pushd "$buildAndTestSubdir"
+  fi
+
+  local -a flagsArray
+  concatTo flagsArray cargoCFlags cargoCInstallFlags
+
+  if [ "${cargoBuildType}" != "debug" ]; then
+    flagsArray+=("--profile" "${cargoBuildType}")
+  fi
+
+  if [ -n "${cargoBuildNoDefaultFeatures-}" ]; then
+    flagsArray+=("--no-default-features")
+  fi
+
+  if [ -n "${cargoBuildFeatures-}" ]; then
+    flagsArray+=("--features=$(concatStringsSep "," cargoBuildFeatures)")
+  fi
+
+  concatTo flagsArray cargoBuildFlags
+
+  echoCmd 'cargoCInstallHook flags' "${flagsArray[@]}"
+  @setEnv@ cargo cinstall "${flagsArray[@]}"
+
+  if [ -n "${buildAndTestSubdir-}" ]; then
+    popd
+  fi
+
+  echo "Finished cargoCInstallHook"
+}
+
+if [ -z "${dontCargoCInstall-}"]; then
+  appendToVar postInstallHooks cargoCInstallHook
+fi
diff --git a/pkgs/build-support/rust/hooks/cargo-c-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-c-setup-hook.sh
new file mode 100644
index 000000000000..5972700c1d3e
--- /dev/null
+++ b/pkgs/build-support/rust/hooks/cargo-c-setup-hook.sh
@@ -0,0 +1,28 @@
+# shellcheck shell=bash disable=SC2514
+
+cargoCSetupPhase() {
+  echo "Executing cargoCSetupPhase"
+
+  prependToVar cargoCFlags \
+    -j "$NIX_BUILD_CORES" \
+    --target @rustcTarget@ \
+    --frozen
+
+  if [ -z "${dontDisableStatic-}" ]; then
+    prependToVar cargoCInstallFlags \
+      --library-type cdylib
+  fi
+
+  prependToVar cargoCInstallFlags \
+    --prefix "$out" \
+    --libdir "${!outputLib}/lib" \
+    --includedir "${!outputInclude}/include" \
+    --bindir "${!outputBin}/bin" \
+    --pkgconfigdir "${!outputDev}/lib/pkgconfig"
+
+  echo "Finished cargoCSetupPhase"
+}
+
+if [ -z "${dontCargoCSetup-}" ]; then
+  prePhases+=(cargoCSetupPhase)
+fi
diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index 21278ec382d1..1ce44b726018 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -12,6 +12,7 @@
   rustc,
   stdenv,
   pkgsTargetTarget,
+  removeReferencesTo,
 
   # This confusingly-named parameter indicates the *subdirectory of
   # `target/` from which to copy the build artifacts.  It is derived
@@ -155,4 +156,73 @@
       };
     } ./rust-bindgen-hook.sh
   ) { };
+
+  cargoCSetupHook = callPackage (
+    { }:
+    makeSetupHook {
+      name = "cargo-c-setup-hook.sh";
+      substitutions = {
+        inherit (stdenv.targetPlatform.rust) rustcTarget;
+      };
+    } ./cargo-c-setup-hook.sh
+  ) { };
+
+  cargoCBuildHook = callPackage (
+    { pkgsHostTarget }:
+    makeSetupHook {
+      name = "cargo-c-build-hook.sh";
+      propagatedBuildInputs = [
+        pkgsHostTarget.cargo-c
+        pkgsHostTarget.cargo
+        pkgsHostTarget.rustc
+      ];
+      substitutions = {
+        inherit (stdenv.targetPlatform.rust) rustcTarget;
+        inherit (rust.envVars) setEnv;
+      };
+    } ./cargo-c-build-hook.sh
+  ) { };
+
+  cargoCCheckHook = callPackage (
+    { pkgsHostTarget }:
+    makeSetupHook {
+      name = "cargo-c-check-hook.sh";
+      propagatedBuildInputs = [
+        pkgsHostTarget.cargo-c
+        pkgsHostTarget.cargo
+        pkgsHostTarget.rustc
+      ];
+      substitutions = {
+        inherit (stdenv.targetPlatform.rust) rustcTarget;
+        inherit (rust.envVars) setEnv;
+      };
+    } ./cargo-c-check-hook.sh
+  ) { };
+
+  cargoCInstallHook = callPackage (
+    { pkgsHostTarget }:
+    makeSetupHook {
+      name = "cargo-c-install-hook.sh";
+      propagatedBuildInputs = [
+        pkgsHostTarget.cargo-c
+        pkgsHostTarget.cargo
+        pkgsHostTarget.rustc
+        pkgsHostTarget.validatePkgConfig
+      ];
+      substitutions = {
+        inherit (stdenv.targetPlatform.rust) rustcTarget;
+        inherit (rust.envVars) setEnv;
+      };
+    } ./cargo-c-install-hook.sh
+  ) { };
+
+  cargoCFixupHook = callPackage (
+    { }:
+    makeSetupHook {
+      name = "cargo-c-fixup-hook.sh";
+      substitutions = {
+        inherit (stdenv.targetPlatform.extensions) staticLibrary;
+      };
+    } ./cargo-c-fixup-hook.sh
+  ) { };
 }
diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
index e7d0da9cbb5b..a468baac6a39 100644
--- a/pkgs/development/compilers/rust/make-rust-platform.nix
+++ b/pkgs/development/compilers/rust/make-rust-platform.nix
@@ -73,6 +73,11 @@
         cargoSetupHook
         maturinBuildHook
         bindgenHook
+        cargoCSetupHook
+        cargoCBuildHook
+        cargoCCheckHook
+        cargoCInstallHook
+        cargoCFixupHook
         ;
     };
 })
