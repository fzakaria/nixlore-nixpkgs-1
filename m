From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/74] earcut-hpp: pull in the EARCUT_BUILD_* guard fix, now merged upstream
Date: Fri, 30 May 2025 07:00:15 +0000
Message-ID: <412266.patch.6e057d70c336@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/6e057d70c3360d9e2abed0f9a21420c351972b72
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mapbox/earcut.hpp#139 is merged. Our pinned rev predates it by 11
CMakeLists.txt-touching commits of unrelated FetchContent/fixtures
rework, so a single-commit fetchpatch2 doesn't apply; fetch the
CMakeLists.txt-only diff across that whole range instead (via GitHub's
compare view, filtered to that one file) - the result is byte-identical
to upstream master's current CMakeLists.txt.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/ea/earcut-hpp/package.nix | 32 ++++++++++++++++++++------
 1 file changed, 25 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ea/earcut-hpp/package.nix b/pkgs/by-name/ea/earcut-hpp/package.nix
index 59ca84aedc6b..09eef9df15e6 100644
--- a/pkgs/by-name/ea/earcut-hpp/package.nix
+++ b/pkgs/by-name/ea/earcut-hpp/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   nix-update-script,
 }:
@@ -27,13 +28,30 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "EARCUT_BUILD_VIZ" false)
   ];
 
-  # Upstream's own CMakeLists.txt leaves its test/bench/viz helper libraries
-  # (fixtures/comparison/libtess2) unconditionally defined even with the
-  # above options off, which would otherwise pull them (and libtess2's own
-  # sources) into the default "all" target. The real earcut_hpp target is a
-  # plain INTERFACE library - nothing to compile - so skip building "all"
-  # entirely; install (which only needs the configure step to have produced
-  # the export files) is all that's needed.
+  patches = [
+    # Guards the test/bench/libtess2/common helper targets behind
+    # EARCUT_BUILD_*, which upstream's own CMakeLists.txt previously left
+    # unconditionally defined even with those options off. Merged upstream:
+    # https://github.com/mapbox/earcut.hpp/pull/139
+    #
+    # Our pinned rev predates that fix by 11 CMakeLists.txt-touching commits
+    # (unrelated FetchContent/fixtures rework in between), so this fetches
+    # the full CMakeLists.txt-only diff across that range instead of just
+    # the one commit - the result is byte-identical to upstream master's
+    # current CMakeLists.txt. Scoped to CMakeLists.txt only: none of the
+    # other files in that range (algorithm, test fixtures) are pulled in.
+    (fetchpatch2 {
+      name = "guard-test-bench-viz-helper-targets.patch";
+      url = "https://github.com/mapbox/earcut.hpp/compare/f36ced7e50254738c4e5af1a239f5fb7b1094007...2fbafada15dbe5350c606426e17111b91a964e55.diff";
+      includes = [ "CMakeLists.txt" ];
+      hash = "sha256-UIlHnJfY5bJRwxmwnwauIRQEkVpeYVyY8gdBoIIh9j4=";
+    })
+  ];
+
+  # The real earcut_hpp target is a plain INTERFACE library - nothing to
+  # compile - so skip building "all" entirely; install (which only needs
+  # the configure step to have produced the export files) is all that's
+  # needed.
   dontBuild = true;
 
   nativeBuildInputs = [ cmake ];
