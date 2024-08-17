From: "Sergei Zimmerman" <serjtsimmerman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arrayfire: apply patch for newer opencl-clhpp
Date: Sat, 17 Aug 2024 15:07:25 +0000
Message-ID: <335392.patch.d62cf4c9fd63@nixpkgs.nixlore.dev>
In-Reply-To: <335392@nixpkgs.nixlore.dev>
References: <335392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335392/commits/d62cf4c9fd63aae24b849d1da6eec6c16ae36f60
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/arrayfire/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/arrayfire/default.nix b/pkgs/development/libraries/arrayfire/default.nix
index d52191c56533..e13585ec68ca 100644
--- a/pkgs/development/libraries/arrayfire/default.nix
+++ b/pkgs/development/libraries/arrayfire/default.nix
@@ -49,6 +49,7 @@
   #       { libsOnly = true; };
   # }
 , nvidiaComputeDrivers ? null
+, fetchpatch
 }:
 
 # ArrayFire compiles with 64-bit BLAS, but some tests segfault or throw
@@ -130,7 +131,15 @@ stdenv.mkDerivation rec {
 
   # ArrayFire have a repo with assets for the examples. Since we don't build
   # the examples anyway, remove the dependency on assets.
-  patches = [ ./no-assets.patch ./no-download.patch ];
+  patches = [
+    ./no-assets.patch
+    ./no-download.patch
+    # Fix for newer opencl-clhpp. Remove with the next release.
+    (fetchpatch {
+      url = "https://github.com/arrayfire/arrayfire/pull/3562.patch";
+      hash = "sha256-AdWlpcRTn9waNAaVpZfK6sJ/xBQLiBC4nBeEYiGNN50";
+    })
+  ];
 
   postPatch = ''
     mkdir -p ./extern/af_glad-src
