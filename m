From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitbutler: 0.12.16 -> 0.14.4
Date: Thu, 26 Dec 2024 05:38:42 +0000
Message-ID: <368258.patch.bae9a3d51310@nixpkgs.nixlore.dev>
In-Reply-To: <368258@nixpkgs.nixlore.dev>
References: <368258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368258/commits/bae9a3d5131005074021b55fa85511a559c5fca1
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/gitbutlerapp/gitbutler/releases/tag/release%2F0.14.4
Diff: https://github.com/gitbutlerapp/gitbutler/compare/release/0.12.16...release/0.14.4
(cherry picked from commit f7dbf97ea5f63a2eec07e762246d79efa00fe1ec)
---
 pkgs/by-name/gi/gitbutler/package.nix | 164 +++++++++++++-------------
 1 file changed, 80 insertions(+), 84 deletions(-)

diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
index 0b316a74aba4..f984ca11b2e4 100644
--- a/pkgs/by-name/gi/gitbutler/package.nix
+++ b/pkgs/by-name/gi/gitbutler/package.nix
@@ -1,88 +1,118 @@
 {
   lib,
-  rustPlatform,
-  buildGoModule,
   stdenv,
-  fetchFromGitHub,
-  pnpm_9,
-  wrapGAppsHook3,
-  cargo-tauri_1,
-  darwin,
+  cacert,
+  cargo-tauri,
+  cmake,
+  curl,
   desktop-file-utils,
-  esbuild,
+  fetchFromGitHub,
   git,
   glib-networking,
   jq,
-  nodejs,
-  pkg-config,
-  libsoup,
+  libgit2,
+  makeBinaryWrapper,
   moreutils,
+  nix-update-script,
+  nodejs,
   openssl,
+  pkg-config,
+  pnpm_9,
   rust,
-  webkitgtk_4_0,
-  nix-update-script,
-  cacert,
+  rustPlatform,
+  turbo,
+  webkitgtk_4_1,
+  wrapGAppsHook4,
+  yq,
 }:
 
+let
+  excludeSpec = spec: [
+    "--exclude"
+    spec
+  ];
+in
+
 rustPlatform.buildRustPackage rec {
   pname = "gitbutler";
-  version = "0.12.16";
+  version = "0.14.4";
 
   src = fetchFromGitHub {
     owner = "gitbutlerapp";
     repo = "gitbutler";
-    rev = "release/${version}";
-    hash = "sha256-L4PVaNb3blpLIcyA7XLc71qwUPUADclxvbOkq1Jc1no=";
+    tag = "release/${version}";
+    hash = "sha256-JeiiV7OXRI4xTTQp1dXqT1ozTrIc7cltvZ6yVOhcjGU=";
   };
 
-  # deactivate the upstream updater in tauri configuration & set the version
+  # Deactivate the upstream updater, set the version, and merge Tauri's
+  # configuration files
+  #
+  # Remove references to non-existent workspaces in `gix` crates
   postPatch = ''
-    tauri_conf="crates/gitbutler-tauri/tauri.conf.release.json"
-    jq '.package.version = "${version}" | .tauri.updater.active = false' "$tauri_conf" | sponge "$tauri_conf"
+    jq --slurp \
+      '.[0] * .[1]
+      | .version = "${version}"
+      | .bundle.createUpdaterArtifacts = false
+      | .plugins.updater.endpoints = [ ]' \
+      crates/gitbutler-tauri/tauri.conf{,.release}.json \
+      | sponge crates/gitbutler-tauri/tauri.conf.json
+
+    tomlq -ti 'del(.lints) | del(.workspace.lints)' "$cargoDepsCopy"/gix*/Cargo.toml
   '';
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-oXO4ZuE5qrxc/qZs9M5ODHOTtLnXIXyc246ArHNU09g=";
+  cargoHash = "sha256-ooe9in3JfEPMbZSMjobVJpWZdqBTf2AsfEkcsQc0Fts=";
 
   pnpmDeps = pnpm_9.fetchDeps {
     inherit pname version src;
-    hash = "sha256-rlEwFwN6DrOJZm1Hzy6qu7rLKQx69rRIqrScx9FExZM=";
+    hash = "sha256-bLuKG+7QncLwiwKDrlcHKaSrUmDaJUxdvpdv0Jc6UPo=";
   };
 
   nativeBuildInputs = [
-    cargo-tauri_1.hook
+    cacert # Required by turbo
+    cargo-tauri.hook
+    cmake # Required by `zlib-sys` crate
     desktop-file-utils
     jq
     moreutils
     nodejs
     pkg-config
     pnpm_9.configHook
-    wrapGAppsHook3
-    cacert
-  ];
+    turbo
+    wrapGAppsHook4
+    yq # For `tomlq`
+  ] ++ lib.optional stdenv.hostPlatform.isDarwin makeBinaryWrapper;
 
   buildInputs =
