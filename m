From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] embree: 4.3.3 -> 4.4.0
Date: Sat, 26 Apr 2025 02:01:37 +0000
Message-ID: <401927.patch.c1bbd741e009@nixpkgs.nixlore.dev>
In-Reply-To: <401927@nixpkgs.nixlore.dev>
References: <401927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401927/commits/c1bbd741e0099dd5e85105df0d8a62de76c2c2ee
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/embree/default.nix | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/embree/default.nix b/pkgs/development/libraries/embree/default.nix
index 96e431e14c05..9e673522fd43 100644
--- a/pkgs/development/libraries/embree/default.nix
+++ b/pkgs/development/libraries/embree/default.nix
@@ -7,7 +7,7 @@
   ispc,
   tbb,
   glfw,
-  openimageio_2,
+  openimageio,
   libjpeg,
   libpng,
   libpthreadstubs,
@@ -15,15 +15,15 @@
   glib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "embree";
-  version = "4.3.3";
+  version = "4.4.0";
 
   src = fetchFromGitHub {
     owner = "embree";
     repo = "embree";
-    rev = "v${version}";
-    sha256 = "sha256-bHVokEfnTW2cJqx3Zz2x1hIH07WamPAVFY9tiv6nHd0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bHVokEfnTW2cJqx3Zz2x1hIH07WamPAVFY9tiv6nHd0=";
   };
 
   postPatch = ''
@@ -50,20 +50,20 @@ stdenv.mkDerivation rec {
   buildInputs = [
     tbb
     glfw
-    openimageio_2
+    openimageio
     libjpeg
     libpng
     libX11
     libpthreadstubs
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ glib ];
 
-  meta = with lib; {
+  meta = {
     description = "High performance ray tracing kernels from Intel";
     homepage = "https://embree.github.io/";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       hodapp
     ];
-    license = licenses.asl20;
-    platforms = platforms.unix;
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
   };
-}
+})
