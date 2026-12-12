From: =?utf-8?q?Miguel_Madrid-Menc=C3=ADa?= <miguel.madrid.mencia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veryfasttree: adopt and modernize
Date: Sat, 12 Dec 2026 18:54:30 +0000
Message-ID: <601471.patch.1d73d9de3b5e@nixpkgs.nixlore.dev>
In-Reply-To: <601471@nixpkgs.nixlore.dev>
References: <601471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601471/commits/1d73d9de3b5e92131b28339cf3216dc62f9d0028
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package was orphaned since cd5b7a7ee7e2. Add mimame as maintainer.
v4.0.5 remains the latest upstream release.

Build with USE_SHARED: link nixpkgs zlib, bzip2, robin-map, xxhash and
boost instead of the frozen copies under libs/, so security updates
reach the binary. This also lifts the darwin breakage. Both darwin
arches died compiling the vendored zlib: its fdopen macro in
libs/zlib/zutil.h breaks the SDK stdio.h under clang 21 (hydra builds
310770738 and 310770740). The vendored copies are no longer compiled,
so drop the broken mark.

Disable USE_NATIVE: -march=native tunes the binary to the build
machine. Debian picks the same two flags.

robin-map 1.4 does not build under the pinned C++11. Apply Debian's
patch bumping the standard to C++17. clang rejects the 'register'
keyword under C++17, so remove its three obsolete uses in
src/Knuth.cpp.

Drop the custom installPhase: upstream carries an install rule for the
binary. Install the shipped man page instead.

Switch to tag=, add changelog, updateScript, strictDeps, parallel
building, and a passthru.tests entry that infers a tree from a small
test alignment.

Verified on aarch64-darwin and x86_64-linux (LAN builder): the binary
prints VeryFastTree 4.0.5, the test derivation builds on both, otool
and readelf show libz and libbz2 from the store, and the binary
carries no vendored zlib or bzip2 strings. x86_64-darwin was not
built locally; its hydra failure sat in the vendored zlib object that
this change removes from the build.

Co-authored-by: Étienne Mollier <emollier@debian.org>
Assisted-by: OpenCode:qwen3.8-flash
---
 pkgs/by-name/ve/veryfasttree/package.nix | 98 +++++++++++++++++++++---
 1 file changed, 87 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ve/veryfasttree/package.nix b/pkgs/by-name/ve/veryfasttree/package.nix
index a20bcbd1f06b..eeaefd369104 100644
--- a/pkgs/by-name/ve/veryfasttree/package.nix
+++ b/pkgs/by-name/ve/veryfasttree/package.nix
@@ -2,8 +2,17 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
+  boost,
+  bzip2,
+  installShellFiles,
   llvmPackages,
+  nix-update-script,
+  robin-map,
+  runCommand,
+  xxhash,
+  zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -13,29 +22,96 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "citiususc";
     repo = "veryfasttree";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-xoz2mK72gvNRpA4kGInAb3WHa/D8HvXprUQiJClLwh8=";
   };
 
-  nativeBuildInputs = [ cmake ];
-  buildInputs = lib.optional stdenv.cc.isClang llvmPackages.openmp;
+  # upstream pins C++11, which robin-map 1.4 does not compile under.
+  # Patch from Debian, pending upstream issue 26:
+  # https://github.com/citiususc/veryfasttree/issues/26
+  patches = [
+    (fetchpatch {
+      url = "https://salsa.debian.org/med-team/veryfasttree/-/raw/5387bf4dd252e7ff6f5ef7cc041b55e0dba3e6bb/debian/patches/robin_map.patch";
+      hash = "sha256-Y5rLGhzfHITm4JltSIUsmJvdHD1tafC6m3iEjOffUQo=";
+    })
+  ];
 
-  installPhase = ''
-    runHook preInstall
+  # 'register' was removed in C++17 and clang rejects it. Compilers ignore
+  # the hint anyway. Three local declarations in Knuth's RNG.
+  postPatch = ''
+    substituteInPlace src/Knuth.cpp \
+      --replace-fail "register int i,j;" "int i,j;" \
+      --replace-fail "register int t,j;" "int t,j;" \
+      --replace-fail "register long ss=" "long ss="
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    installShellFiles
+  ];
+
+  # USE_SHARED links nixpkgs zlib, bzip2, robin-map, xxhash and boost headers
+  # instead of the frozen copies under libs/, so security updates reach the
+  # binary. CLI11 and bxzstr stay bundled: upstream has no switch for them.
+  # USE_NATIVE would add -march=native, which tunes the binary to the build
+  # machine and leaves it unusable elsewhere. Debian picks the same flags.
+  cmakeFlags = [
+    "-DUSE_SHARED=ON"
+    "-DUSE_NATIVE=OFF"
+  ];
+
+  buildInputs = [
+    boost
+    bzip2
+    robin-map
+    xxhash
+    zlib
+  ]
+  ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
 
-    install -m755 -D VeryFastTree $out/bin/VeryFastTree
+  strictDeps = true;
+  enableParallelBuilding = true;
 
-    runHook postInstall
+  # the upstream install rule covers the binary only
+  postInstall = ''
+    installManPage "$cmakeDir/man/VeryFastTree.1"
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+
+    tests =
+      let
+        alignment = builtins.toFile "veryfasttree-test.fa" ''
+          >seq1
+          ATGAAACGTTTCGGGCACTTAAGTCCGGTTACGAATCGGATCAGCTTAGGCCTTTACGGATCAAGTC
+          >seq2
+          ATGAAACGTTTCGGGCACTTAAGTCCGGTTACGAATCGGATCAGCTTAGGCCTTTACGGATCAAGTT
+          >seq3
+          ATGAAACGCTTCGGGCACTTAAGTCCGGTTACGAATCGGATCAGCTTAGGCCTTTACGGATCAAGTA
+          >seq4
+          ATGAAACGTTTCGGGCACTTAAGTCCGGTTACGAATCGGATCAGCTTAGGCCTTTACGGATGAAGTG
+          >seq5
+          ATGAAACGTTTCGGGCACTTAAGTCCGGTTACGAATCGGATCAGCTTAGGCCTTTACGGATCAAGAC
+          >seq6
+          ATGAAACGTTTCGGGCACTTAAGTCCGGTTACGAATCGGATCAGCTTAGGCCTTTTCGGATCAAGAT
+        '';
+      in
+      {
+        newick = runCommand "veryfasttree-test-newick" { } ''
+          ${finalAttrs.finalPackage}/bin/VeryFastTree ${alignment} > $out
+          grep -q ";" $out
+        '';
+      };
+  };
+
   meta = {
     description = "Speeding up the estimation of phylogenetic trees for large alignments through parallelization and vectorization strategies";
     mainProgram = "VeryFastTree";
     homepage = "https://github.com/citiususc/veryfasttree";
+    changelog = "https://github.com/citiususc/veryfasttree/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
-    platforms = lib.platforms.all;
-    # last successful hydra build on darwin was in 2024
-    broken = stdenv.hostPlatform.isDarwin;
+    maintainers = [ lib.maintainers.mimame ];
+    platforms = lib.platforms.unix;
   };
 })
