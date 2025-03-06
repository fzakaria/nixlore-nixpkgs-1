From: "Bert Proesmans" <bert.proesmans@e-powerinternational.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Add updater procedure
Date: Thu, 06 Mar 2025 16:04:11 +0000
Message-ID: <387629.patch.ac1f52746a77@nixpkgs.nixlore.dev>
In-Reply-To: <387629@nixpkgs.nixlore.dev>
References: <387629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387629/commits/ac1f52746a77848be48e4c362241affbc10420da
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windmill/fetchers.nix       |  20 +++
 pkgs/by-name/wi/windmill/librusty_v8.nix    |  11 ++
 pkgs/by-name/wi/windmill/package.nix        | 133 +++++++++-----------
 pkgs/by-name/wi/windmill/update-librusty.sh |  38 ++++++
 4 files changed, 130 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/by-name/wi/windmill/fetchers.nix
 create mode 100644 pkgs/by-name/wi/windmill/librusty_v8.nix
 create mode 100755 pkgs/by-name/wi/windmill/update-librusty.sh

diff --git a/pkgs/by-name/wi/windmill/fetchers.nix b/pkgs/by-name/wi/windmill/fetchers.nix
new file mode 100644
index 000000000000..41b800a6e63c
--- /dev/null
+++ b/pkgs/by-name/wi/windmill/fetchers.nix
@@ -0,0 +1,20 @@
+# not a stable interface, do not reference outside the windmill package but make a copy if you need
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+{
+  fetchLibrustyV8 =
+    args:
+    fetchurl {
+      name = "librusty_v8-${args.version}";
+      url = "https://github.com/denoland/rusty_v8/releases/download/v${args.version}/librusty_v8_release_${stdenv.hostPlatform.rust.rustcTarget}.a.gz";
+      sha256 = args.shas.${stdenv.hostPlatform.system};
+      meta = {
+        inherit (args) version;
+        sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+      };
+    };
+}
diff --git a/pkgs/by-name/wi/windmill/librusty_v8.nix b/pkgs/by-name/wi/windmill/librusty_v8.nix
new file mode 100644
index 000000000000..62a3dd11ba25
--- /dev/null
+++ b/pkgs/by-name/wi/windmill/librusty_v8.nix
@@ -0,0 +1,11 @@
+# auto-generated file -- DO NOT EDIT!
+{ fetchLibrustyV8 }:
+
+fetchLibrustyV8 {
+  version = "0.106.0";
+  shas = {
+    # NOTE; Follows supported platforms of package (see meta.platforms attribute)!
+    x86_64-linux = "18r0bdsl5xpf0x9q6kkylgq52azqmqg9d6danya9znb94by2bdlc";
+    aarch64-linux = "175p9ly6fvfy04vhx2rif0riv8drxlq4yz5p42d0yp491qr022dq";
+  };
+}
diff --git a/pkgs/by-name/wi/windmill/package.nix b/pkgs/by-name/wi/windmill/package.nix
index ec030845cc00..6609bb372ea2 100644
--- a/pkgs/by-name/wi/windmill/package.nix
+++ b/pkgs/by-name/wi/windmill/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  callPackage,
   rustPlatform,
   fetchFromGitHub,
   buildNpmPackage,
@@ -21,6 +22,14 @@
   rustfmt,
   stdenv,
   swagger-cli,
+  _experimental-update-script-combinators,
+  nix-update-script,
+  writeScript,
+  librusty_v8 ? (
+    callPackage ./librusty_v8.nix {
+      inherit (callPackage ./fetchers.nix { }) fetchLibrustyV8;
+    }
+  ),
 }:
 
 let
@@ -35,72 +44,15 @@ let
   };
 
   pythonEnv = python3.withPackages (ps: [ ps.pip-tools ]);
-
-  frontend-build = buildNpmPackage {
-    inherit version src;
-
-    pname = "windmill-ui";
-
-    sourceRoot = "${src.name}/frontend";
-
-    npmDepsHash = "sha256-3AeDGd/4dGHm8kGKEH3sqNOuQ1LPjP5n4qOEaqVMm0w=";
-
-    # without these you get a
-    # FATAL ERROR: Ineffective mark-compacts near heap limit Allocation failed - JavaScript heap out of memory
-    env.NODE_OPTIONS = "--max-old-space-size=8192";
-
-    preBuild = ''
-      npm run generate-backend-client
-    '';
-
-    buildInputs = [
-      pixman
-      cairo
-      pango
-      giflib
-    ];
-    nativeBuildInputs = [
-      python3
-      pkg-config
-    ];
-
-    installPhase = ''
-      mkdir -p $out/share
-      mv build $out/share/windmill-frontend
-    '';
-  };
 in
