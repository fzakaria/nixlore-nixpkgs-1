From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/71] firestarter: 2.0 -> 2.1
Date: Tue, 23 Apr 2024 03:55:18 +0000
Message-ID: <306172.patch.a731888a22ce@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/a731888a22ce4f4aa3c277fca148331351505c39
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/firestarter/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/firestarter/default.nix b/pkgs/applications/misc/firestarter/default.nix
index 43913f995d65..55486c1fd79c 100644
--- a/pkgs/applications/misc/firestarter/default.nix
+++ b/pkgs/applications/misc/firestarter/default.nix
@@ -16,20 +16,20 @@
 let
   inherit (lib.lists) optionals;
   inherit (lib.strings) cmakeBool cmakeFeature optionalString;
-  inherit (cudaPackages) cuda_cudart cuda_nvcc cudaOlder libcublas libcurand;
+  inherit (cudaPackages) cuda_cudart cuda_nvcc cudaOlder libcublas libcufft libcurand;
   hwloc = pkgs.hwloc.overrideAttrs (prevAttrs: {
     configureFlags = prevAttrs.configureFlags ++ [ "--enable-static" ];
   });
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "firestarter";
-  version = "2.0";
+  version = "2.1";
 
   src = fetchFromGitHub {
     owner = "tud-zih-energy";
     repo = "FIRESTARTER";
     rev = "v${finalAttrs.version}";
-    sha256 = "1ik6j1lw5nldj4i3lllrywqg54m9i2vxkxsb2zr4q0d2rfywhn23";
+    hash = "sha256-LblbOg8btbdOnda0jFWasmslgdyPvffJWR4k34mff1A=";
     fetchSubmodules = true;
   };
 
@@ -42,9 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs =
     [ hwloc ]
     ++ optionals (!withCuda) [ glibc.static ]
-    ++ optionals withCuda [ glibc_multi cuda_cudart libcublas libcurand ];
-
-  cudaEnableCmakeFindCudaToolkitSupport = withCuda;
+    ++ optionals withCuda [ glibc_multi cuda_cudart libcufft libcublas libcurand ];
 
   cmakeFlags = [
     (cmakeBool "FIRESTARTER_BUILD_HWLOC" false)
