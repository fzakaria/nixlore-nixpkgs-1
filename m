From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] doc: remove `rec`, use `finalAttrs` pattern
Date: Mon, 07 Apr 2025 15:51:10 +0000
Message-ID: <396846.patch.21a9af814a8a@nixpkgs.nixlore.dev>
In-Reply-To: <396846@nixpkgs.nixlore.dev>
References: <396846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396846/commits/21a9af814a8a5554d68175232e5fba82f114f4a1
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/tauri.section.md                    |   8 +-
 doc/languages-frameworks/android.section.md   |  12 +-
 doc/languages-frameworks/go.section.md        |  11 +-
 doc/languages-frameworks/maven.section.md     |  76 ++++--
 doc/languages-frameworks/python.section.md    |  17 +-
 doc/languages-frameworks/rust.section.md      | 237 +++++++++---------
 doc/languages-frameworks/swift.section.md     |  19 +-
 doc/languages-frameworks/texlive.section.md   |   6 +-
 doc/stdenv/stdenv.chapter.md                  |  46 +++-
 .../adding-custom-packages.section.md         |  14 +-
 10 files changed, 260 insertions(+), 186 deletions(-)

diff --git a/doc/hooks/tauri.section.md b/doc/hooks/tauri.section.md
index 400e493d7fee..675032f0b541 100644
--- a/doc/hooks/tauri.section.md
+++ b/doc/hooks/tauri.section.md
@@ -23,7 +23,7 @@ In Nixpkgs, `cargo-tauri.hook` overrides the default build and install phases.
   wrapGAppsHook4,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   # . . .
 
   useFetchCargoVendor = true;
@@ -31,8 +31,8 @@ rustPlatform.buildRustPackage rec {
 
   # Assuming our app's frontend uses `npm` as a package manager
   npmDeps = fetchNpmDeps {
-    name = "${pname}-npm-deps-${version}";
-    inherit src;
+    name = "${finalAttrs.pname}-npm-deps-${finalAttrs.version}";
+    inherit (finalAttrs) src;
     hash = "...";
   };
 
@@ -62,7 +62,7 @@ rustPlatform.buildRustPackage rec {
   buildAndTestSubdir = cargoRoot;
 
   # . . .
-}
+})
 ```
 
 ## Variables controlling cargo-tauri {#tauri-hook-variables-controlling}
diff --git a/doc/languages-frameworks/android.section.md b/doc/languages-frameworks/android.section.md
index b640ba8d5011..09a9c49e24b7 100644
--- a/doc/languages-frameworks/android.section.md
+++ b/doc/languages-frameworks/android.section.md
@@ -255,10 +255,12 @@ let
 
   # Use buildToolsVersion when you define androidComposition
   androidComposition = <...>;
-in
-pkgs.mkShell rec {
+
   ANDROID_HOME = "${androidComposition.androidsdk}/libexec/android-sdk";
   ANDROID_NDK_ROOT = "${ANDROID_HOME}/ndk-bundle";
+in
+pkgs.mkShell {
+  inherit ANDROID_HOME ANDROID_NDK_ROOT;
 
   # Use the same buildToolsVersion here
   GRADLE_OPTS = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${ANDROID_HOME}/build-tools/${buildToolsVersion}/aapt2";
@@ -275,10 +277,12 @@ let
 
   # Use cmakeVersion when you define androidComposition
   androidComposition = <...>;
-in
-pkgs.mkShell rec {
+
   ANDROID_HOME = "${androidComposition.androidsdk}/libexec/android-sdk";
   ANDROID_NDK_ROOT = "${ANDROID_HOME}/ndk-bundle";
+in
+pkgs.mkShell {
+  inherit ANDROID_HOME ANDROID_NDK_ROOT;
 
   # Use the same cmakeVersion here
   shellHook = ''
diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
index 6c04e5760782..1fcbe6b196b7 100644
--- a/doc/languages-frameworks/go.section.md
+++ b/doc/languages-frameworks/go.section.md
@@ -13,14 +13,14 @@ The following is an example expression using `buildGoModule`:
 
 ```nix
 {
-  pet = buildGoModule rec {
+  pet = buildGoModule (finalAttrs: {
     pname = "pet";
     version = "0.3.4";
 
     src = fetchFromGitHub {
       owner = "knqyf263";
       repo = "pet";
-      rev = "v${version}";
+      tag = "v${finalAttrs.version}";
       hash = "sha256-Gjw1dRrgM8D3G7v6WIM2+50r4HmTXvx0Xxme2fH9TlQ=";
     };
 
@@ -32,7 +32,7 @@ The following is an example expression using `buildGoModule`:
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [ kalbasit ];
     };
-  };
+  });
 }
 ```
 
@@ -69,7 +69,6 @@ You can read more about [vendoring in the Go documentation](https://go.dev/ref/m
 To obtain the hash, set `vendorHash = lib.fakeHash;` and run the build. ([more details here](#sec-source-hashes)).
 Another way is to use use `nix-prefetch` to obtain the hash. The following command gets the value of `vendorHash` for package `pet`:
 
-
 ```sh
 cd path/to/nixpkgs
 nix-prefetch -E "{ sha256 }: ((import ./. { }).my-package.overrideAttrs { vendorHash = sha256; }).goModules"