-rustPlatform.buildRustPackage {
-  inherit pname version;
-  src = "${src}/backend";
+rustPlatform.buildRustPackage (finalAttrs: {
+  inherit pname version src;
+  sourceRoot = "${src.name}/backend";
 
   env = {
     SQLX_OFFLINE = "true";
-    RUSTY_V8_ARCHIVE =
-      let
-        fetch_librusty_v8 =
-          args:
-          fetchurl {
-            name = "librusty_v8-${args.version}";
-            url = "https://github.com/denoland/rusty_v8/releases/download/v${args.version}/librusty_v8_release_${stdenv.hostPlatform.rust.rustcTarget}.a";
-            sha256 =
-              args.shas.${stdenv.hostPlatform.system}
-                or (throw "Unsupported platform ${stdenv.hostPlatform.system}");
-            meta = {
-              inherit (args) version;
-              sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-            };
-          };
-      in
-      fetch_librusty_v8 {
-        version = "0.83.2";
-        shas = {
-          x86_64-linux = "sha256-RJNdy5jRZK3dTgrHsWuZZAHUyy1EogyNNuBekZ3Arrk=";
-          aarch64-linux = "sha256-mpOmuqtd7ob6xvrgH4P/6GLa/hXTS/ok0WOYo7+7ZhI=";
-          x86_64-darwin = "sha256-2o8CvJ3r5+4PLNGTySqPPDTqbU0piX4D1UtZMscMdHU=";
-          aarch64-darwin = "sha256-WHeITWSHjZxfQJndxcjsp4yIERKrKXSHFZ0UBc43p8o=";
-        };
-      };
+    FRONTEND_BUILD_DIR = "${finalAttrs.passthru.web-ui}/share/windmill-frontend";
+    RUSTY_V8_ARCHIVE = librusty_v8;
   };
 
   cargoLock = {
@@ -130,14 +82,6 @@ rustPlatform.buildRustPackage {
 
     substituteInPlace src/main.rs \
       --replace 'unknown-version' 'v${version}'
-
-    pushd ..
-
-    mkdir -p frontend/build
-    cp -R ${frontend-build}/share/windmill-frontend/* frontend/build
-    cp ${src}/openflow.openapi.yaml .
-
-    popd
   '';
 
   buildInputs = [
@@ -150,7 +94,6 @@ rustPlatform.buildRustPackage {
   nativeBuildInputs = [
     pkg-config
     makeWrapper
-    swagger-cli
     cmake # for libz-ng-sys crate
   ];
 
@@ -177,6 +120,52 @@ rustPlatform.buildRustPackage {
       --set NSJAIL_PATH "${nsjail}/bin/nsjail"
   '';
 
+  passthru.web-ui = buildNpmPackage {
+    inherit version src;
+
+    pname = "windmill-ui";
+
+    sourceRoot = "${src.name}/frontend";
+
+    npmDepsHash = "sha256-3AeDGd/4dGHm8kGKEH3sqNOuQ1LPjP5n4qOEaqVMm0w=";
+
+    # without these you get a
+    # FATAL ERROR: Ineffective mark-compacts near heap limit Allocation failed - JavaScript heap out of memory
+    env.NODE_OPTIONS = "--max-old-space-size=8192";
+
+    postUnpack = ''
+      cp ${src}/openflow.openapi.yaml .
+    '';
+
+    preBuild = ''
+      npm run generate-backend-client
+    '';
+
+    buildInputs = [
+      pixman
+      cairo
+      pango
+    ];
+    nativeBuildInputs = [
+      pkg-config
+    ];
+
+    installPhase = ''
+      mkdir -p $out/share
+      mv build $out/share/windmill-frontend
+    '';
+  };
+
+  passthru.updateScript = _experimental-update-script-combinators.sequence [
+    (nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "web-ui"
+      ];
+    })
+    (./update-librusty.sh)
+  ];
+
   meta = {
     changelog = "https://github.com/windmill-labs/windmill/blob/${src.rev}/CHANGELOG.md";
     description = "Open-source developer platform to turn scripts into workflows and UIs";
@@ -194,4 +183,4 @@ rustPlatform.buildRustPackage {
       "aarch64-linux"
     ];
   };
-}
+})
diff --git a/pkgs/by-name/wi/windmill/update-librusty.sh b/pkgs/by-name/wi/windmill/update-librusty.sh
new file mode 100755
index 000000000000..7ee601b4c573
--- /dev/null
+++ b/pkgs/by-name/wi/windmill/update-librusty.sh
@@ -0,0 +1,38 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p gnugrep gnused nix
+# shellcheck shell=bash
+
+set -eu -o pipefail
+
+# ASSUMES; The Cargo.lock file inside this directory holds the correct librusty version
+
+PACKAGE_DIR=$(dirname "$(readlink --canonicalize-existing "${BASH_SOURCE[0]}")")
+OUTPUT_FILE="$PACKAGE_DIR/librusty_v8.nix"
+NEW_VERSION="$(grep --after-context 5 'name = "v8"' "$PACKAGE_DIR/Cargo.lock" | grep 'version =' | sed -E 's/version = "//;s/"//')"
+
+CURRENT_VERSION=""
+if [ -f "$OUTPUT_FILE" ]; then
+    CURRENT_VERSION="$(grep 'version ='  "$OUTPUT_FILE" | sed -E 's/version = "//;s/"//')"
+fi
+
+if [ "$CURRENT_VERSION" == "$NEW_VERSION" ]; then
+    echo "No update needed, $CURRENT_VERSION is already latest"
+    exit 0
+fi
+
+TEMP_FILE="$OUTPUT_FILE.tmp"
+cat > "$TEMP_FILE" <<EOF
+# auto-generated file -- DO NOT EDIT!
+{ fetchLibrustyV8 }:
+
+fetchLibrustyV8 {
+  version = "$NEW_VERSION";
+  shas = {
+    # NOTE; Follows supported platforms of package (see meta.platforms attribute)!
+    x86_64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/librusty_v8_release_x86_64-unknown-linux-gnu.a.gz)";
+    aarch64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/librusty_v8_release_aarch64-unknown-linux-gnu.a.gz)";
+  };
+}
+EOF
+
+mv "$TEMP_FILE" "$OUTPUT_FILE"
