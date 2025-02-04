From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust/hooks: move tests to hooks and add to passthru
Date: Tue, 04 Feb 2025 05:07:13 +0000
Message-ID: <379269.patch.154f977ac6fd@nixpkgs.nixlore.dev>
In-Reply-To: <379269@nixpkgs.nixlore.dev>
References: <379269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379269/commits/154f977ac6fd9fda34545f9117bc4724cac8d1bf
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/hooks/default.nix     |  38 ++++++-
 .../build-support/rust/hooks/test/default.nix | 104 ++++++++++++++++++
 .../test/example-rust-project/Cargo.lock      |   7 ++
 .../test/example-rust-project/Cargo.toml      |   6 +
 .../test/example-rust-project/src/hello.rs    |   3 +
 .../test/example-rust-project/src/lib.rs      |   1 +
 .../test/example-rust-project/src/main.rs     |   5 +
 .../example-rust-project/tests/my_test.rs     |   6 +
 pkgs/test/default.nix                         |   2 +-
 pkgs/test/rust-hooks/default.nix              | 104 ------------------
 pkgs/test/rust-hooks/hello/Cargo.lock         |   7 --
 pkgs/test/rust-hooks/hello/Cargo.toml         |   6 -
 pkgs/test/rust-hooks/hello/src/hello.rs       |   3 -
 pkgs/test/rust-hooks/hello/src/lib.rs         |   1 -
 pkgs/test/rust-hooks/hello/src/main.rs        |   5 -
 pkgs/test/rust-hooks/hello/tests/my_test.rs   |   6 -
 16 files changed, 170 insertions(+), 134 deletions(-)
 create mode 100644 pkgs/build-support/rust/hooks/test/default.nix
 create mode 100644 pkgs/build-support/rust/hooks/test/example-rust-project/Cargo.lock
 create mode 100644 pkgs/build-support/rust/hooks/test/example-rust-project/Cargo.toml
 create mode 100644 pkgs/build-support/rust/hooks/test/example-rust-project/src/hello.rs
 create mode 100644 pkgs/build-support/rust/hooks/test/example-rust-project/src/lib.rs
 create mode 100644 pkgs/build-support/rust/hooks/test/example-rust-project/src/main.rs
 create mode 100644 pkgs/build-support/rust/hooks/test/example-rust-project/tests/my_test.rs
 delete mode 100644 pkgs/test/rust-hooks/default.nix
 delete mode 100644 pkgs/test/rust-hooks/hello/Cargo.lock
 delete mode 100644 pkgs/test/rust-hooks/hello/Cargo.toml
 delete mode 100644 pkgs/test/rust-hooks/hello/src/hello.rs
 delete mode 100644 pkgs/test/rust-hooks/hello/src/lib.rs
 delete mode 100644 pkgs/test/rust-hooks/hello/src/main.rs
 delete mode 100644 pkgs/test/rust-hooks/hello/tests/my_test.rs

diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index f8feb79000ab..76baa7d18168 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -17,8 +17,9 @@
   # `target/` from which to copy the build artifacts.  It is derived
   # from a stdenv platform (or a JSON file).
   target ? stdenv.targetPlatform.rust.cargoShortTarget,
+  tests,
+  pkgsCross,
 }:
-
 {
   cargoBuildHook = callPackage (
     { }:
@@ -27,6 +28,13 @@
       substitutions = {
         inherit (stdenv.targetPlatform.rust) rustcTarget;
       };
+      passthru.tests =
+        {
+          test = tests.rust-hooks.cargoBuildHook;
+        }
+        // lib.optionalAttrs (stdenv.isLinux) {
+          testCross = pkgsCross.riscv64.tests.rust-hooks.cargoBuildHook;
+        };
     } ./cargo-build-hook.sh
   ) { };
 
@@ -37,6 +45,13 @@
       substitutions = {
         inherit (stdenv.targetPlatform.rust) rustcTarget;
       };