@@ -104,13 +103,11 @@ if any dependency has case-insensitive conflicts which will produce platform-dep
 
 Defaults to `false`.
 
-
 ### `modPostBuild` {#var-go-modPostBuild}
 
 Shell commands to run after the build of the goModules executes `go mod vendor`, and before calculating fixed output derivation's `vendorHash`.
 Note that if you change this attribute, you need to update `vendorHash` attribute.
 
-
 ### `modRoot` {#var-go-modRoot}
 
 The root directory of the Go module that contains the `go.mod` file.
@@ -133,7 +130,7 @@ The most common use case for this argument is to make the resulting executable a
 
 ### `tags` {#var-go-tags}
 
-A string list of [Go build tags (also called build constraints)](https://pkg.go.dev/cmd/go#hdr-Build_constraints) that are passed via the `-tags` argument of `go build`.  These constraints control whether Go files from the source should be included in the build. For example:
+A string list of [Go build tags (also called build constraints)](https://pkg.go.dev/cmd/go#hdr-Build_constraints) that are passed via the `-tags` argument of `go build`. These constraints control whether Go files from the source should be included in the build. For example:
 
 ```nix
 {
diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
index 98fe4c7bf70b..c8102a6afc53 100644
--- a/doc/languages-frameworks/maven.section.md
+++ b/doc/languages-frameworks/maven.section.md
@@ -287,11 +287,17 @@ Traditionally the Maven repository is at `~/.m2/repository`. We will override th
 :::
 
 ```nix
-{ lib, stdenv, maven }:
+{
+  lib,
+  stdenv,
+  maven,
+}:
 stdenv.mkDerivation {
   name = "maven-repository";
   buildInputs = [ maven ];
+
   src = ./.; # or fetchFromGitHub, cleanSourceWith, etc
+
   buildPhase = ''
     runHook preBuild
 
@@ -315,6 +321,7 @@ stdenv.mkDerivation {
 
   # don't do any fixup
   dontFixup = true;
+
   outputHashAlgo = null;
   outputHashMode = "recursive";
   # replace this with the correct SHA256
@@ -349,10 +356,16 @@ If your package uses _SNAPSHOT_ dependencies or _version ranges_; there is a str
 Regardless of which strategy is chosen above, the step to build the derivation is the same.
 
 ```nix
-{ stdenv, maven, callPackage }:
-# pick a repository derivation, here we will use buildMaven
-let repository = callPackage ./build-maven-repository.nix { };
-in stdenv.mkDerivation rec {
+{
+  stdenv,
+  maven,
+  callPackage,
+}:
+let
+  # pick a repository derivation, here we will use buildMaven
+  repository = callPackage ./build-maven-repository.nix { };
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "maven-demo";
   version = "1.0";
 
@@ -371,11 +384,11 @@ in stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    install -Dm644 target/${pname}-${version}.jar $out/share/java
+    install -Dm644 target/${finalAttrs.pname}-${finalAttrs.version}.jar $out/share/java
 
     runHook postInstall
   '';
-}
+})
 ```
 
 ::: {.tip}
@@ -413,15 +426,21 @@ We will read the Maven repository and flatten it to a single list. This list wil
 We make sure to provide this classpath to the `makeWrapper`.
 
 ```nix
-{ stdenv, maven, callPackage, makeWrapper, jre }:
+{
+  stdenv,
+  maven,
+  callPackage,
+  makeWrapper,
+  jre,
+}:
 let
   repository = callPackage ./build-maven-repository.nix { };
-in stdenv.mkDerivation rec {
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "maven-demo";
   version = "1.0";
 
-  src = builtins.fetchTarball
-    "https://github.com/fzakaria/nixos-maven-example/archive/main.tar.gz";
+  src = builtins.fetchTarball "https://github.com/fzakaria/nixos-maven-example/archive/main.tar.gz";
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ maven ];
 
@@ -440,16 +459,16 @@ in stdenv.mkDerivation rec {
     mkdir -p $out/bin
 
     classpath=$(find ${repository} -name "*.jar" -printf ':%h/%f');
-    install -Dm644 target/${pname}-${version}.jar $out/share/java
+    install -Dm644 target/${finalAttrs.pname}-${finalAttrs.version}.jar $out/share/java
     # create a wrapper that will automatically set the classpath
     # this should be the paths from the dependency derivation
-    makeWrapper ${jre}/bin/java $out/bin/${pname} \
-          --add-flags "-classpath $out/share/java/${pname}-${version}.jar:''${classpath#:}" \
+    makeWrapper ${jre}/bin/java $out/bin/${finalAttrs.pname} \
+          --add-flags "-classpath $out/share/java/${finalAttrs.pname}-${finalAttrs.version}.jar:''${classpath#:}" \
           --add-flags "Main"
 
     runHook postInstall
   '';
-}
+})
 ```
 
 #### MANIFEST file via Maven Plugin {#manifest-file-via-maven-plugin}
@@ -499,15 +518,22 @@ Main-Class: Main
 We will modify the derivation above to add a symlink to our repository so that it's accessible to our JAR during the `installPhase`.
 
 ```nix
-{ stdenv, maven, callPackage, makeWrapper, jre }:
-# pick a repository derivation, here we will use buildMaven
-let repository = callPackage ./build-maven-repository.nix { };
-in stdenv.mkDerivation rec {
+{
+  stdenv,
+  maven,
+  callPackage,
+  makeWrapper,
+  jre,
+}:
+let
+  # pick a repository derivation, here we will use buildMaven
+  repository = callPackage ./build-maven-repository.nix { };
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "maven-demo";
   version = "1.0";
 
-  src = builtins.fetchTarball
-    "https://github.com/fzakaria/nixos-maven-example/archive/main.tar.gz";
+  src = builtins.fetchTarball "https://github.com/fzakaria/nixos-maven-example/archive/main.tar.gz";
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ maven ];
 
@@ -528,15 +554,15 @@ in stdenv.mkDerivation rec {
     # create a symbolic link for the repository directory
     ln -s ${repository} $out/repository
 
-    install -Dm644 target/${pname}-${version}.jar $out/share/java
+    install -Dm644 target/${finalAttrs.pname}-${finalAttrs.version}.jar $out/share/java
     # create a wrapper that will automatically set the classpath
     # this should be the paths from the dependency derivation
-    makeWrapper ${jre}/bin/java $out/bin/${pname} \
-          --add-flags "-jar $out/share/java/${pname}-${version}.jar"
+    makeWrapper ${jre}/bin/java $out/bin/${finalAttrs.pname} \
+          --add-flags "-jar $out/share/java/${finalAttrs.pname}-${finalAttrs.version}.jar"
 
     runHook postInstall
   '';
-}
+})
 ```
 ::: {.note}
 Our script produces a dependency on `jre` rather than `jdk` to restrict the runtime closure necessary to run the application.
diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index bbc5da116a6a..45503d488409 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -1737,10 +1737,11 @@ with import <nixpkgs> { };
 
 let
   pythonPackages = python3Packages;
-in pkgs.mkShell rec {
+in
+pkgs.mkShell {
   name = "impurePythonEnv";
-  venvDir = "./.venv";
-  buildInputs = [
+
+  packages = [
     # A Python interpreter including the 'venv' module is required to bootstrap
     # the environment.
     pythonPackages.python
@@ -1766,6 +1767,8 @@ in pkgs.mkShell rec {
     zlib
   ];
 
+  venvDir = "./.venv";
+
   # Run this command, only after creating the virtual environment
   postVenvCreation = ''
     unset SOURCE_DATE_EPOCH
@@ -1778,7 +1781,6 @@ in pkgs.mkShell rec {
     # allow pip to install wheels
     unset SOURCE_DATE_EPOCH
   '';
-
 }
 ```
 
@@ -1792,9 +1794,11 @@ with import <nixpkgs> { };
 let
   venvDir = "./.venv";
   pythonPackages = python3Packages;
-in pkgs.mkShell rec {
+in
+pkgs.mkShell {
   name = "impurePythonEnv";
-  buildInputs = [
+
+  packages = [
     pythonPackages.python
     # Needed when using python 2.7
     # pythonPackages.virtualenv
@@ -2040,6 +2044,7 @@ Occasionally packages don't make use of a common test framework, which may then
 
 * Tests that attempt to access `$HOME` can be fixed by using the following
   work-around before running tests (e.g. `preCheck`): `export HOME=$(mktemp -d)`
+  or by adding the `writableTmpDirAsHomeHook` hook to `nativeCheckInputs`.
 * Compiling with Cython causes tests to fail with a `ModuleNotLoadedError`.
   This can be fixed with two changes in the derivation: 1) replacing `pytest` with
   `pytestCheckHook` and 2) adding a `preCheck` containing `cd $out` to run
diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index 35879c497652..d3a910cd4f68 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -24,7 +24,7 @@ Rust applications are packaged by using the `buildRustPackage` helper from `rust
 ```nix
 { lib, fetchFromGitHub, rustPlatform }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ripgrep";
   version = "14.1.1";
 
@@ -44,7 +44,7 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.unlicense;
     maintainers = [ ];
   };
-}
+})
 ```
 
 `buildRustPackage` requires a `cargoHash` attribute, computed over all crate sources of this package.
@@ -100,12 +100,12 @@ be made invariant to the version by setting `cargoDepsName` to
 `pname`:
 
 ```nix
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "broot";
   version = "1.2.0";
 
   src = fetchCrate {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-aDQA4A5mScX9or3Lyiv/5GyAehidnpKKE0grhbP1Ctc=";
   };
 
@@ -114,7 +114,7 @@ rustPlatform.buildRustPackage rec {
   cargoDepsName = pname;
 
   # ...
-}
+})
 ```
 
 ### Importing a `Cargo.lock` file {#importing-a-cargo.lock-file}
@@ -178,7 +178,7 @@ The output hash of each dependency that uses a git source must be
 specified in the `outputHashes` attribute. For example:
 
 ```nix
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "myproject";
   version = "1.0.0";
 
@@ -203,7 +203,7 @@ For usage outside nixpkgs, `allowBuiltinFetchGit` could be used to
 avoid having to specify `outputHashes`. For example:
 
 ```nix
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "myproject";
   version = "1.0.0";
 
@@ -229,7 +229,7 @@ If you want to use different features for check phase, you can use
 For example:
 
 ```nix
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "myproject";
   version = "1.0.0";
 
@@ -246,53 +246,53 @@ rustPlatform.buildRustPackage rec {
 ### Cross compilation {#cross-compilation}
 
 By default, Rust packages are compiled for the host platform, just like any
-other package is.  The `--target` passed to rust tools is computed from this.
+other package is. The `--target` passed to rust tools is computed from this.
 By default, it takes the `stdenv.hostPlatform.config` and replaces components
 where they are known to differ. But there are ways to customize the argument:
 
- - To choose a different target by name, define
-   `stdenv.hostPlatform.rust.rustcTarget` as that name (a string), and that
-   name will be used instead.
+- To choose a different target by name, define
+  `stdenv.hostPlatform.rust.rustcTarget` as that name (a string), and that
+  name will be used instead.
 
-   For example:
+  For example:
 
-   ```nix
-   import <nixpkgs> {
-     crossSystem = (import <nixpkgs/lib>).systems.examples.armhf-embedded // {
-       rust.rustcTarget = "thumbv7em-none-eabi";
-     };
-   }
-   ```
+  ```nix
+  import <nixpkgs> {
+    crossSystem = (import <nixpkgs/lib>).systems.examples.armhf-embedded // {
+      rust.rustcTarget = "thumbv7em-none-eabi";
+    };
+  }
+  ```
 
-   will result in:
+  will result in:
 
-   ```shell
-   --target thumbv7em-none-eabi
-   ```
+  ```shell
+  --target thumbv7em-none-eabi
+  ```
 
- - To pass a completely custom target, define
-   `stdenv.hostPlatform.rust.rustcTarget` with its name, and
-   `stdenv.hostPlatform.rust.platform` with the value.  The value will be
-   serialized to JSON in a file called
-   `${stdenv.hostPlatform.rust.rustcTarget}.json`, and the path of that file
-   will be used instead.
+- To pass a completely custom target, define
+  `stdenv.hostPlatform.rust.rustcTarget` with its name, and
+  `stdenv.hostPlatform.rust.platform` with the value. The value will be
+  serialized to JSON in a file called
+  `${stdenv.hostPlatform.rust.rustcTarget}.json`, and the path of that file
+  will be used instead.
 
-   For example:
+  For example:
 
-   ```nix
-   import <nixpkgs> {
-     crossSystem = (import <nixpkgs/lib>).systems.examples.armhf-embedded // {
-       rust.rustcTarget = "thumb-crazy";
-       rust.platform = { foo = ""; bar = ""; };
-     };
-   }
-   ```
+  ```nix
+  import <nixpkgs> {
+    crossSystem = (import <nixpkgs/lib>).systems.examples.armhf-embedded // {
+      rust.rustcTarget = "thumb-crazy";
+      rust.platform = { foo = ""; bar = ""; };
+    };
+  }
+  ```
 
-   will result in:
+  will result in:
 
-   ```shell
-   --target /nix/store/asdfasdfsadf-thumb-crazy.json # contains {"foo":"","bar":""}
-   ```
+  ```shell
+  --target /nix/store/asdfasdfsadf-thumb-crazy.json # contains {"foo":"","bar":""}
+  ```
 
 Note that currently custom targets aren't compiled with `std`, so `cargo test`
 will fail. This can be ignored by adding `doCheck = false;` to your derivation.
@@ -339,9 +339,9 @@ This can only be worked around by patching the affected tests accordingly.
 
 In some instances, it may be necessary to disable testing altogether (with `doCheck = false;`):
 
-* If no tests exist -- the `checkPhase` should be explicitly disabled to skip
+- If no tests exist -- the `checkPhase` should be explicitly disabled to skip
   unnecessary build steps to speed up the build.
-* If tests are highly impure (e.g. due to network usage).
+- If tests are highly impure (e.g. due to network usage).
 
 There will obviously be some corner-cases not listed above where it's sensible to disable tests.
 The above are just guidelines, and exceptions may be granted on a case-by-case basis.
@@ -415,7 +415,7 @@ source code in a reproducible way. If it is missing or out-of-date one can use
 the `cargoPatches` attribute to update or add it.
 
 ```nix
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   # ...
   cargoPatches = [
     # a patch file to add/update Cargo.lock in the source code
@@ -452,12 +452,12 @@ The `src` attribute is required, as well as a hash specified through
 one of the `hash` attribute. The following optional attributes can
 also be used:
 
-* `name`: the name that is used for the dependencies tarball.  If
+- `name`: the name that is used for the dependencies tarball. If
   `name` is not specified, then the name `cargo-deps` will be used.
-* `sourceRoot`: when the `Cargo.lock`/`Cargo.toml` are in a
+- `sourceRoot`: when the `Cargo.lock`/`Cargo.toml` are in a
   subdirectory, `sourceRoot` specifies the relative path to these
   files.
-* `patches`: patches to apply before vendoring. This is useful when
+- `patches`: patches to apply before vendoring. This is useful when
   the `Cargo.lock`/`Cargo.toml` files need to be patched before
   vendoring.
 
@@ -500,7 +500,7 @@ you of the correct hash.
 
 `rustPlatform` provides the following hooks to automate Cargo builds:
 
-* `cargoSetupHook`: configure Cargo to use dependencies vendored
+- `cargoSetupHook`: configure Cargo to use dependencies vendored
   through `fetchCargoVendor` or `importCargoLock`. This hook uses the
   `cargoDeps` environment variable to find the vendored
   dependencies. If a project already vendors its dependencies, the
@@ -508,29 +508,29 @@ you of the correct hash.
   `Cargo.toml`/`Cargo.lock` files are not in `sourceRoot`, then the
   optional `cargoRoot` is used to specify the Cargo root directory
   relative to `sourceRoot`.
-* `cargoBuildHook`: use Cargo to build a crate. If the crate to be
+- `cargoBuildHook`: use Cargo to build a crate. If the crate to be
   built is a crate in e.g. a Cargo workspace, the relative path to the
   crate to build can be set through the optional `buildAndTestSubdir`
   environment variable. Features can be specified with
   `cargoBuildNoDefaultFeatures` and `cargoBuildFeatures`. Additional
   Cargo build flags can be passed through `cargoBuildFlags`.
-* `maturinBuildHook`: use [Maturin](https://github.com/PyO3/maturin)
+- `maturinBuildHook`: use [Maturin](https://github.com/PyO3/maturin)
   to build a Python wheel. Similar to `cargoBuildHook`, the optional
   variable `buildAndTestSubdir` can be used to build a crate in a
   Cargo workspace. Additional Maturin flags can be passed through
   `maturinBuildFlags`.
-* `cargoCheckHook`: run tests using Cargo. The build type for checks
+- `cargoCheckHook`: run tests using Cargo. The build type for checks
   can be set using `cargoCheckType`. Features can be specified with
   `cargoCheckNoDefaultFeatures` and `cargoCheckFeatures`. Additional
   flags can be passed to the tests using `checkFlags` and
   `checkFlagsArray`. By default, tests are run in parallel. This can
   be disabled by setting `dontUseCargoParallelTests`.
-* `cargoNextestHook`: run tests using
+- `cargoNextestHook`: run tests using
   [cargo-nextest](https://github.com/nextest-rs/nextest). The same
   options for `cargoCheckHook` also applies to `cargoNextestHook`.
-* `cargoInstallHook`: install binaries and static/shared libraries
+- `cargoInstallHook`: install binaries and static/shared libraries
   that were built using `cargoBuildHook`.
-* `bindgenHook`: for crates which use `bindgen` as a build dependency, lets
+- `bindgenHook`: for crates which use `bindgen` as a build dependency, lets
   `bindgen` find `libclang` and `libclang` find the libraries in `buildInputs`.
 
 #### Examples {#examples}
@@ -548,32 +548,33 @@ directory of the `tokenizers` project's source archive, we use
 `sourceRoot` to point the tooling to this directory:
 
 ```nix
-{ fetchFromGitHub
-, buildPythonPackage
-, cargo
-, rustPlatform
-, rustc
-, setuptools-rust
+{
+  fetchFromGitHub,
+  buildPythonPackage,
+  cargo,
+  rustPlatform,
+  rustc,
+  setuptools-rust,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "tokenizers";
   version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "tokenizers";
-    tag = "python-v${version}";
+    tag = "python-v${finalAttrs.version}";
     hash = "sha256-rQ2hRV52naEf6PvRsWVCTN7B1oXAQGmnpJw4iIdhamw=";
   };
 
+  sourceRoot = "${src.name}/bindings/python";
+
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src sourceRoot;
+    inherit (finalAttrs) pname version src sourceRoot;
     hash = "sha256-RO1m8wEd5Ic2M9q+zFHeCJWhCr4Sv3CEWd08mkxsBec=";
   };
 
-  sourceRoot = "${src.name}/bindings/python";
-
   nativeBuildInputs = [
     cargo
     rustPlatform.cargoSetupHook
@@ -582,44 +583,44 @@ buildPythonPackage rec {
   ];
 
   # ...
-}
+})
 ```
 
 In some projects, the Rust crate is not in the main Python source
-directory.  In such cases, the `cargoRoot` attribute can be used to
+directory. In such cases, the `cargoRoot` attribute can be used to
 specify the crate's directory relative to `sourceRoot`. In the
 following example, the crate is in `src/rust`, as specified in the
 `cargoRoot` attribute. Note that we also need to specify the correct
 path for `fetchCargoVendor`.
 
 ```nix
-
-{ buildPythonPackage
-, fetchPypi
-, rustPlatform
-, setuptools-rust
-, openssl
+{
+  buildPythonPackage,
+  fetchPypi,
+  rustPlatform,
+  setuptools-rust,
+  openssl,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cryptography";
   version = "3.4.2"; # Also update the hash in vectors.nix
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-xGDilsjLOnls3MfVbGKnj80KCUCczZxlis5PmHzpNcQ=";
   };
 
+  cargoRoot = "src/rust";
+
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
-    sourceRoot = "${pname}-${version}/${cargoRoot}";
+    inherit (finalAttrs) pname version src;
+    sourceRoot = "${finalAttrs.pname}-${finalAttrs.version}/${finalAttrs.cargoRoot}";
     hash = "sha256-ctUt8maCjnGddKPf+Ii++wKsAXA1h+JM6zKQNXXwJqQ=";
   };
 
-  cargoRoot = "src/rust";
-
   # ...
-}
+})
 ```
 
 #### Python package using `maturin` {#python-package-using-maturin}
@@ -632,13 +633,14 @@ builds the `retworkx` Python package. `fetchCargoVendor` and
 `maturinBuildHook` is used to perform the build.
 
 ```nix
-{ lib
-, buildPythonPackage
-, rustPlatform
-, fetchFromGitHub
+{
+  lib,
+  buildPythonPackage,
+  rustPlatform,
+  fetchFromGitHub,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "retworkx";
   version = "0.6.0";
   pyproject = true;
@@ -646,19 +648,19 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Qiskit";
     repo = "retworkx";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-11n30ldg3y3y6qxg3hbj837pnbwjkqw3nxq6frds647mmmprrd20=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
+    inherit (finalAttrs) pname version src;
     hash = "sha256-QsPCQhNZKYCAogQriQX6pBYQUDAIUsEdRX/63dAqTzg=";
   };
 
   nativeBuildInputs = with rustPlatform; [ cargoSetupHook maturinBuildHook ];
 
   # ...
-}
+})
 ```
 
 #### Rust package built with `meson` {#rust-package-built-with-meson}
@@ -666,23 +668,24 @@ buildPythonPackage rec {
 Some projects, especially GNOME applications, are built with the Meson Build System instead of calling Cargo directly. Using `rustPlatform.buildRustPackage` may successfully build the main program, but related files will be missing. Instead, you need to set up Cargo dependencies with `fetchCargoVendor` and `cargoSetupHook` and leave the rest to Meson. `rust` and `cargo` are still needed in `nativeBuildInputs` for Meson to use.
 
 ```nix
-{ lib
-, stdenv
-, fetchFromGitLab
-, meson
-, ninja
-, pkg-config
-, rustPlatform
-, rustc
-, cargo
-, wrapGAppsHook4
-, blueprint-compiler
-, libadwaita
-, libsecret
-, tinysparql
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  rustPlatform,
+  rustc,
+  cargo,
+  wrapGAppsHook4,
+  blueprint-compiler,
+  libadwaita,
+  libsecret,
+  tinysparql,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "health";
   version = "0.95.0";
 
@@ -690,12 +693,12 @@ stdenv.mkDerivation rec {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "health";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-PrNPprSS98yN8b8yw2G6hzTSaoE65VbsM3q7FVB4mds=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
+    inherit (finalAttrs) pname version src;
     hash = "sha256-eR1ZGtTZQNhofFUEjI7IX16sMKPJmAl7aIFfPJukecg=";
   };
 
@@ -717,7 +720,7 @@ stdenv.mkDerivation rec {
   ];
 
   # ...
-}
+})
 ```
 
 ## `buildRustCrate`: Compiling Rust crates using Nix instead of Cargo {#compiling-rust-crates-using-nix-instead-of-cargo}
@@ -727,7 +730,7 @@ stdenv.mkDerivation rec {
 When run, `cargo build` produces a file called `Cargo.lock`,
 containing pinned versions of all dependencies. Nixpkgs contains a
 tool called `crate2Nix` (`nix-shell -p crate2nix`), which can be
-used to turn a `Cargo.lock` into a Nix expression.  That Nix
+used to turn a `Cargo.lock` into a Nix expression. That Nix
 expression calls `rustc` directly (hence bypassing Cargo), and can
 be used to compile a crate and all its dependencies.
 
@@ -892,6 +895,7 @@ To package things that require Rust nightly, `RUSTC_BOOTSTRAP = true;` can somet
 :::
 
 There are two community maintained approaches to Rust toolchain management:
+
 - [oxalica's Rust overlay](https://github.com/oxalica/rust-overlay)
 - [fenix](https://github.com/nix-community/fenix)
 
@@ -1003,6 +1007,7 @@ rustPlatform.buildRustPackage rec {
 ```
 
 Follow the below steps to try that snippet.
+
 1. save the above snippet as `default.nix` in that directory
 2. cd into that directory and run `nix-build`
 
@@ -1014,12 +1019,12 @@ and cross compilation in its [Examples](https://github.com/nix-community/fenix#e
 ## Using `git bisect` on the Rust compiler {#using-git-bisect-on-the-rust-compiler}
 
 Sometimes an upgrade of the Rust compiler (`rustc`) will break a
-downstream package.  In these situations, being able to `git bisect`
+downstream package. In these situations, being able to `git bisect`
 the `rustc` version history to find the offending commit is quite
-useful.  Nixpkgs makes it easy to do this.
+useful. Nixpkgs makes it easy to do this.
 
 First, roll back your nixpkgs to a commit in which its `rustc` used
-*the most recent one which doesn't have the problem.*  You'll need
+_the most recent one which doesn't have the problem._ You'll need
 to do this because of `rustc`'s extremely aggressive
 version-pinning.
 
@@ -1047,14 +1052,14 @@ repository:
 If the problem you're troubleshooting only manifests when
 cross-compiling you can uncomment the `lib.optionalAttrs` in the
 example above, and replace `isAarch64` with the target that is
-having problems.  This will speed up your bisect quite a bit, since
+having problems. This will speed up your bisect quite a bit, since
 the host compiler won't need to be rebuilt.
 
 Now, you can start a `git bisect` in the directory where you checked
-out the `rustc` source code.  It is recommended to select the
+out the `rustc` source code. It is recommended to select the
 endpoint commits by searching backwards from `origin/master` for the
-*commits which added the release notes for the versions in
-question.*  If you set the endpoints to commits on the release
+_commits which added the release notes for the versions in
+question._ If you set the endpoints to commits on the release
 branches (i.e. the release tags), git-bisect will often get confused
 by the complex merge-commit structures it will need to traverse.
 
diff --git a/doc/languages-frameworks/swift.section.md b/doc/languages-frameworks/swift.section.md
index 80352f284fa2..b67dfc052ccf 100644
--- a/doc/languages-frameworks/swift.section.md
+++ b/doc/languages-frameworks/swift.section.md
@@ -69,28 +69,37 @@ This produces some files in a directory `nix`, which will be part of your Nix
 expression. The next step is to write that expression:
 
 ```nix
-{ stdenv, swift, swiftpm, swiftpm2nix, fetchFromGitHub }:
+{
+  stdenv,
+  swift,
+  swiftpm,
+  swiftpm2nix,
+  fetchFromGitHub,
+}:
 
 let
   # Pass the generated files to the helper.
   generated = swiftpm2nix.helpers ./nix;
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "myproject";
   version = "0.0.0";
 
   src = fetchFromGitHub {
     owner = "nixos";
     repo = "myproject";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   # Including SwiftPM as a nativeBuildInput provides a buildPhase for you.
   # This by default performs a release build using SwiftPM, essentially:
   #   swift build -c release
-  nativeBuildInputs = [ swift swiftpm ];
+  nativeBuildInputs = [
+    swift
+    swiftpm
+  ];
 
   # The helper provides a configure snippet that will prepare all dependencies
   # in the correct place, where SwiftPM expects them.
@@ -108,7 +117,7 @@ stdenv.mkDerivation rec {
 
     runHook postInstall
   '';
-}
+})
 ```
 
 ### Custom build flags {#ssec-swiftpm-custom-build-flags}
diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
index 1976ca3d42db..17a3213605af 100644
--- a/doc/languages-frameworks/texlive.section.md
+++ b/doc/languages-frameworks/texlive.section.md
@@ -81,11 +81,11 @@ Release 23.11 ships with a new interface that will eventually replace `texlive.c
 - TeX Live packages are also available under `texlive.pkgs` as derivations with outputs `out`, `tex`, `texdoc`, `texsource`, `tlpkg`, `man`, `info`. They cannot be installed outside of `texlive.combine` but are available for other uses. To repackage a font, for instance, use
 
   ```nix
-  stdenvNoCC.mkDerivation rec {
+  stdenvNoCC.mkDerivation (finalAttrs: {
     src = texlive.pkgs.iwona;
     dontUnpack = true;
 
-    inherit (src) pname version;
+    inherit (finalAttrs.src) pname version;
 
     installPhase = ''
       runHook preInstall
@@ -94,7 +94,7 @@ Release 23.11 ships with a new interface that will eventually replace `texlive.c
 
       runHook postInstall
     '';
-  }
+  })
   ```
 
   See `biber`, `iwona` for complete examples.
diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 4824a72e5525..62cfe0631704 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -20,14 +20,14 @@ stdenv.mkDerivation {
 **Since [RFC 0035](https://github.com/NixOS/rfcs/pull/35), this is preferred for packages in Nixpkgs**, as it allows us to reuse the version easily:
 
 ```nix
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libfoo";
   version = "1.2.3";
   src = fetchurl {
-    url = "http://example.org/libfoo-source-${version}.tar.bz2";
+    url = "http://example.org/libfoo-source-${finalAttrs.version}.tar.bz2";
     hash = "sha256-tWxU/LANbQE32my+9AXyt3nCT7NBVfJ45CX757EMT3Q=";
   };
-}
+})
 ```
 
 Many packages have dependencies that are not provided in the standard environment. It’s usually sufficient to specify those dependencies in the `buildInputs` attribute:
@@ -215,8 +215,23 @@ These dependencies are only injected when [`doCheck`](#var-stdenv-doCheck) is se
 #### Example {#ssec-stdenv-dependencies-overview-example}
 
 Consider for example this simplified derivation for `solo5`, a sandboxing tool:
+
 ```nix
-stdenv.mkDerivation rec {
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  pkg-config,
+  libseccomp,
+  dosfstools,
+  mtools,
+  parted,
+  syslinux,
+  util-linux,
+  qemu,
+}:
+stdenv.mkDerivation (finalAttrs: {
   pname = "solo5";
   version = "0.7.5";
 
@@ -225,7 +240,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-viwrS9lnaU8sTGuzK/+L/PlMM/xRRtgVuK5pixVeDEw=";
   };
 
-  nativeBuildInputs = [ makeWrapper pkg-config ];
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+  ];
   buildInputs = [ libseccomp ];
 
   postInstall = ''
@@ -235,13 +253,23 @@ stdenv.mkDerivation rec {
       --replace-fail "cp " "cp --no-preserve=mode "
 
     wrapProgram $out/bin/solo5-virtio-mkimage \
-      --prefix PATH : ${lib.makeBinPath [ dosfstools mtools parted syslinux ]}
+      --prefix PATH : ${
+        lib.makeBinPath [
+          dosfstools
+          mtools
+          parted
+          syslinux
+        ]
+      }
   '';
 
   doCheck = true;
-  nativeCheckInputs = [ util-linux qemu ];
-  checkPhase = '' [elided] '';
-}
+  nativeCheckInputs = [
+    util-linux
+    qemu
+  ];
+  checkPhase = ''[elided] '';
+})
 ```
 
 - `makeWrapper` is a setup hook, i.e., a shell script sourced by the generic builder of `stdenv`.
diff --git a/nixos/doc/manual/configuration/adding-custom-packages.section.md b/nixos/doc/manual/configuration/adding-custom-packages.section.md
index f2012d9c2462..20fc79406ce7 100644
--- a/nixos/doc/manual/configuration/adding-custom-packages.section.md
+++ b/nixos/doc/manual/configuration/adding-custom-packages.section.md
@@ -43,13 +43,13 @@ tree. For instance, here is how you specify a build of the
 {
   environment.systemPackages =
     let
-      my-hello = with pkgs; stdenv.mkDerivation rec {
+      my-hello = stdenv.mkDerivation (finalAttrs: {
         name = "hello-2.8";
-        src = fetchurl {
-          url = "mirror://gnu/hello/${name}.tar.gz";
+        src = pkgs.fetchurl {
+          url = "mirror://gnu/hello/${finalAttrs.name}.tar.gz";
           hash = "sha256-5rd/gffPfa761Kn1tl3myunD8TuM+66oy1O7XqVGDXM=";
         };
-      };
+      });
     in
     [ my-hello ];
 }
@@ -69,13 +69,13 @@ where `my-hello.nix` contains:
 ```nix
 with import <nixpkgs> {}; # bring all of Nixpkgs into scope
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   name = "hello-2.8";
   src = fetchurl {
-    url = "mirror://gnu/hello/${name}.tar.gz";
+    url = "mirror://gnu/hello/${finalAttrs.name}.tar.gz";
     hash = "sha256-5rd/gffPfa761Kn1tl3myunD8TuM+66oy1O7XqVGDXM=";
   };
-}
+})
 ```
 
 This allows testing the package easily:
