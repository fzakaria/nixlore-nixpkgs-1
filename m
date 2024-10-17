From: "Tom Westerhout" <14264576+twesterhout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] halide: 16.0.0 -> 18.0.0
Date: Thu, 17 Oct 2024 09:08:32 +0000
Message-ID: <349237.patch.19c1507d6db6@nixpkgs.nixlore.dev>
In-Reply-To: <349237@nixpkgs.nixlore.dev>
References: <349237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349237/commits/19c1507d6db6b9a4ffd38bf2852df6afd8796c5b
X-GitHub-Login: twesterhout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/halide/default.nix | 29 ++++++++++++++-----
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 22 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/halide/default.nix b/pkgs/development/compilers/halide/default.nix
index 7540666b2e17..905ed2a43d33 100644
--- a/pkgs/development/compilers/halide/default.nix
+++ b/pkgs/development/compilers/halide/default.nix
@@ -4,6 +4,7 @@
   lib,
   fetchFromGitHub,
   cmake,
+  flatbuffers,
   libffi,
   libpng,
   libjpeg,
@@ -19,13 +20,13 @@ assert blas.implementation == "openblas" && lapack.implementation == "openblas";
 
 stdenv.mkDerivation rec {
   pname = "halide";
-  version = "16.0.0";
+  version = "18.0.0";
 
   src = fetchFromGitHub {
     owner = "halide";
     repo = "Halide";
     rev = "v${version}";
-    sha256 = "sha256-lJQrXkJgBmGb/QMSxwuPkkHOSgEDowLWzIolp1km2Y8=";
+    hash = "sha256-BPalUh9EgdCqVaWC1HoreyyRcPQc4QMIYnLrRoNDDCI=";
   };
 
   postPatch =
@@ -63,15 +64,27 @@ stdenv.mkDerivation rec {
     # v16 release (See https://github.com/halide/Halide/commit/09c5d1d19ec8e6280ccbc01a8a12decfb27226ba)
     # These tests also fail to compile on Darwin because of some missing command line options...
     "-DWITH_TEST_FUZZ=OFF"
+    # Disable FetchContent for flatbuffers and use the version from nixpkgs instead
+    "-DFLATBUFFERS_USE_FETCHCONTENT=OFF"
   ];
 
   doCheck = true;
 
-  # Note: disable mullapudi2016_fibonacci because it requires too much
-  # parallelism for remote builders
-  preCheck = ''
-    checkFlagsArray+=("ARGS=-E 'mullapudi2016_fibonacci'")
-  '';
+  preCheck =
+    let
+      disabledTests = lib.strings.concatStringsSep "|" [
+        # Requires too much parallelism for remote builders.
+        "mullapudi2016_fibonacci"
+        # Take too long---we don't want to run these in CI.
+        "adams2019_test_apps_autoscheduler"
+        "anderson2021_test_apps_autoscheduler"
+        "correctness_cross_compilation"
+        "correctness_simd_op_check_hvx"
+      ];
+    in
+    ''
+      checkFlagsArray+=("ARGS=-E '${disabledTests}'")
+    '';
 
   # Note: only openblas and not atlas part of this Nix expression
   # see pkgs/development/libraries/science/math/liblapack/3.5.0.nix
@@ -93,7 +106,7 @@ stdenv.mkDerivation rec {
       libGL
     ];
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [ cmake flatbuffers ];
 
   meta = with lib; {
     description = "C++ based language for image processing and computational photography";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 489fe0a38e1a..78f00230bb3a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8387,7 +8387,7 @@ with pkgs;
   halibut = callPackage ../tools/typesetting/halibut { };
 
   halide = callPackage ../development/compilers/halide {
-    llvmPackages = llvmPackages_16;
+    llvmPackages = llvmPackages_18;
   };
 
   hareThirdParty = recurseIntoAttrs (callPackage ./hare-third-party.nix { });
