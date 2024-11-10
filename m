From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] buildRustPackage: refactor to support finalAttrs pattern
Date: Sun, 10 Nov 2024 14:10:47 +0000
Message-ID: <354999.patch.ce3c96ad651c@nixpkgs.nixlore.dev>
In-Reply-To: <354999@nixpkgs.nixlore.dev>
References: <354999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354999/commits/ce3c96ad651c4932c5bab4a9b0dbc551876c0aa3
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/build-rust-package/default.nix       | 381 +++++++++---------
 1 file changed, 194 insertions(+), 187 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 909ec8f4c05f..bc459ef7550f 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -18,206 +18,213 @@
   windows,
 }:
 
-{
-  name ? "${args.pname}-${args.version}",
-
-  # Name for the vendored dependencies tarball
-  cargoDepsName ? name,
-
-  src ? null,
-  srcs ? null,
-  preUnpack ? null,
-  unpackPhase ? null,
-  postUnpack ? null,
-  cargoPatches ? [ ],
-  patches ? [ ],
-  sourceRoot ? null,
-  cargoRoot ? null,
-  logLevel ? "",
-  buildInputs ? [ ],
-  nativeBuildInputs ? [ ],
-  cargoUpdateHook ? "",
-  cargoDepsHook ? "",
-  buildType ? "release",
-  meta ? { },
-  useFetchCargoVendor ? false,
-  cargoDeps ? null,
-  cargoLock ? null,
-  cargoVendorDir ? null,
-  checkType ? buildType,
-  buildNoDefaultFeatures ? false,
-  checkNoDefaultFeatures ? buildNoDefaultFeatures,
-  buildFeatures ? [ ],
-  checkFeatures ? buildFeatures,
-  useNextest ? false,
-  auditable ? !cargo-auditable.meta.broken,
-
-  depsExtraArgs ? { },
-
-  # Toggles whether a custom sysroot is created when the target is a .json file.
-  __internal_dontAddSysroot ? false,
-
-  # Needed to `pushd`/`popd` into a subdir of a tarball if this subdir
-  # contains a Cargo.toml, but isn't part of a workspace (which is e.g. the
-  # case for `rustfmt`/etc from the `rust-sources).
-  # Otherwise, everything from the tarball would've been built/tested.
-  buildAndTestSubdir ? null,
-  ...
-}@args:
-
-assert
-  cargoVendorDir == null && cargoDeps == null && cargoLock == null
-  ->
-    !(args ? cargoSha256 && args.cargoSha256 != null) && !(args ? cargoHash && args.cargoHash != null)
-  -> throw "cargoHash, cargoVendorDir, cargoDeps, or cargoLock must be set";
-
+# These things may be useful to put inside lib.
 let
+  # inherit the listed names of an attrset into an new attrset, but only if the name actually exists
+  takeAttrs = names: lib.filterAttrs (n: _: lib.elem n names);
+
+  # essentially lib.extends, but without doing `prev //` with the result
+  transforms =
+    transformation: rattrs: # <-- inputs
+    final:
+    transformation final (rattrs final);
+in
 
-  cargoDeps' =
-    if cargoVendorDir != null then
-      null
-    else if cargoDeps != null then
-      cargoDeps
-    else if cargoLock != null then
-      importCargoLock cargoLock
-    else if useFetchCargoVendor then
-      fetchCargoVendor (
-        {
-          inherit
-            src
-            srcs
-            sourceRoot
-            cargoRoot
-            preUnpack
-            unpackPhase
-            postUnpack
-            ;
-          name = cargoDepsName;
-          patches = cargoPatches;
-          hash = args.cargoHash;
-        }
-        // depsExtraArgs
-      )
-    else
-      fetchCargoTarball (
-        {
-          inherit
-            src
-            srcs
-            sourceRoot
-            cargoRoot
-            preUnpack
-            unpackPhase
-            postUnpack
-            cargoUpdateHook
-            ;
-          name = cargoDepsName;
-          patches = cargoPatches;
-        }
-        // lib.optionalAttrs (args ? cargoHash) {
-          hash = args.cargoHash;
-        }
-        // lib.optionalAttrs (args ? cargoSha256) {
-          sha256 = lib.warn "cargoSha256 is deprecated. Please use cargoHash with SRI hash instead" args.cargoSha256;
-        }
-        // depsExtraArgs
-      );
+let
 
   target = stdenv.hostPlatform.rust.rustcTargetSpec;
   targetIsJSON = lib.hasSuffix ".json" target;
