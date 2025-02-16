From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] buildRustPackage: reformat after refactoring
Date: Sun, 16 Feb 2025 12:30:46 +0000
Message-ID: <382550.patch.721751bd2326@nixpkgs.nixlore.dev>
In-Reply-To: <382550@nixpkgs.nixlore.dev>
References: <382550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382550/commits/721751bd2326dad2902a81c80a21f621e79e5fd0
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/build-rust-package/default.nix       | 336 +++++++++---------
 1 file changed, 168 insertions(+), 168 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index e7238634845b..b98fb69b40d9 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -30,173 +30,173 @@ lib.extendMkDerivation {
 
   extendDrvArgs =
     finalAttrs:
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
-  # Needed to `pushd`/`popd` into a subdir of a tarball if this subdir
-  # contains a Cargo.toml, but isn't part of a workspace (which is e.g. the
-  # case for `rustfmt`/etc from the `rust-sources).
-  # Otherwise, everything from the tarball would've been built/tested.
-  buildAndTestSubdir ? null,
-  ...
-}@args:
-
-let
-
-  cargoDeps' =
-    if cargoVendorDir != null then
-      null
-    else if cargoDeps != null then
-      cargoDeps
-    else if cargoLock != null then
-      importCargoLock cargoLock
-    else if (args.cargoHash or null == null) && (args.cargoSha256 or null == null) then
-      throw "cargoHash, cargoVendorDir, cargoDeps, or cargoLock must be set"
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
-
-  target = stdenv.hostPlatform.rust.rustcTargetSpec;
-  targetIsJSON = lib.hasSuffix ".json" target;
-in
-  lib.optionalAttrs (stdenv.hostPlatform.isDarwin && buildType == "debug") {
-    RUSTFLAGS = "-C split-debuginfo=packed " + (args.RUSTFLAGS or "");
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
-        cargo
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
-
-        export RUST_LOG=${logLevel}
-      ''
-      + (args.postUnpack or "");
-
-    configurePhase =
-      args.configurePhase or ''
-        runHook preConfigure
-        runHook postConfigure
-      '';
-
-    doCheck = args.doCheck or true;
-
-    strictDeps = true;
-
-    meta = meta // {
-      badPlatforms = meta.badPlatforms or [ ] ++ rustc.badTargetPlatforms;
-      # default to Rust's platforms
-      platforms = lib.intersectLists meta.platforms or lib.platforms.all rustc.targetPlatforms;
+    {
+      name ? "${args.pname}-${args.version}",
+
+      # Name for the vendored dependencies tarball
+      cargoDepsName ? name,
+
+      src ? null,
+      srcs ? null,
+      preUnpack ? null,
+      unpackPhase ? null,
+      postUnpack ? null,
+      cargoPatches ? [ ],
+      patches ? [ ],
+      sourceRoot ? null,
+      cargoRoot ? null,
+      logLevel ? "",
+      buildInputs ? [ ],
+      nativeBuildInputs ? [ ],
+      cargoUpdateHook ? "",
+      cargoDepsHook ? "",
+      buildType ? "release",
+      meta ? { },
+      useFetchCargoVendor ? false,
+      cargoDeps ? null,
+      cargoLock ? null,
+      cargoVendorDir ? null,
+      checkType ? buildType,
+      buildNoDefaultFeatures ? false,
+      checkNoDefaultFeatures ? buildNoDefaultFeatures,
+      buildFeatures ? [ ],
+      checkFeatures ? buildFeatures,
+      useNextest ? false,
+      auditable ? !cargo-auditable.meta.broken,
+
+      depsExtraArgs ? { },
+
+      # Needed to `pushd`/`popd` into a subdir of a tarball if this subdir
+      # contains a Cargo.toml, but isn't part of a workspace (which is e.g. the
+      # case for `rustfmt`/etc from the `rust-sources).
+      # Otherwise, everything from the tarball would've been built/tested.
+      buildAndTestSubdir ? null,
+      ...
+    }@args:
+
+    let
+
+      cargoDeps' =
+        if cargoVendorDir != null then
+          null
+        else if cargoDeps != null then
+          cargoDeps
+        else if cargoLock != null then
+          importCargoLock cargoLock
+        else if (args.cargoHash or null == null) && (args.cargoSha256 or null == null) then
+          throw "cargoHash, cargoVendorDir, cargoDeps, or cargoLock must be set"
+        else if useFetchCargoVendor then
+          fetchCargoVendor (
+            {
+              inherit
+                src
+                srcs
+                sourceRoot
+                cargoRoot
+                preUnpack
+                unpackPhase
+                postUnpack
+                ;
+              name = cargoDepsName;
+              patches = cargoPatches;
+              hash = args.cargoHash;
+            }
+            // depsExtraArgs
+          )
+        else
+          fetchCargoTarball (
+            {
+              inherit
+                src
+                srcs
+                sourceRoot
+                cargoRoot
+                preUnpack
+                unpackPhase
+                postUnpack
+                cargoUpdateHook
+                ;
+              name = cargoDepsName;
+              patches = cargoPatches;
+            }
+            // lib.optionalAttrs (args ? cargoHash) {
+              hash = args.cargoHash;
+            }
+            // lib.optionalAttrs (args ? cargoSha256) {
+              sha256 = lib.warn "cargoSha256 is deprecated. Please use cargoHash with SRI hash instead" args.cargoSha256;
+            }
+            // depsExtraArgs
+          );
+
+      target = stdenv.hostPlatform.rust.rustcTargetSpec;
+      targetIsJSON = lib.hasSuffix ".json" target;
+    in
+    lib.optionalAttrs (stdenv.hostPlatform.isDarwin && buildType == "debug") {
+      RUSTFLAGS = "-C split-debuginfo=packed " + (args.RUSTFLAGS or "");
+    }
+    // {
+      cargoDeps = cargoDeps';
+      inherit buildAndTestSubdir;
+
+      cargoBuildType = buildType;
+
+      cargoCheckType = checkType;
+
+      cargoBuildNoDefaultFeatures = buildNoDefaultFeatures;
+
+      cargoCheckNoDefaultFeatures = checkNoDefaultFeatures;
+
+      cargoBuildFeatures = buildFeatures;
+
+      cargoCheckFeatures = checkFeatures;
+
+      nativeBuildInputs =
+        nativeBuildInputs
+        ++ lib.optionals auditable [
+          (buildPackages.cargo-auditable-cargo-wrapper.override {
+            inherit cargo cargo-auditable;
+          })
+        ]
+        ++ [
+          cargoBuildHook
+          (if useNextest then cargoNextestHook else cargoCheckHook)
+          cargoInstallHook
+          cargoSetupHook
+          rustc
+          cargo
+        ];
+
+      buildInputs =
+        buildInputs
+        ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ]
+        ++ lib.optionals stdenv.hostPlatform.isMinGW [ windows.pthreads ];
+
+      patches = cargoPatches ++ patches;
+
+      PKG_CONFIG_ALLOW_CROSS = if stdenv.buildPlatform != stdenv.hostPlatform then 1 else 0;
+
+      postUnpack =
+        ''
+          eval "$cargoDepsHook"
+
+          export RUST_LOG=${logLevel}
+        ''
+        + (args.postUnpack or "");
+
+      configurePhase =
+        args.configurePhase or ''
+          runHook preConfigure
+          runHook postConfigure
+        '';
+
+      doCheck = args.doCheck or true;
+
+      strictDeps = true;
+
+      meta = meta // {
+        badPlatforms = meta.badPlatforms or [ ] ++ rustc.badTargetPlatforms;
+        # default to Rust's platforms
+        platforms = lib.intersectLists meta.platforms or lib.platforms.all rustc.targetPlatforms;
+      };
     };
-  };
 }
