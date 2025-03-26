From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openimagedenoise: 2.2.2 -> 2.3.2
Date: Wed, 26 Mar 2025 15:43:14 +0000
Message-ID: <393413.patch.069a66325edb@nixpkgs.nixlore.dev>
In-Reply-To: <393413@nixpkgs.nixlore.dev>
References: <393413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393413/commits/069a66325edbc7231aafa41159b1e9b20e62d636
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+ fix build failure with GCC14
---
 pkgs/by-name/op/openimagedenoise/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/op/openimagedenoise/package.nix b/pkgs/by-name/op/openimagedenoise/package.nix
index f9594f76c48d..b15816eefc19 100644
--- a/pkgs/by-name/op/openimagedenoise/package.nix
+++ b/pkgs/by-name/op/openimagedenoise/package.nix
@@ -15,19 +15,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openimagedenoise";
-  version = "2.2.2";
+  version = "2.3.2";
 
   # The release tarballs include pretrained weights, which would otherwise need to be fetched with git-lfs
   src = fetchzip {
-    url = "https://github.com/OpenImageDenoise/oidn/releases/download/v${finalAttrs.version}/oidn-${finalAttrs.version}.src.tar.gz";
-    sha256 = "sha256-ZIrs4oEb+PzdMh2x2BUFXKyu/HBlFb3CJX24ciEHy3Q=";
+    url = "https://github.com/RenderKit/oidn/releases/download/v${finalAttrs.version}/oidn-${finalAttrs.version}.src.tar.gz";
+    sha256 = "sha256-yTa6U/1idfidbfNTQ7mXcroe7M4eM7Frxi45A/7e2A8=";
   };
 
   patches = lib.optional cudaSupport ./cuda.patch;
 
   postPatch = ''
-    substituteInPlace devices/metal/CMakeLists.txt \
-      --replace-fail "AppleClang" "Clang"
+    # fix build failure with GCC14
+    substituteInPlace cmake/oidn_platform.cmake \
+      --replace-fail "set(CMAKE_CXX_STANDARD 11)" "set(CMAKE_CXX_STANDARD 14)"
   '';
 
   nativeBuildInputs =
@@ -61,11 +62,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = with lib; {
-    homepage = "https://openimagedenoise.github.io";
+    homepage = "https://www.openimagedenoise.org";
     description = "High-Performance Denoising Library for Ray Tracing";
     license = licenses.asl20;
     maintainers = [ maintainers.leshainc ];
     platforms = platforms.unix;
-    changelog = "https://github.com/OpenImageDenoise/oidn/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/RenderKit/oidn/blob/v${version}/CHANGELOG.md";
   };
 })