-  useSysroot = targetIsJSON && !__internal_dontAddSysroot;
 
-  sysroot = callPackage ./sysroot { } {
-    inherit target;
-    shortTarget = stdenv.hostPlatform.rust.cargoShortTarget;
-    RUSTFLAGS = args.RUSTFLAGS or "";
-    originalCargoToml = src + /Cargo.toml; # profile info is later extracted
-  };
+  # outputs what attrs should be passed to mkDerivation given the attrs supplied to buildRustPackage
+  transformAttrs =
+    finalAttrs: inputAttrs:
+    # the following attrset contains the default values that will be passed to mkDerivation, unless the user sets the given value
+    {
+      cargoDepsName = finalAttrs.name or "${finalAttrs.pname}-${finalAttrs.version}";
+
+      cargoPatches = [ ];
+
+      useFetchCargoVendor = false;
+
+      cargoDeps =
+        if (finalAttrs ? cargoVendorDir && finalAttrs.cargoVendorDir != null) then
+          null
+        else if
+          (finalAttrs ? passthru && finalAttrs.passthru ? cargoLock && finalAttrs.passthru.cargoLock != null)
+        then
+          importCargoLock finalAttrs.passthru.cargoLock
+        else if finalAttrs.useFetchCargoVendor then
+          fetchCargoVendor (
+            (takeAttrs [
+              "src"
+              "srcs"
+              "sourceRoot"
+              "cargoRoot"
+              "preUnpack"
+              "unpackPhase"
+              "postUnpack"
+            ] finalAttrs)
+            // {
+              name = finalAttrs.cargoDepsName;
+              patches = finalAttrs.cargoPatches;
+              hash = finalAttrs.cargoHash;
+            }
+            // finalAttrs.passthru.depsExtraArgs or { }
+          )
+        else if
+          (
+            (finalAttrs ? cargoHash && finalAttrs.cargoHash != null)
+            || (finalAttrs ? cargoSha256 && finalAttrs.cargoSha256 != null)
+          )
+        then
+          fetchCargoTarball (
+            (takeAttrs [
+              "src"
+              "srcs"
+              "sourceRoot"
+              "cargoRoot"
+              "preUnpack"
+              "unpackPhase"
+              "postUnpack"
+              "cargoUpdateHook" # TODO: maybe remove in the future
+            ] finalAttrs)
+            // {
+              name = finalAttrs.cargoDepsName;
+              patches = finalAttrs.cargoPatches;
+            }
+            // lib.optionalAttrs (finalAttrs ? cargoHash) {
+              hash = finalAttrs.cargoHash;
+            }
+            // lib.optionalAttrs (finalAttrs ? cargoSha256) {
+              sha256 = lib.warn "cargoSha256 is deprecated. Please use cargoHash with SRI hash instead" finalAttrs.cargoSha256;
+            }
+            // finalAttrs.passthru.depsExtraArgs or { }
+          )
+        else
+          throw "cargoHash, cargoVendorDir, or cargoLock must be set";
+
+      # Needed to `pushd`/`popd` into a subdir of a tarball if this subdir
+      # contains a Cargo.toml, but isn't part of a workspace (which is e.g. the
+      # case for `rustfmt`/etc from the `rust-sources).
+      # Otherwise, everything from the tarball would've been built/tested.
+      buildAndTestSubdir = null;
+      # TODO: ^^^^^^ shouldn't this become prefixed? (NOTE: this name is used by the maturin hook and cargo-tauri hook too)
+      # TODO: this doesn't *need* to be here, since it's only every used by hooks
+      #       it's may be helpful to keep it here for documentation purposes
+      #       but maybe it would be better to move the documentation into the hooks?
+
+      # TODO: should we disable having the prefixed attrs in inputAttrs?
+      #       the current behaviour would shadow the unprefixed values, which seems fine
+      cargoBuildType = inputAttrs.buildType or "release";
+      cargoBuildFeatures = inputAttrs.buildFeatures or [ ];
+      cargoBuildNoDefaultFeatures = inputAttrs.buildNoDefaultFeatures or false;
+
+      cargoCheckType = finalAttrs.cargoBuildType;
+      cargoCheckFeatures = finalAttrs.cargoBuildFeatures;
+      cargoCheckNoDefaultFeatures = finalAttrs.cargoBuildNoDefaultFeatures;
+
+      auditable = !cargo-auditable.meta.broken;
+
+      useNextest = false;
+
+      PKG_CONFIG_ALLOW_CROSS = if stdenv.buildPlatform != stdenv.hostPlatform then 1 else 0;
+
+      doCheck = true;
+
+      strictDeps = true;
+
+      # Toggles whether a custom sysroot is created when the target is a .json file.
+      __internal_dontAddSysroot = false;
+
+      # Will be appended to the RUSTFLAGS environment variable. Should not really be overridden by users.
+      # This is done in order to support both RUSTFLAGS and env.RUSTFLAGS
+      # TODO: should this be uppercase? this is supposed to just be a shell variable
+      # TODO: better names? __extraRustFlags? or should this just be interpolated straight into postUnpack?
+      EXTRA_RUSTFLAGS =
+        let
+          sysroot =
+            # Tests don't currently work for `no_std`, and all custom sysroots are currently built without `std`.
+            # See https://os.phil-opp.com/testing/ for more information.
+            assert !finalAttrs.doCheck;
+            callPackage ./sysroot { } {
+              inherit target;
+              shortTarget = stdenv.hostPlatform.rust.cargoShortTarget;
+              RUSTFLAGS = finalAttrs.RUSTFLAGS or ""; # TODO: what about env.*?
+              originalCargoToml = finalAttrs.src + /Cargo.toml; # profile info is later extracted
+            };
+        in
+        toString (
+          lib.optionals (stdenv.hostPlatform.isDarwin && finalAttrs.cargoBuildType == "debug") [
+            "-C split-debuginfo=packed"
+          ]
+          ++ lib.optionals (targetIsJSON && !finalAttrs.__internal_dontAddSysroot) [ "--sysroot ${sysroot}" ]
+        );
+
+    }
+    # this is the attrset specified by the user, with some exceptional names removed
+    # these are usually moved to be accessible under another name
+    // lib.removeAttrs inputAttrs [
+      # these get get prefixed, e.g.: buildType -> cargoBuildType
+      "buildType"
+      "buildFeatures"
+      "buildNoDefaultFeatures"
+      "checkType"
+      "checkFeatures"
+      "checkNoDefaultFeatures"
+      # these get moved into passthru.* instead
+      "cargoLock"
+      "depsExtraArgs"
+    ]
+    # the following attrset is overlayed on top of the inputs, extending it with extra/modified values
+    // {
+      nativeBuildInputs =
+        inputAttrs.nativeBuildInputs or [ ]
+        ++ lib.optionals finalAttrs.auditable [
+          (buildPackages.cargo-auditable-cargo-wrapper.override {
+            inherit cargo cargo-auditable;
+          })
+        ]
+        ++ [
+          cargoBuildHook
+          (if finalAttrs.useNextest then cargoNextestHook else cargoCheckHook)
+          cargoInstallHook
+          cargoSetupHook
+          rustc
+        ];
+
+      buildInputs =
+        inputAttrs.buildInputs or [ ]
+        ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ]
+        ++ lib.optionals stdenv.hostPlatform.isMinGW [ windows.pthreads ];
+
+      patches = finalAttrs.cargoPatches ++ inputAttrs.patches or [ ];
+
+      postUnpack = ''
+        eval "$cargoDepsHook"
 