+      passthru.tests =
+        {
+          test = tests.rust-hooks.cargoCheckHook;
+        }
+        // lib.optionalAttrs (stdenv.isLinux) {
+          testCross = pkgsCross.riscv64.tests.rust-hooks.cargoCheckHook;
+        };
     } ./cargo-check-hook.sh
   ) { };
 
@@ -47,6 +62,13 @@
       substitutions = {
         targetSubdirectory = target;
       };
+      passthru.tests =
+        {
+          test = tests.rust-hooks.cargoInstallHook;
+        }
+        // lib.optionalAttrs (stdenv.isLinux) {
+          testCross = pkgsCross.riscv64.tests.rust-hooks.cargoInstallHook;
+        };
     } ./cargo-install-hook.sh
   ) { };
 
@@ -58,6 +80,13 @@
       substitutions = {
         inherit (stdenv.targetPlatform.rust) rustcTarget;
       };
+      passthru.tests =
+        {
+          test = tests.rust-hooks.cargoNextestHook;
+        }
+        // lib.optionalAttrs (stdenv.isLinux) {
+          testCross = pkgsCross.riscv64.tests.rust-hooks.cargoNextestHook;
+        };
     } ./cargo-nextest-hook.sh
   ) { };
 
@@ -86,6 +115,13 @@
             }crt-static" ]
           '';
       };
+      passthru.tests =
+        {
+          test = tests.rust-hooks.cargoSetupHook;
+        }
+        // lib.optionalAttrs (stdenv.isLinux) {
+          testCross = pkgsCross.riscv64.tests.rust-hooks.cargoSetupHook;
+        };
     } ./cargo-setup-hook.sh
   ) { };
 
diff --git a/pkgs/build-support/rust/hooks/test/default.nix b/pkgs/build-support/rust/hooks/test/default.nix
new file mode 100644
index 000000000000..774f0ee54860
--- /dev/null
+++ b/pkgs/build-support/rust/hooks/test/default.nix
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
+    src = ./example-rust-project;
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
+    src = ./example-rust-project;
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
+    src = ./example-rust-project;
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
+    src = ./example-rust-project;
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
+    src = ./example-rust-project;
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
diff --git a/pkgs/build-support/rust/hooks/test/example-rust-project/Cargo.lock b/pkgs/build-support/rust/hooks/test/example-rust-project/Cargo.lock
new file mode 100644
index 000000000000..c3aedd7700aa
--- /dev/null
+++ b/pkgs/build-support/rust/hooks/test/example-rust-project/Cargo.lock
@@ -0,0 +1,7 @@
+# This file is automatically @generated by Cargo.
+# It is not intended for manual editing.
+version = 3
+
+[[package]]
+name = "hello"
+version = "0.1.0"
diff --git a/pkgs/build-support/rust/hooks/test/example-rust-project/Cargo.toml b/pkgs/build-support/rust/hooks/test/example-rust-project/Cargo.toml
new file mode 100644
index 000000000000..fe619478a68c
--- /dev/null
+++ b/pkgs/build-support/rust/hooks/test/example-rust-project/Cargo.toml
@@ -0,0 +1,6 @@
+[package]
+name = "hello"
+version = "0.1.0"
+edition = "2021"
+
+[dependencies]
diff --git a/pkgs/build-support/rust/hooks/test/example-rust-project/src/hello.rs b/pkgs/build-support/rust/hooks/test/example-rust-project/src/hello.rs
new file mode 100644
index 000000000000..0cc3ffdd382e
--- /dev/null
+++ b/pkgs/build-support/rust/hooks/test/example-rust-project/src/hello.rs
@@ -0,0 +1,3 @@
+pub fn hello() -> &'static str {
+    return "Hello, world!";
+}
diff --git a/pkgs/build-support/rust/hooks/test/example-rust-project/src/lib.rs b/pkgs/build-support/rust/hooks/test/example-rust-project/src/lib.rs
new file mode 100644
index 000000000000..152adf1c8a0a
--- /dev/null
+++ b/pkgs/build-support/rust/hooks/test/example-rust-project/src/lib.rs
@@ -0,0 +1 @@
+pub mod hello;
diff --git a/pkgs/build-support/rust/hooks/test/example-rust-project/src/main.rs b/pkgs/build-support/rust/hooks/test/example-rust-project/src/main.rs
new file mode 100644
index 000000000000..dee351b57801
--- /dev/null
+++ b/pkgs/build-support/rust/hooks/test/example-rust-project/src/main.rs
@@ -0,0 +1,5 @@
+mod hello;
+
+fn main() {
+    println!("{}", hello::hello());
+}
diff --git a/pkgs/build-support/rust/hooks/test/example-rust-project/tests/my_test.rs b/pkgs/build-support/rust/hooks/test/example-rust-project/tests/my_test.rs
new file mode 100644
index 000000000000..e84057a42caa
--- /dev/null
+++ b/pkgs/build-support/rust/hooks/test/example-rust-project/tests/my_test.rs
@@ -0,0 +1,6 @@
+use hello::hello;
+
+#[test]
+fn test_hello() {
+    assert_eq!(hello::hello(), "Hello, world!");
+}
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 7fc0943ba44e..dfeeef7fcf4f 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -211,5 +211,5 @@ with pkgs;
 
   build-environment-info = callPackage ./build-environment-info { };
 
