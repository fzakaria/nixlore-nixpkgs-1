From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tectonic: move to by-name
Date: Thu, 13 Feb 2025 07:30:43 +0000
Message-ID: <381668.patch.6b7fb16eb0b1@nixpkgs.nixlore.dev>
In-Reply-To: <381668@nixpkgs.nixlore.dev>
References: <381668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381668/commits/6b7fb16eb0b1b1904c7a3e575a6a3be8ea553255
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit is intentionally minimal, such that git may track the file
renames correctly.
---
 pkgs/by-name/te/tectonic/biber.nix          |  60 +++++++++++
 pkgs/by-name/te/tectonic/package.nix        |  63 ++++++++++++
 pkgs/by-name/te/tectonic/tests.nix          | 107 ++++++++++++++++++++
 pkgs/by-name/te/tectonic/unwrapped.nix      | 101 ++++++++++++++++++
 pkgs/tools/typesetting/tectonic/biber.nix   |  60 -----------
 pkgs/tools/typesetting/tectonic/default.nix | 101 ------------------
 pkgs/tools/typesetting/tectonic/tests.nix   | 107 --------------------
 pkgs/tools/typesetting/tectonic/wrapper.nix |  63 ------------
 pkgs/top-level/all-packages.nix             |   6 +-
 9 files changed, 333 insertions(+), 335 deletions(-)
 create mode 100644 pkgs/by-name/te/tectonic/biber.nix
 create mode 100644 pkgs/by-name/te/tectonic/package.nix
 create mode 100644 pkgs/by-name/te/tectonic/tests.nix
 create mode 100644 pkgs/by-name/te/tectonic/unwrapped.nix
 delete mode 100644 pkgs/tools/typesetting/tectonic/biber.nix
 delete mode 100644 pkgs/tools/typesetting/tectonic/default.nix
 delete mode 100644 pkgs/tools/typesetting/tectonic/tests.nix
 delete mode 100644 pkgs/tools/typesetting/tectonic/wrapper.nix