-in
+        export RUST_LOG="$logLevel"
+        # TODO: ^^^^ I moved this here as a shell substitution, but this should probably be somewhere else
 
-# Tests don't currently work for `no_std`, and all custom sysroots are currently built without `std`.
-# See https://os.phil-opp.com/testing/ for more information.
-assert useSysroot -> !(args.doCheck or true);
-
-stdenv.mkDerivation (
-  (removeAttrs args [
-    "depsExtraArgs"
-    "cargoUpdateHook"
-    "cargoDeps"
-    "cargoLock"
-  ])
-  // lib.optionalAttrs useSysroot {
-    RUSTFLAGS = "--sysroot ${sysroot} " + (args.RUSTFLAGS or "");
-  }
-  // lib.optionalAttrs (stdenv.hostPlatform.isDarwin && buildType == "debug") {
-    RUSTFLAGS =
-      "-C split-debuginfo=packed "
-      + lib.optionalString useSysroot "--sysroot ${sysroot} "
-      + (args.RUSTFLAGS or "");
-  }
-  // {
-    cargoDeps = cargoDeps';
-    inherit buildAndTestSubdir;
-
-    cargoBuildType = buildType;
-
-    cargoCheckType = checkType;
-
-    cargoBuildNoDefaultFeatures = buildNoDefaultFeatures;
-
-    cargoCheckNoDefaultFeatures = checkNoDefaultFeatures;
-
-    cargoBuildFeatures = buildFeatures;
-
-    cargoCheckFeatures = checkFeatures;
-
-    nativeBuildInputs =
-      nativeBuildInputs
-      ++ lib.optionals auditable [
-        (buildPackages.cargo-auditable-cargo-wrapper.override {
-          inherit cargo cargo-auditable;
-        })
-      ]
-      ++ [
-        cargoBuildHook
-        (if useNextest then cargoNextestHook else cargoCheckHook)
-        cargoInstallHook
-        cargoSetupHook
-        rustc
-      ];
-
-    buildInputs =
-      buildInputs
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ]
-      ++ lib.optionals stdenv.hostPlatform.isMinGW [ windows.pthreads ];
-
-    patches = cargoPatches ++ patches;
-
-    PKG_CONFIG_ALLOW_CROSS = if stdenv.buildPlatform != stdenv.hostPlatform then 1 else 0;
-
-    postUnpack =
-      ''
-        eval "$cargoDepsHook"
+        export RUSTFLAGS+="$EXTRA_RUSTFLAGS"
 
