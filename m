From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/15]_gst=5Fall=5F1:_1.24.10_=E2=86=92_1.26.0?=
Date: Wed, 19 Mar 2025 09:55:39 +0000
Message-ID: <390268.c2735987410@nixpkgs.nixlore.dev>
In-Reply-To: <390268@nixpkgs.nixlore.dev>
References: <390268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390268#issuecomment-2735987410
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened issue upstream: https://gitlab.freedesktop.org/gstreamer/gst-plugins-rs/-/issues/675

Bisected the uriplaylistbin::cache test to https://gitlab.freedesktop.org/gstreamer/gst-plugins-rs/-/commit/dec6cb5c3ae1871e390f0c94e364f54c20ec5e56 Likely failing due to the test attempting to access GitLab in the network sandbox.

Started bisecting the reqwest test before having to leave:

bisect.log
```shell
# bad: [49e4a1438dd8ff1c3c7be07e48c95a02b20a0707] Set release date everywhere
# good: [c1cba6e8c7b382aa5675b8b1f6bdd1c4096be77d] Set release date in Cargo.toml
git bisect start '0.13.5' '0.13.4'
# good: [862aefecd6053a740cbcbfc45f00235b97d05c79] Update CHANGELOG.md for 0.13.4
git bisect good 862aefecd6053a740cbcbfc45f00235b97d05c79
# good: [16bbe13f388bece914a9591757f174be413428c9] mpegtslivesrc: Consider the initial calibration of the clock too
git bisect good 16bbe13f388bece914a9591757f174be413428c9
# good: [f9ea978e55b62e10291d90a4d07809bf1063c030] gtk4: Update to windows-sys 0.59
git bisect good f9ea978e55b62e10291d90a4d07809bf1063c030
# bad: [496504c9a18ec3e7beba2934d9cfeef961988213] Update to thiserror 2
git bisect bad 496504c9a18ec3e7beba2934d9cfeef961988213
# bad: [6d5d9753f4a28be350dc657c08a9ecc7f13b922a] Update Cargo.lock
git bisect bad 6d5d9753f4a28be350dc657c08a9ecc7f13b922a
```
debug.patch
```patch
diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index bd31824c72e8..96cad3b65d15 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -69,10 +69,6 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
-    # dlopen libsoup_3 with an absolute path
-    (replaceVars ./souploader.diff {
-      nixLibSoup3Path = "${lib.getLib libsoup_3}/lib";
-    })
   ];
 
   strictDeps = true;
diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
index e6f6a45e7f9c..5a5d76529318 100644
--- a/pkgs/development/libraries/gstreamer/rs/default.nix
+++ b/pkgs/development/libraries/gstreamer/rs/default.nix
@@ -30,7 +30,10 @@
   gst-plugins-good,
   nix-update-script,
   # specifies a limited subset of plugins to build (the default `null` means all plugins supported on the stdenv platform)
-  plugins ? null,
+  plugins ? [
+    # "uriplaylistbin"
+    "reqwest"
+  ],
   withGtkPlugins ? true,
   # Checks meson.is_cross_build(), so even canExecute isn't enough.
   enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform && plugins == null,
@@ -165,33 +168,11 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
-  src = fetchFromGitLab {
-    domain = "gitlab.freedesktop.org";
-    owner = "gstreamer";
-    repo = "gst-plugins-rs";
-    rev = finalAttrs.version;
-    hash = "sha256-5jR/YLCBeFnB0+O2OOCLBEKwikiQ5e+SbOeQCijnd8Q=";
-    # TODO: temporary workaround for case-insensitivity problems with color-name crate - https://github.com/annymosse/color-name/pull/2
-    postFetch = ''
-      sedSearch="$(cat <<\EOF | sed -ze 's/\n/\\n/g'
-      \[\[package\]\]
-      name = "color-name"
-      version = "\([^"\n]*\)"
-      source = "registry+https://github.com/rust-lang/crates.io-index"
-      checksum = "[^"\n]*"
-      EOF
-      )"
-      sedReplace="$(cat <<\EOF | sed -ze 's/\n/\\n/g'
-      [[package]]
-      name = "color-name"
-      version = "\1"
-      source = "git+https://github.com/lilyinstarlight/color-name#cac0ed5b7d2e0682c08c9bfd13089d5494e81b9a"
-      EOF
-      )"
-      sed -i -ze "s|$sedSearch|$sedReplace|g" $out/Cargo.lock
-    '';
-  };
+  src = ~/Projects/gst-plugins-rs;
 
+  passthru = {
+    vendorStaging.name = "gst-plugins-rs-0.13.5-vendor-staging";
+  };
   cargoDeps =
     with finalAttrs;
     rustPlatform.fetchCargoVendor {
@@ -261,6 +242,7 @@ stdenv.mkDerivation (finalAttrs: {
   preCheck = ''
     # Fontconfig error: No writable cache directories
     export HOME=$(mktemp -d)
+    export GST_DEBUG=3,reqwest*:9
   '';
 
   doInstallCheck =
```
bisect.sh
```shell
set -exuo pipefail
cd ~/Projects/nixpkgs
update-source-version gst_all_1.gst-plugins-rs.cargoDeps --ignore-same-version --source-key=vendorStaging --file=pkgs/development/libraries/gstreamer/rs/default.nix --version-key=vendorStaging.name
nix-build -A gst_all_1.gst-plugins-rs
```
