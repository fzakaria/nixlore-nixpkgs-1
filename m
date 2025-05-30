From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/74] earcut-hpp: bump pin to master, do a real build and run its tests
Date: Fri, 30 May 2025 07:00:16 +0000
Message-ID: <412266.patch.ea77a8493c8f@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/ea77a8493c8f22fefa2a89a2c2d2412071c586a4
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous pin predated the EARCUT_BUILD_* guard fix (#139) and the
whole FetchContent-based test infrastructure by many commits, and the
package worked around it entirely with dontBuild = true and all three
EARCUT_BUILD_* options off. Bumping the pin to current master picks up
#139 for free and lets EARCUT_BUILD_TESTS actually run upstream's real
GTest suite, fully offline via FETCHCONTENT_SOURCE_DIR_* overrides for
earcut_js/picojson/googletest (same idiom used elsewhere on this
branch). BUILD_GMOCK/INSTALL_GTEST are off to stop googletest's own
install() rules from leaking gtest/gmock files into $out.

71/71 tests pass.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/ea/earcut-hpp/package.nix | 72 +++++++++++++++-----------
 1 file changed, 42 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/ea/earcut-hpp/package.nix b/pkgs/by-name/ea/earcut-hpp/package.nix
index 09eef9df15e6..05410ef64ecb 100644
--- a/pkgs/by-name/ea/earcut-hpp/package.nix
+++ b/pkgs/by-name/ea/earcut-hpp/package.nix
@@ -2,14 +2,13 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   cmake,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "earcut-hpp";
-  version = "0-unstable-2025-09-18";
+  version = "0-unstable-2026-10-31";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -18,41 +17,54 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "mapbox";
     repo = "earcut.hpp";
-    rev = "f36ced7e50254738c4e5af1a239f5fb7b1094007";
-    hash = "sha256-hsi4pvgCf9qg70QNYFHh8NO58Wclf15sXv227IoA8vg=";
+    rev = "2fbafada15dbe5350c606426e17111b91a964e55";
+    hash = "sha256-DbYRO/7ICq5Tk5eKj4WTYD3mq2GxvgXkhfbkIhExzWA=";
+  };
+
+  # Test fixture data/JSON (not a C++ library) fetched by CMakeLists.txt via
+  # FetchContent when EARCUT_BUILD_TESTS is on. Pinned here and handed back in
+  # via FETCHCONTENT_SOURCE_DIR_* below so the sandboxed build never touches
+  # the network.
+  earcutJsSrc = fetchFromGitHub {
+    owner = "mapbox";
+    repo = "earcut";
+    tag = "v3.2.4";
+    hash = "sha256-aS3RWSfGpeikdvrj7pl3BgS4yKEcqbEixlgPl+0LJCk=";
+  };
+
+  picojsonSrc = fetchFromGitHub {
+    owner = "kazuho";
+    repo = "picojson";
+    tag = "v1.3.0";
+    hash = "sha256-wMYfVuDEBCrU0cl32suCiM9yaayvy1zRkrqVMMLSntY=";
+  };
+
+  googletestSrc = fetchFromGitHub {
+    owner = "google";
+    repo = "googletest";
+    tag = "v1.15.2";
+    hash = "sha256-1OJ2SeSscRBNr7zZ/a8bJGIqAnhkg45re0j3DtPfcXM=";
   };
 
   cmakeFlags = [
-    (lib.cmakeBool "EARCUT_BUILD_TESTS" false)
+    (lib.cmakeBool "EARCUT_BUILD_TESTS" true)
+    # Not correctness tests, and VIZ needs a GUI/OpenGL context, inappropriate
+    # for a sandboxed build.
     (lib.cmakeBool "EARCUT_BUILD_BENCH" false)
     (lib.cmakeBool "EARCUT_BUILD_VIZ" false)
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_EARCUT_JS" "${finalAttrs.earcutJsSrc}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_PICOJSON" "${finalAttrs.picojsonSrc}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_GOOGLETEST" "${finalAttrs.googletestSrc}")
+    # Without these, googletest's own install() rules run too and leak
+    # gtest/gmock headers, static libs, and .pc files into $out.
+    (lib.cmakeBool "BUILD_GMOCK" false)
+    (lib.cmakeBool "INSTALL_GTEST" false)
   ];
 
-  patches = [
-    # Guards the test/bench/libtess2/common helper targets behind
-    # EARCUT_BUILD_*, which upstream's own CMakeLists.txt previously left
-    # unconditionally defined even with those options off. Merged upstream:
-    # https://github.com/mapbox/earcut.hpp/pull/139
-    #
-    # Our pinned rev predates that fix by 11 CMakeLists.txt-touching commits
-    # (unrelated FetchContent/fixtures rework in between), so this fetches
-    # the full CMakeLists.txt-only diff across that range instead of just
-    # the one commit - the result is byte-identical to upstream master's
-    # current CMakeLists.txt. Scoped to CMakeLists.txt only: none of the
-    # other files in that range (algorithm, test fixtures) are pulled in.
-    (fetchpatch2 {
-      name = "guard-test-bench-viz-helper-targets.patch";
-      url = "https://github.com/mapbox/earcut.hpp/compare/f36ced7e50254738c4e5af1a239f5fb7b1094007...2fbafada15dbe5350c606426e17111b91a964e55.diff";
-      includes = [ "CMakeLists.txt" ];
-      hash = "sha256-UIlHnJfY5bJRwxmwnwauIRQEkVpeYVyY8gdBoIIh9j4=";
-    })
-  ];
-
-  # The real earcut_hpp target is a plain INTERFACE library - nothing to
-  # compile - so skip building "all" entirely; install (which only needs
-  # the configure step to have produced the export files) is all that's
-  # needed.
-  dontBuild = true;
+  doCheck = true;
+  # ctest otherwise only reports the one earcut_tests target it wraps the
+  # whole GTest binary as; -V surfaces that binary's own per-case output.
+  checkFlags = [ "ARGS=-V" ];
 
   nativeBuildInputs = [ cmake ];
 
