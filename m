From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openblas: add x86_64-windows support
Date: Fri, 25 Apr 2025 18:04:56 +0000
Message-ID: <401827.patch.6314b689889e@nixpkgs.nixlore.dev>
In-Reply-To: <401827@nixpkgs.nixlore.dev>
References: <401827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401827/commits/6314b689889e559df1c761c21ecd4d39dc67d5f8
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/openblas/default.nix       | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index a34127d3e2dc..57d301d9c853 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -101,6 +101,14 @@ let
       USE_OPENMP = !stdenv.hostPlatform.isMusl;
     };
 
+    x86_64-windows = {
+      BINARY = 64;
+      TARGET = setTarget "ATHLON";
+      DYNAMIC_ARCH = setDynamicArch true;
+      NO_AVX512 = !enableAVX512;
+      USE_OPENMP = false;
+    };
+
     powerpc64le-linux = {
       BINARY = 64;
       TARGET = setTarget "POWER5";
@@ -280,6 +288,9 @@ stdenv.mkDerivation rec {
 
           # Setup symlinks for blas / lapack
     ''
+    + lib.optionalString stdenv.hostPlatform.isMinGW ''
+      ln -s $out/bin/*.dll $out/lib
+    ''
     + lib.optionalString enableShared ''
       ln -s $out/lib/libopenblas${shlibExt} $out/lib/libblas${shlibExt}
       ln -s $out/lib/libopenblas${shlibExt} $out/lib/libcblas${shlibExt}
