From: "Tom Westerhout" <14264576+twesterhout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] halide: 16.0.0 -> 17.0.1
Date: Mon, 26 Feb 2024 13:18:25 +0000
Message-ID: <291572.patch.c44d62d24d37@nixpkgs.nixlore.dev>
In-Reply-To: <291572@nixpkgs.nixlore.dev>
References: <291572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291572/commits/c44d62d24d371f0c4d54394a9e0f5524ebddbc5b
X-GitHub-Login: twesterhout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/halide/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/halide/default.nix b/pkgs/development/compilers/halide/default.nix
index 738ecc81a156..14311132b7c1 100644
--- a/pkgs/development/compilers/halide/default.nix
+++ b/pkgs/development/compilers/halide/default.nix
@@ -2,6 +2,7 @@
 , llvmPackages
 , lib
 , fetchFromGitHub
+, flatbuffers
 , cmake
 , libffi
 , libpng
@@ -18,13 +19,13 @@ assert blas.implementation == "openblas" && lapack.implementation == "openblas";
 
 stdenv.mkDerivation rec {
   pname = "halide";
-  version = "16.0.0";
+  version = "17.0.1";
 
   src = fetchFromGitHub {
     owner = "halide";
     repo = "Halide";
     rev = "v${version}";
-    sha256 = "sha256-lJQrXkJgBmGb/QMSxwuPkkHOSgEDowLWzIolp1km2Y8=";
+    sha256 = "sha256-43jPItXJl/dEvEdlHJJxm1gIsfVoXixIVcGGwK3usQQ=";
   };
 
   postPatch = ''
@@ -61,9 +62,12 @@ stdenv.mkDerivation rec {
     # v16 release (See https://github.com/halide/Halide/commit/09c5d1d19ec8e6280ccbc01a8a12decfb27226ba)
     # These tests also fail to compile on Darwin because of some missing command line options...
     "-DWITH_TEST_FUZZ=OFF"
+    # Disable FetchContent for flatbuffers and use the version from nixpkgs instead
+    "-DFLATBUFFERS_USE_FETCHCONTENT=OFF"
   ];
 
   doCheck = true;
+  strictDeps = true;
 
   # Note: disable mullapudi2016_fibonacci because it requires too much
   # parallelism for remote builders
@@ -89,7 +93,10 @@ stdenv.mkDerivation rec {
     libGL
   ];
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    flatbuffers
+  ];
 
   meta = with lib; {
     description = "C++ based language for image processing and computational photography";