diff --git a/pkgs/by-name/te/tectonic/biber.nix b/pkgs/by-name/te/tectonic/biber.nix
new file mode 100644
index 000000000000..baa7b05aeda7
--- /dev/null
+++ b/pkgs/by-name/te/tectonic/biber.nix
@@ -0,0 +1,60 @@
+/*
+  This package, `biber-for-tectonic`, provides a compatible version of `biber`
+  as an optional runtime dependency of `tectonic`.
+
+  The development of tectonic is slowing down recently, such that its `biber`
+  dependency has been lagging behind the one in the nixpkgs `texlive` bundle.
+  See:
+
+  https://github.com/tectonic-typesetting/tectonic/discussions/1122
+
+  It is now feasible to track the biber dependency in nixpkgs, as the
+  version bump is not very frequent, and it would provide a more complete
+  user experience of tectonic in nixpkgs.
+*/
+
+{
+  lib,
+  fetchFromGitHub,
+  fetchpatch,
+  biber,
+}:
+
+let
+  version = "2.17";
+in
+(biber.override {
+  /*
+    It is necessary to first override the `version` data here, which is
+    passed to `buildPerlModule`, and then to `mkDerivation`.
+
+    If we simply do `biber.overrideAttrs` the resulting package `name`
+    would be incorrect, since it has already been preprocessed by
+    `buildPerlModule`.
+  */
+  texlive.pkgs.biber.texsource = {
+    inherit version;
+    inherit (biber) pname meta;
+  };
+}).overrideAttrs
+  (prevAttrs: {
+    src = fetchFromGitHub {
+      owner = "plk";
+      repo = "biber";
+      rev = "v${version}";
+      hash = "sha256-Tt2sN2b2NGxcWyZDj5uXNGC8phJwFRiyH72n3yhFCi0=";
+    };
+    patches = [
+      # Perl>=5.36.0 compatibility
+      (fetchpatch {
+        url = "https://patch-diff.githubusercontent.com/raw/plk/biber/pull/411.patch";
+        hash = "sha256-osgldRVfe3jnMSOMnAMQSB0Ymc1s7J6KtM2ig3c93SE=";
+      })
+    ];
+    meta = prevAttrs.meta // {
+      maintainers = with lib.maintainers; [
+        doronbehar
+        bryango
+      ];
+    };
+  })
diff --git a/pkgs/by-name/te/tectonic/package.nix b/pkgs/by-name/te/tectonic/package.nix
new file mode 100644
index 000000000000..90080d277e43
--- /dev/null
+++ b/pkgs/by-name/te/tectonic/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  symlinkJoin,
+  tectonic,
+  tectonic-unwrapped,
+  biber-for-tectonic,
+  makeBinaryWrapper,
+  callPackage,
+}:
+
+symlinkJoin {
+  name = "${tectonic-unwrapped.pname}-wrapped-${tectonic-unwrapped.version}";
+  paths = [ tectonic-unwrapped ];
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  passthru = {
+    unwrapped = tectonic-unwrapped;
+    biber = biber-for-tectonic;
+    tests = callPackage ./tests.nix { };
+
+    # The version locked tectonic web bundle, redirected from:
+    #   https://relay.fullyjustified.net/default_bundle_v33.tar
+    # To check for updates, see:
+    #   https://github.com/tectonic-typesetting/tectonic/blob/master/crates/bundles/src/lib.rs
+    # ... and look up `get_fallback_bundle_url`.
+    bundleUrl = "https://data1.fullyjustified.net/tlextras-2022.0r0.tar";
+  };
+
+  # Replace the unwrapped tectonic with the one wrapping it with biber
+  postBuild =
+    ''
+      rm $out/bin/{tectonic,nextonic}
+    ''
+    # Pin the version of the online TeX bundle that Tectonic's developer
+    # distribute, so that the `biber` version and the `biblatex` version
+    # distributed from there are compatible.
+    #
+    # Upstream is updating it's online TeX bundle slower then
+    # https://github.com/plk/biber. That's why we match here the `bundleURL`
+    # version with that of `biber-for-tectonic`. See also upstream discussion:
+    #
+    # https://github.com/tectonic-typesetting/tectonic/discussions/1122
+    #
+    # Hence, we can be rather confident that for the near future, the online
+    # TeX bundle won't be updated and hence the biblatex distributed there
+    # won't require a higher version of biber.
+    + ''
+      makeWrapper ${lib.getBin tectonic-unwrapped}/bin/tectonic $out/bin/tectonic \
+        --prefix PATH : "${lib.getBin biber-for-tectonic}/bin" \
+        --add-flags "--web-bundle ${tectonic.passthru.bundleUrl}" \
+        --inherit-argv0 ## make sure binary name e.g. `nextonic` is passed along
+      ln -s $out/bin/tectonic $out/bin/nextonic
+    '';
+
+  meta = tectonic-unwrapped.meta // {
+    description = "Tectonic TeX/LaTeX engine, wrapped with a compatible biber";
+    maintainers = with lib.maintainers; [
+      doronbehar
+      bryango
+    ];
+  };
+}
diff --git a/pkgs/by-name/te/tectonic/tests.nix b/pkgs/by-name/te/tectonic/tests.nix
new file mode 100644
index 000000000000..04c91a1235c3
--- /dev/null
+++ b/pkgs/by-name/te/tectonic/tests.nix
@@ -0,0 +1,107 @@
+# This package provides `tectonic.passthru.tests`.
+# It requires internet access to fetch tectonic's resource bundle on demand.
+
+{
+  lib,
+  fetchFromGitHub,
+  writeText,
+  runCommand,
+  tectonic,
+  curl,
+  cacert,
+  emptyFile,
+}:
+
+let
+  /*
+    Currently, the test files are only fully available from the `dev` branch of
+    `biber`. When https://github.com/plk/biber/pull/467 is eventually released,
+    we can obtain the test files from `texlive.pkgs.biber.texsource`. For now,
+    i.e. biber<=2.19, we fetch the test files directly from GitHub.
+  */
+  biber-dev-source = fetchFromGitHub {
+    owner = "plk";
+    repo = "biber";
+    # curl https://api.github.com/repos/plk/biber/pulls/467 | jq .merge_commit_sha
+    rev = "d43e352586f5c9f98f0331978ca9d0b908986e09";
+    hash = "sha256-Z5BdMteBouiDQasF6GZXkS//YzrZkcX1eLvKIQIBkBs=";
+  };
+  testfiles = "${biber-dev-source}/testfiles";
+
+  noNetNotice = writeText "tectonic-offline-notice" ''
+    # To fetch tectonic's web bundle, the tests require internet access,
+    # which is not available in the current environment.
+  '';
+  # `cacert` is required for tls connections
+  nativeBuildInputs = [
+    curl
+    cacert
+    tectonic
+  ];
+  checkInternet = ''
+    if curl --head "bing.com"; then
+      set -e # continue to the tests defined below, fail on error
+    else
+      cat "${noNetNotice}"
+      cp "${emptyFile}" "$out"
+      exit # bail out gracefully when there is no internet, do not panic
+    fi
+  '';
+
+  networkRequiringTestPkg =
+    name: script:
+    runCommand
+      /*
+        Introduce dependence on `tectonic` in the test package name. Note that
+        adding `tectonic` to `nativeBuildInputs` is not enough to trigger
+        rebuilds for a fixed-output derivation. One must update its name or
+        output hash to induce a rebuild. This behavior is exactly the same as a
+        standard nixpkgs "fetcher" such as `fetchurl`.
+      */
+      "test-${lib.removePrefix "${builtins.storeDir}/" tectonic.outPath}-${name}"
+      {
+        /*
+          Make a fixed-output derivation, return an `emptyFile` with fixed hash.
+          These derivations are allowed to access the internet from within a
+          sandbox, which allows us to test the automatic download of resource
+          files in tectonic, as a side effect. The `tectonic.outPath` is included
+          in `name` to induce rebuild of this fixed-output derivation whenever
+          the `tectonic` derivation is updated.
+        */
+        inherit (emptyFile)
+          outputHashMode
+          outputHash
+          ;
+        allowSubstitutes = false;
+        inherit nativeBuildInputs;
+      }
+      ''
+        ${checkInternet}
+        ${script}
+        cp "${emptyFile}" "$out"
+      '';
+
+in
+lib.mapAttrs networkRequiringTestPkg {
+  biber-compatibility = ''
+    # import the test files
+    cp "${testfiles}"/* .
+
+    # tectonic caches in the $HOME directory, so set it to $PWD
+    export HOME=$PWD
+    tectonic -X compile ./test.tex
+  '';
+
+  workspace = ''
+    tectonic -X new
+    cat Tectonic.toml | grep "${tectonic.bundleUrl}"
+  '';
+
+  /**
+    test that the `nextonic -> tectonic` symlink is working as intended
+  */
+  nextonic = ''
+    nextonic new 2>&1 \
+      | grep '"version 2" Tectonic command-line interface activated'
+  '';
+}
diff --git a/pkgs/by-name/te/tectonic/unwrapped.nix b/pkgs/by-name/te/tectonic/unwrapped.nix
new file mode 100644
index 000000000000..58c92c1dc4af
--- /dev/null
+++ b/pkgs/by-name/te/tectonic/unwrapped.nix
@@ -0,0 +1,101 @@
+/*
+  This file provides the `tectonic-unwrapped` package. On the other hand,
+  the `tectonic` package is defined in `./wrapper.nix`, by wrapping
+  - [`tectonic-unwrapped`](./default.nix) i.e. this package, and
+  - [`biber-for-tectonic`](./biber.nix),
+    which provides a compatible version of `biber`.
+*/
+
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  darwin,
+  fontconfig,
+  harfbuzz,
+  openssl,
+  pkg-config,
+  icu,
+  fetchpatch2,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "tectonic";
+  version = "0.15.0";
+
+  src = fetchFromGitHub {
+    owner = "tectonic-typesetting";
+    repo = "tectonic";
+    rev = "tectonic@${version}";
+    sha256 = "sha256-dZnUu0g86WJIIvwMgdmwb6oYqItxoYrGQTFNX7I61Bs=";
+  };
+
+  patches = [
+    (fetchpatch2 {
+      # https://github.com/tectonic-typesetting/tectonic/pull/1155
+      name = "1155-fix-endless-reruns-when-generating-bbl";
+      url = "https://github.com/tectonic-typesetting/tectonic/commit/fbb145cd079497b8c88197276f92cb89685b4d54.patch";
+      hash = "sha256-6FW5MFkOWnqzYX8Eg5DfmLaEhVWKYVZwodE4SGXHKV0=";
+    })
+  ];
+
+  cargoPatches = [
+    (fetchpatch2 {
+      # cherry-picked from https://github.com/tectonic-typesetting/tectonic/pull/1202
+      name = "1202-fix-build-with-rust-1_80";
+      url = "https://github.com/tectonic-typesetting/tectonic/commit/6b49ca8db40aaca29cb375ce75add3e575558375.patch";
+      hash = "sha256-i1L3XaSuBbsmgOSXIWVqr6EHlHGs8A+6v06kJ3C50sk=";
+    })
+  ];
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-OMa89riyopKMQf9E9Fr7Qs4hFfEfjnDFzaSWFtkYUXE=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildFeatures = [ "external-harfbuzz" ];
+
+  buildInputs =
+    [
+      icu
+      fontconfig
+      harfbuzz
+      openssl
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin (
+      with darwin.apple_sdk.frameworks;
+      [
+        ApplicationServices
+        Cocoa
+        Foundation
+      ]
+    );
+
+  postInstall =
+    ''
+      # Makes it possible to automatically use the V2 CLI API
+      ln -s $out/bin/tectonic $out/bin/nextonic
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      substituteInPlace dist/appimage/tectonic.desktop \
+        --replace Exec=tectonic Exec=$out/bin/tectonic
+      install -D dist/appimage/tectonic.desktop -t $out/share/applications/
+      install -D dist/appimage/tectonic.svg -t $out/share/icons/hicolor/scalable/apps/
+    '';
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Modernized, complete, self-contained TeX/LaTeX engine, powered by XeTeX and TeXLive";
+    homepage = "https://tectonic-typesetting.github.io/";
+    changelog = "https://github.com/tectonic-typesetting/tectonic/blob/tectonic@${version}/CHANGELOG.md";
+    license = with licenses; [ mit ];
+    mainProgram = "tectonic";
+    maintainers = with maintainers; [
+      lluchs
+      doronbehar
+      bryango
+    ];
+  };
+}
diff --git a/pkgs/tools/typesetting/tectonic/biber.nix b/pkgs/tools/typesetting/tectonic/biber.nix
deleted file mode 100644
index baa7b05aeda7..000000000000
--- a/pkgs/tools/typesetting/tectonic/biber.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-/*
-  This package, `biber-for-tectonic`, provides a compatible version of `biber`
-  as an optional runtime dependency of `tectonic`.
-
-  The development of tectonic is slowing down recently, such that its `biber`
-  dependency has been lagging behind the one in the nixpkgs `texlive` bundle.
-  See:
-
-  https://github.com/tectonic-typesetting/tectonic/discussions/1122
-
-  It is now feasible to track the biber dependency in nixpkgs, as the
-  version bump is not very frequent, and it would provide a more complete
-  user experience of tectonic in nixpkgs.
-*/
-
-{
-  lib,
-  fetchFromGitHub,
-  fetchpatch,
-  biber,
-}:
-
-let
-  version = "2.17";
-in
-(biber.override {
-  /*
-    It is necessary to first override the `version` data here, which is
-    passed to `buildPerlModule`, and then to `mkDerivation`.
-
-    If we simply do `biber.overrideAttrs` the resulting package `name`
-    would be incorrect, since it has already been preprocessed by
-    `buildPerlModule`.
-  */
-  texlive.pkgs.biber.texsource = {
-    inherit version;
-    inherit (biber) pname meta;
-  };
-}).overrideAttrs
-  (prevAttrs: {
-    src = fetchFromGitHub {
-      owner = "plk";
-      repo = "biber";
-      rev = "v${version}";
-      hash = "sha256-Tt2sN2b2NGxcWyZDj5uXNGC8phJwFRiyH72n3yhFCi0=";
-    };
-    patches = [
-      # Perl>=5.36.0 compatibility
-      (fetchpatch {
-        url = "https://patch-diff.githubusercontent.com/raw/plk/biber/pull/411.patch";
-        hash = "sha256-osgldRVfe3jnMSOMnAMQSB0Ymc1s7J6KtM2ig3c93SE=";
-      })
-    ];
-    meta = prevAttrs.meta // {
-      maintainers = with lib.maintainers; [
-        doronbehar
-        bryango
-      ];
-    };
-  })
diff --git a/pkgs/tools/typesetting/tectonic/default.nix b/pkgs/tools/typesetting/tectonic/default.nix
deleted file mode 100644
index 58c92c1dc4af..000000000000
--- a/pkgs/tools/typesetting/tectonic/default.nix
+++ /dev/null
@@ -1,101 +0,0 @@
-/*
-  This file provides the `tectonic-unwrapped` package. On the other hand,
-  the `tectonic` package is defined in `./wrapper.nix`, by wrapping
-  - [`tectonic-unwrapped`](./default.nix) i.e. this package, and
-  - [`biber-for-tectonic`](./biber.nix),
-    which provides a compatible version of `biber`.
-*/
-
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  darwin,
-  fontconfig,
-  harfbuzz,
-  openssl,
-  pkg-config,
-  icu,
-  fetchpatch2,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "tectonic";
-  version = "0.15.0";
-
-  src = fetchFromGitHub {
-    owner = "tectonic-typesetting";
-    repo = "tectonic";
-    rev = "tectonic@${version}";
-    sha256 = "sha256-dZnUu0g86WJIIvwMgdmwb6oYqItxoYrGQTFNX7I61Bs=";
-  };
-
-  patches = [
-    (fetchpatch2 {
-      # https://github.com/tectonic-typesetting/tectonic/pull/1155
-      name = "1155-fix-endless-reruns-when-generating-bbl";
-      url = "https://github.com/tectonic-typesetting/tectonic/commit/fbb145cd079497b8c88197276f92cb89685b4d54.patch";
-      hash = "sha256-6FW5MFkOWnqzYX8Eg5DfmLaEhVWKYVZwodE4SGXHKV0=";
-    })
-  ];
-
-  cargoPatches = [
-    (fetchpatch2 {
-      # cherry-picked from https://github.com/tectonic-typesetting/tectonic/pull/1202
-      name = "1202-fix-build-with-rust-1_80";
-      url = "https://github.com/tectonic-typesetting/tectonic/commit/6b49ca8db40aaca29cb375ce75add3e575558375.patch";
-      hash = "sha256-i1L3XaSuBbsmgOSXIWVqr6EHlHGs8A+6v06kJ3C50sk=";
-    })
-  ];
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-OMa89riyopKMQf9E9Fr7Qs4hFfEfjnDFzaSWFtkYUXE=";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildFeatures = [ "external-harfbuzz" ];
-
-  buildInputs =
-    [
-      icu
-      fontconfig
-      harfbuzz
-      openssl
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin (
-      with darwin.apple_sdk.frameworks;
-      [
-        ApplicationServices
-        Cocoa
-        Foundation
-      ]
-    );
-
-  postInstall =
-    ''
-      # Makes it possible to automatically use the V2 CLI API
-      ln -s $out/bin/tectonic $out/bin/nextonic
-    ''
-    + lib.optionalString stdenv.hostPlatform.isLinux ''
-      substituteInPlace dist/appimage/tectonic.desktop \
-        --replace Exec=tectonic Exec=$out/bin/tectonic
-      install -D dist/appimage/tectonic.desktop -t $out/share/applications/
-      install -D dist/appimage/tectonic.svg -t $out/share/icons/hicolor/scalable/apps/
-    '';
-
-  doCheck = true;
-
-  meta = with lib; {
-    description = "Modernized, complete, self-contained TeX/LaTeX engine, powered by XeTeX and TeXLive";
-    homepage = "https://tectonic-typesetting.github.io/";
-    changelog = "https://github.com/tectonic-typesetting/tectonic/blob/tectonic@${version}/CHANGELOG.md";
-    license = with licenses; [ mit ];
-    mainProgram = "tectonic";
-    maintainers = with maintainers; [
-      lluchs
-      doronbehar
-      bryango
-    ];
-  };
-}
diff --git a/pkgs/tools/typesetting/tectonic/tests.nix b/pkgs/tools/typesetting/tectonic/tests.nix
deleted file mode 100644
index 04c91a1235c3..000000000000
--- a/pkgs/tools/typesetting/tectonic/tests.nix
+++ /dev/null
@@ -1,107 +0,0 @@
-# This package provides `tectonic.passthru.tests`.
-# It requires internet access to fetch tectonic's resource bundle on demand.
-
-{
-  lib,
-  fetchFromGitHub,
-  writeText,
-  runCommand,
-  tectonic,
-  curl,
-  cacert,
-  emptyFile,
-}:
-
-let
-  /*
-    Currently, the test files are only fully available from the `dev` branch of
-    `biber`. When https://github.com/plk/biber/pull/467 is eventually released,
-    we can obtain the test files from `texlive.pkgs.biber.texsource`. For now,
-    i.e. biber<=2.19, we fetch the test files directly from GitHub.
-  */
-  biber-dev-source = fetchFromGitHub {
-    owner = "plk";
-    repo = "biber";
-    # curl https://api.github.com/repos/plk/biber/pulls/467 | jq .merge_commit_sha
-    rev = "d43e352586f5c9f98f0331978ca9d0b908986e09";
-    hash = "sha256-Z5BdMteBouiDQasF6GZXkS//YzrZkcX1eLvKIQIBkBs=";
-  };
-  testfiles = "${biber-dev-source}/testfiles";
-
-  noNetNotice = writeText "tectonic-offline-notice" ''
-    # To fetch tectonic's web bundle, the tests require internet access,
-    # which is not available in the current environment.
-  '';
-  # `cacert` is required for tls connections
-  nativeBuildInputs = [
-    curl
-    cacert
-    tectonic
-  ];
-  checkInternet = ''
-    if curl --head "bing.com"; then
-      set -e # continue to the tests defined below, fail on error
-    else
-      cat "${noNetNotice}"
-      cp "${emptyFile}" "$out"
-      exit # bail out gracefully when there is no internet, do not panic
-    fi
-  '';
-
-  networkRequiringTestPkg =
-    name: script:
-    runCommand
-      /*
-        Introduce dependence on `tectonic` in the test package name. Note that
-        adding `tectonic` to `nativeBuildInputs` is not enough to trigger
-        rebuilds for a fixed-output derivation. One must update its name or
-        output hash to induce a rebuild. This behavior is exactly the same as a
-        standard nixpkgs "fetcher" such as `fetchurl`.
-      */
-      "test-${lib.removePrefix "${builtins.storeDir}/" tectonic.outPath}-${name}"
-      {
-        /*
-          Make a fixed-output derivation, return an `emptyFile` with fixed hash.
-          These derivations are allowed to access the internet from within a
-          sandbox, which allows us to test the automatic download of resource
-          files in tectonic, as a side effect. The `tectonic.outPath` is included
-          in `name` to induce rebuild of this fixed-output derivation whenever
-          the `tectonic` derivation is updated.
-        */
-        inherit (emptyFile)
-          outputHashMode
-          outputHash
-          ;
-        allowSubstitutes = false;
-        inherit nativeBuildInputs;
-      }
-      ''
-        ${checkInternet}
-        ${script}
-        cp "${emptyFile}" "$out"
-      '';
-
-in
-lib.mapAttrs networkRequiringTestPkg {
-  biber-compatibility = ''
-    # import the test files
-    cp "${testfiles}"/* .
-
-    # tectonic caches in the $HOME directory, so set it to $PWD
-    export HOME=$PWD
-    tectonic -X compile ./test.tex
-  '';
-
-  workspace = ''
-    tectonic -X new
-    cat Tectonic.toml | grep "${tectonic.bundleUrl}"
-  '';
-
-  /**
-    test that the `nextonic -> tectonic` symlink is working as intended
-  */
-  nextonic = ''
-    nextonic new 2>&1 \
-      | grep '"version 2" Tectonic command-line interface activated'
-  '';
-}
diff --git a/pkgs/tools/typesetting/tectonic/wrapper.nix b/pkgs/tools/typesetting/tectonic/wrapper.nix
deleted file mode 100644
index 90080d277e43..000000000000
--- a/pkgs/tools/typesetting/tectonic/wrapper.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  symlinkJoin,
-  tectonic,
-  tectonic-unwrapped,
-  biber-for-tectonic,
-  makeBinaryWrapper,
-  callPackage,
-}:
-
-symlinkJoin {
-  name = "${tectonic-unwrapped.pname}-wrapped-${tectonic-unwrapped.version}";
-  paths = [ tectonic-unwrapped ];
-
-  nativeBuildInputs = [ makeBinaryWrapper ];
-
-  passthru = {
-    unwrapped = tectonic-unwrapped;
-    biber = biber-for-tectonic;
-    tests = callPackage ./tests.nix { };
-
-    # The version locked tectonic web bundle, redirected from:
-    #   https://relay.fullyjustified.net/default_bundle_v33.tar
-    # To check for updates, see:
-    #   https://github.com/tectonic-typesetting/tectonic/blob/master/crates/bundles/src/lib.rs
-    # ... and look up `get_fallback_bundle_url`.
-    bundleUrl = "https://data1.fullyjustified.net/tlextras-2022.0r0.tar";
-  };
-
-  # Replace the unwrapped tectonic with the one wrapping it with biber
-  postBuild =
-    ''
-      rm $out/bin/{tectonic,nextonic}
-    ''
-    # Pin the version of the online TeX bundle that Tectonic's developer
-    # distribute, so that the `biber` version and the `biblatex` version
-    # distributed from there are compatible.
-    #
-    # Upstream is updating it's online TeX bundle slower then
-    # https://github.com/plk/biber. That's why we match here the `bundleURL`
-    # version with that of `biber-for-tectonic`. See also upstream discussion:
-    #
-    # https://github.com/tectonic-typesetting/tectonic/discussions/1122
-    #
-    # Hence, we can be rather confident that for the near future, the online
-    # TeX bundle won't be updated and hence the biblatex distributed there
-    # won't require a higher version of biber.
-    + ''
-      makeWrapper ${lib.getBin tectonic-unwrapped}/bin/tectonic $out/bin/tectonic \
-        --prefix PATH : "${lib.getBin biber-for-tectonic}/bin" \
-        --add-flags "--web-bundle ${tectonic.passthru.bundleUrl}" \
-        --inherit-argv0 ## make sure binary name e.g. `nextonic` is passed along
-      ln -s $out/bin/tectonic $out/bin/nextonic
-    '';
-
-  meta = tectonic-unwrapped.meta // {
-    description = "Tectonic TeX/LaTeX engine, wrapped with a compatible biber";
-    maintainers = with lib.maintainers; [
-      doronbehar
-      bryango
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a58cf1edb0c..7483be859124 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2683,7 +2683,7 @@ with pkgs;
   beetsPackages = lib.recurseIntoAttrs (callPackage ../tools/audio/beets { });
   inherit (beetsPackages) beets beets-unstable;
 
-  biber-for-tectonic = callPackage ../tools/typesetting/tectonic/biber.nix { };
+  biber-for-tectonic = callPackage ../by-name/te/tectonic/biber.nix { };
 
   binlore = callPackage ../development/tools/analysis/binlore { };
 
@@ -10691,9 +10691,7 @@ with pkgs;
 
   tclap_1_4 = callPackage ../development/libraries/tclap/1.4.nix { };
 
-  tectonic = callPackage ../tools/typesetting/tectonic/wrapper.nix { };
-
-  tectonic-unwrapped = callPackage ../tools/typesetting/tectonic {
+  tectonic-unwrapped = callPackage ../by-name/te/tectonic/unwrapped.nix {
     harfbuzz = harfbuzzFull;
   };
 