-        export RUST_LOG=${logLevel}
-      ''
-      + (args.postUnpack or "");
+        ${inputAttrs.postUnpack or ""}
+      '';
 
-    configurePhase =
-      args.configurePhase or ''
+      configurePhase = ''
         runHook preConfigure
         runHook postConfigure
       '';
 
-    doCheck = args.doCheck or true;
-
-    strictDeps = true;
+      passthru = takeAttrs [ "cargoLock" "depsExtraArgs" ] inputAttrs // inputAttrs.passthru or { };
 
-    meta = meta // {
-      badPlatforms = meta.badPlatforms or [ ] ++ rustc.badTargetPlatforms;
-      # default to Rust's platforms
-      platforms = lib.intersectLists meta.platforms or lib.platforms.all rustc.targetPlatforms;
+      meta = inputAttrs.meta or { } // {
+        badPlatforms = inputAttrs.meta.badPlatforms or [ ] ++ rustc.badTargetPlatforms;
+        # default to Rust's platforms
+        platforms = lib.intersectLists (inputAttrs.meta.platforms or lib.platforms.all
+        ) rustc.targetPlatforms;
+      };
     };
-  }
-)
+
+in
+
+attrsOrFn: stdenv.mkDerivation (transforms transformAttrs (lib.toFunction attrsOrFn))