-  rust-hooks = recurseIntoAttrs (callPackages ./rust-hooks { });
+  rust-hooks = recurseIntoAttrs (callPackages ../build-support/rust/hooks/test { });
 }
diff --git a/pkgs/test/rust-hooks/default.nix b/pkgs/test/rust-hooks/default.nix
deleted file mode 100644
index edd2ee29e16d..000000000000
--- a/pkgs/test/rust-hooks/default.nix
+++ /dev/null
@@ -1,104 +0,0 @@
-{
-  rustPlatform,
-  stdenv,
-  cargo,
-}:
-{
-  /*
-    test each hook individually, to make sure that:
-      - each hook works properly outside of buildRustPackage
-      - each hook is usable independantly from each other
-  */
-  cargoSetupHook = stdenv.mkDerivation {
-    name = "test-cargoSetupHook";
-    src = ./hello;
-    cargoVendorDir = "hello";
-    nativeBuildInputs = [
-      rustPlatform.cargoSetupHook
-      cargo
-    ];
-    buildPhase = ''
-      cargo build --profile release --target ${stdenv.hostPlatform.rust.rustcTarget}
-    '';
-    installPhase = ''
-      mkdir -p $out/bin
-      mv target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/hello $out/bin/
-    '';
-  };
-
-  cargoBuildHook = stdenv.mkDerivation {
-    name = "test-cargoBuildHook";
-    src = ./hello;
-    cargoBuildType = "release";
-    "CARGO_TARGET_${stdenv.hostPlatform.rust.cargoEnvVarTarget}_LINKER" =
-      "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
-    nativeBuildInputs = [
-      rustPlatform.cargoBuildHook
-      cargo
-    ];
-    installPhase = ''
-      mkdir -p $out/bin
-      mv target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/hello $out/bin/
-    '';
-  };
-
-  cargoInstallHook = stdenv.mkDerivation {
-    name = "test-cargoInstallHook";
-    src = ./hello;
-    cargoBuildType = "release";
-    "CARGO_TARGET_${stdenv.hostPlatform.rust.cargoEnvVarTarget}_LINKER" =
-      "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
-    nativeBuildInputs = [
-      rustPlatform.cargoInstallHook
-      cargo
-    ];
-    buildPhase = ''
-      cargo build --profile release --target ${stdenv.hostPlatform.rust.rustcTarget}
-      runHook postBuild
-    '';
-  };
-
-  cargoCheckHook = stdenv.mkDerivation {
-    name = "test-cargoCheckHook";
-    src = ./hello;
-    cargoBuildType = "release";
-    "CARGO_TARGET_${stdenv.hostPlatform.rust.cargoEnvVarTarget}_LINKER" =
-      "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
-    nativeBuildInputs = [
-      rustPlatform.cargoCheckHook
-      cargo
-    ];
-    buildPhase = ''
-      cargo build --profile release --target ${stdenv.hostPlatform.rust.rustcTarget}
-      runHook postBuild
-    '';
-    installPhase = ''
-      mkdir -p $out/bin
-      mv target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/hello $out/bin/
-    '';
-    cargoCheckType = "release";
-    doCheck = true;
-  };
-
-  cargoNextestHook = stdenv.mkDerivation {
-    name = "test-cargoNextestHook";
-    src = ./hello;
-    cargoBuildType = "release";
-    "CARGO_TARGET_${stdenv.hostPlatform.rust.cargoEnvVarTarget}_LINKER" =
-      "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
-    nativeBuildInputs = [
-      rustPlatform.cargoNextestHook
-      cargo
-    ];
-    buildPhase = ''
-      cargo build --profile release --target ${stdenv.hostPlatform.rust.rustcTarget}
-      runHook postBuild
-    '';
-    installPhase = ''
-      mkdir -p $out/bin
-      mv target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/hello $out/bin/
-    '';
-    cargoCheckType = "release";
-    doCheck = true;
-  };
-}
diff --git a/pkgs/test/rust-hooks/hello/Cargo.lock b/pkgs/test/rust-hooks/hello/Cargo.lock
deleted file mode 100644
index c3aedd7700aa..000000000000
--- a/pkgs/test/rust-hooks/hello/Cargo.lock
+++ /dev/null
@@ -1,7 +0,0 @@
-# This file is automatically @generated by Cargo.
-# It is not intended for manual editing.
-version = 3
-
-[[package]]
-name = "hello"
-version = "0.1.0"
diff --git a/pkgs/test/rust-hooks/hello/Cargo.toml b/pkgs/test/rust-hooks/hello/Cargo.toml
deleted file mode 100644
index fe619478a68c..000000000000
--- a/pkgs/test/rust-hooks/hello/Cargo.toml
+++ /dev/null
@@ -1,6 +0,0 @@
-[package]
-name = "hello"
-version = "0.1.0"
-edition = "2021"
-
-[dependencies]
diff --git a/pkgs/test/rust-hooks/hello/src/hello.rs b/pkgs/test/rust-hooks/hello/src/hello.rs
deleted file mode 100644
index 0cc3ffdd382e..000000000000
--- a/pkgs/test/rust-hooks/hello/src/hello.rs
+++ /dev/null
@@ -1,3 +0,0 @@
-pub fn hello() -> &'static str {
-    return "Hello, world!";
-}
diff --git a/pkgs/test/rust-hooks/hello/src/lib.rs b/pkgs/test/rust-hooks/hello/src/lib.rs
deleted file mode 100644
index 152adf1c8a0a..000000000000
--- a/pkgs/test/rust-hooks/hello/src/lib.rs
+++ /dev/null
@@ -1 +0,0 @@
-pub mod hello;
diff --git a/pkgs/test/rust-hooks/hello/src/main.rs b/pkgs/test/rust-hooks/hello/src/main.rs
deleted file mode 100644
index dee351b57801..000000000000
--- a/pkgs/test/rust-hooks/hello/src/main.rs
+++ /dev/null
@@ -1,5 +0,0 @@
-mod hello;
-
-fn main() {
-    println!("{}", hello::hello());
-}
diff --git a/pkgs/test/rust-hooks/hello/tests/my_test.rs b/pkgs/test/rust-hooks/hello/tests/my_test.rs
deleted file mode 100644
index e84057a42caa..000000000000
--- a/pkgs/test/rust-hooks/hello/tests/my_test.rs
+++ /dev/null
@@ -1,6 +0,0 @@
-use hello::hello;
-
-#[test]
-fn test_hello() {
-    assert_eq!(hello::hello(), "Hello, world!");
-}
