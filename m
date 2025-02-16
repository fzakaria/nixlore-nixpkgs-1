From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] tectonic: move to pkgs/by-name
Date: Sun, 16 Feb 2025 08:55:20 +0000
Message-ID: <382520.patch.fcf20b1bd018@nixpkgs.nixlore.dev>
In-Reply-To: <382520@nixpkgs.nixlore.dev>
References: <382520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382520/commits/fcf20b1bd0180faee89b24b6853fb663702c9a6d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tectonic/package.nix        |  63 ++++++++++++
 pkgs/by-name/te/tectonic/tests.nix          | 107 ++++++++++++++++++++
 pkgs/tools/typesetting/tectonic/default.nix |   2 +-
 pkgs/tools/typesetting/tectonic/tests.nix   | 107 --------------------
 pkgs/tools/typesetting/tectonic/wrapper.nix |  63 ------------
 pkgs/top-level/all-packages.nix             |   2 -
 6 files changed, 171 insertions(+), 173 deletions(-)
 create mode 100644 pkgs/by-name/te/tectonic/package.nix
 create mode 100644 pkgs/by-name/te/tectonic/tests.nix
 delete mode 100644 pkgs/tools/typesetting/tectonic/tests.nix
 delete mode 100644 pkgs/tools/typesetting/tectonic/wrapper.nix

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
diff --git a/pkgs/tools/typesetting/tectonic/default.nix b/pkgs/tools/typesetting/tectonic/default.nix
index 58c92c1dc4af..92d3fa34f134 100644
--- a/pkgs/tools/typesetting/tectonic/default.nix
+++ b/pkgs/tools/typesetting/tectonic/default.nix
@@ -1,6 +1,6 @@
 /*
   This file provides the `tectonic-unwrapped` package. On the other hand,
-  the `tectonic` package is defined in `./wrapper.nix`, by wrapping
+  the `tectonic` package is defined in `../tectonic/package.nix`, by wrapping
   - [`tectonic-unwrapped`](./default.nix) i.e. this package, and
   - [`biber-for-tectonic`](./biber.nix),
     which provides a compatible version of `biber`.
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
index 16ebad70b3ff..923f605b6edb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10683,8 +10683,6 @@ with pkgs;
 
   tclap_1_4 = callPackage ../development/libraries/tclap/1.4.nix { };
 
-  tectonic = callPackage ../tools/typesetting/tectonic/wrapper.nix { };
-
   tectonic-unwrapped = callPackage ../tools/typesetting/tectonic {
     harfbuzz = harfbuzzFull;
   };
