From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] magma-hip: remove ROCm version detection patch, set ROCM_CORE
Date: Mon, 23 Dec 2024 16:55:32 +0000
Message-ID: <367695.patch.5322ba8d86d5@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695/commits/5322ba8d86d56a29d952c184d884829c78ceb420
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the build against rocmPackages_6

Can't easily apply the PR as a patch because we rely on the tarball with pregenerated
hipified files ∴ fetchpatch of the PR will apply cleanly but fail to build
---
 .../libraries/science/math/magma/generic.nix    | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
index ff0b5c8ae893..ff3cab98b4f7 100644
--- a/pkgs/development/libraries/science/math/magma/generic.nix
+++ b/pkgs/development/libraries/science/math/magma/generic.nix
@@ -117,18 +117,11 @@ stdenv.mkDerivation {
     "test"
   ];
 
-  patches = lib.optionals (version == "2.9.0") [
-    # get ROCm version directly
-    # https://github.com/icl-utk-edu/magma/pull/27
-    (fetchpatch {
-      url = "https://github.com/icl-utk-edu/magma/commit/10fe816b763c41099fa1c978a79d6869246671cf.patch";
-      hash = "sha256-qSY5ACMHyHofJdQKyPqx8sI8GbPD6IZezmCd8qOS5OM=";
-    })
-  ];
-
-  # Fixup for the python test runners
   postPatch =
     ''
+      # For rocm version script invoked by cmake
+      patchShebangs tools/
+      # Fixup for the python test runners
       patchShebangs ./testing/run_{tests,summarize}.py
     ''
     + lib.optionalString (strings.versionOlder version "2.9.0") ''
@@ -201,6 +194,10 @@ stdenv.mkDerivation {
       (strings.cmakeFeature "MIN_ARCH" minArch) # Disarms magma's asserts
     ]
     ++ lists.optionals rocmSupport [
+      # Can be removed once https://github.com/icl-utk-edu/magma/pull/27 is merged
+      # Can't easily apply the PR as a patch because we rely on the tarball with pregenerated
+      # hipified files ∴ fetchpatch of the PR will apply cleanly but fail to build
+      (strings.cmakeFeature "ROCM_CORE" "${effectiveRocmPackages.clr}")
       (strings.cmakeFeature "CMAKE_C_COMPILER" "${effectiveRocmPackages.clr}/bin/hipcc")
       (strings.cmakeFeature "CMAKE_CXX_COMPILER" "${effectiveRocmPackages.clr}/bin/hipcc")
     ];