-    [ openssl ]
+    [
+      libgit2
+      openssl
+    ]
+    ++ lib.optional stdenv.hostPlatform.isDarwin curl
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       glib-networking
-      libsoup
-      webkitgtk_4_0
+      webkitgtk_4_1
+    ];
+
+  tauriBuildFlags = [
+    "--config"
+    "crates/gitbutler-tauri/tauri.conf.json"
+  ];
+
+  nativeCheckInputs = [ git ];
+
+  # `gitbutler-git`'s checks do not support release mode
+  checkType = "debug";
+  cargoTestFlags =
+    [
+      "--workspace"
     ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin (
-      with darwin.apple_sdk.frameworks;
-      [
-        AppKit
-        CoreServices
-        Security
-        WebKit
-      ]
-    );
-
-  # extended release configuration
-  tauriBuildFlags = [ "--config crates/gitbutler-tauri/tauri.conf.release.json" ];
+    # Errors with "Lazy instance has previously been poisoned"
+    ++ excludeSpec "gitbutler-branch-actions"
+    ++ excludeSpec "gitbutler-stack";
 
   env = {
-    # make sure `crates/gitbutler-tauri/inject-git-binaries.sh` can find our
+    # Make sure `crates/gitbutler-tauri/inject-git-binaries.sh` can find our
     # target dir
     # https://github.com/gitbutlerapp/gitbutler/blob/56b64d778042d0e93fa362f808c35a7f095ab1d1/crates/gitbutler-tauri/inject-git-binaries.sh#L10C10-L10C26
     TRIPLE_OVERRIDE = rust.envVars.rustHostPlatformSpec;
@@ -90,64 +120,30 @@ rustPlatform.buildRustPackage rec {
     # `pnpm`'s `fetchDeps` and `configHook` uses a specific version of pnpm, not upstream's
     COREPACK_ENABLE_STRICT = 0;
 
-    # disable turbo telemetry
-    TURBO_TELEMETRY_DEBUG = 1;
-
-    # we depend on nightly features
+    # We depend on nightly features
     RUSTC_BOOTSTRAP = 1;
 
-    # we also need to have `tracing` support in `tokio` for `console-subscriber`
+    # We also need to have `tracing` support in `tokio` for `console-subscriber`
     RUSTFLAGS = "--cfg tokio_unstable";
 
-    ESBUILD_BINARY_PATH = lib.getExe (
-      esbuild.override {
-        buildGoModule =
-          args:
-          buildGoModule (
-            args
-            // rec {
-              version = "0.20.2";
-              src = fetchFromGitHub {
-                owner = "evanw";
-                repo = "esbuild";
-                rev = "v${version}";
-                hash = "sha256-h/Vqwax4B4nehRP9TaYbdixAZdb1hx373dNxNHvDrtY=";
-              };
-
-              vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
-            }
-          );
-      }
-    );
-
-    # Needed to get openssl-sys to use pkgconfig.
+    TUBRO_BINARY_PATH = lib.getExe turbo;
+
     OPENSSL_NO_VENDOR = true;
+    LIBGIT2_NO_VENDOR = 1;
   };
 
-  preBuild = ''
-    pushd packages/ui
-    pnpm package
-    popd
-  '';
-
   postInstall =
     lib.optionalString stdenv.hostPlatform.isDarwin ''
-      mv $out/Applications/GitButler.app/Contents/MacOS/GitButler $out/bin/git-butler
-      ln -s $out/bin/git-butler $out/Applications/GitButler.app/Contents/MacOS/GitButler
+      makeBinaryWrapper $out/Applications/GitButler.app/Contents/MacOS/gitbutler-tauri $out/bin/gitbutler-tauri
     ''
     + lib.optionalString stdenv.hostPlatform.isLinux ''
       desktop-file-edit \
         --set-comment "A Git client for simultaneous branches on top of your existing workflow." \
         --set-key="Keywords" --set-value="git;" \
         --set-key="StartupWMClass" --set-value="GitButler" \
-        $out/share/applications/git-butler.desktop
+        $out/share/applications/GitButler.desktop
     '';
 
-  # the `gitbutler-git` crate's checks do not support release mode
-  checkType = "debug";
-
-  nativeCheckInputs = [ git ];
-
   passthru = {
     updateScript = nix-update-script {
       extraArgs = [
@@ -161,12 +157,12 @@ rustPlatform.buildRustPackage rec {
     description = "Git client for simultaneous branches on top of your existing workflow";
     homepage = "https://gitbutler.com";
     changelog = "https://github.com/gitbutlerapp/gitbutler/releases/tag/release/${version}";
-    mainProgram = "git-butler";
     license = lib.licenses.fsl11Mit;
     maintainers = with lib.maintainers; [
       getchoo
       techknowlogick
     ];
+    mainProgram = "gitbutler-tauri";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 }
