From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opencv: switch to openexr_3
Date: Wed, 22 Jan 2025 10:13:36 +0000
Message-ID: <375774.patch.2b2a13782b68@nixpkgs.nixlore.dev>
In-Reply-To: <375774@nixpkgs.nixlore.dev>
References: <375774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375774/commits/2b2a13782b6842091e943a62f6d7f7116d89cc12
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencv/4.x.nix | 4 ----
 pkgs/top-level/all-packages.nix           | 1 -
 2 files changed, 5 deletions(-)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 0b57a0bbf336..bd90e228fc3b 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -29,7 +29,6 @@
   libwebp,
   enableEXR ? !stdenv.hostPlatform.isDarwin,
   openexr,
-  ilmbase,
   enableJPEG2000 ? true,
   openjpeg,
   enableEigen ? true,
@@ -370,7 +369,6 @@ effectiveStdenv.mkDerivation {
     ]
     ++ optionals enableEXR [
       openexr
-      ilmbase
     ]
     ++ optionals enableJPEG2000 [
       openjpeg
@@ -464,8 +462,6 @@ effectiveStdenv.mkDerivation {
       cudaPackages.cuda_nvcc
     ];
 
-  env.NIX_CFLAGS_COMPILE = optionalString enableEXR "-I${ilmbase.dev}/include/OpenEXR";
-
   # Configure can't find the library without this.
   OpenBLAS_HOME = optionalString withOpenblas openblas_.dev;
   OpenBLAS = optionalString withOpenblas openblas_;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 44c912ee8e48..818ad8d02790 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10703,7 +10703,6 @@ with pkgs;
     # TODO: LTO does not work.
     # https://github.com/NixOS/nixpkgs/issues/343123
     enableLto = false;
-    openexr = openexr_2;
   };
 
   opencv4WithoutCuda = opencv4.override {
