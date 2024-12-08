From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packagesgalario: fix build
Date: Sun, 08 Dec 2024 03:48:25 +0000
Message-ID: <363044.patch.045655252364@nixpkgs.nixlore.dev>
In-Reply-To: <363044@nixpkgs.nixlore.dev>
References: <363044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363044/commits/045655252364935ab1db76d177c46619c7016bb1
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/galario/package.nix | 30 ++++++++++++++++++-----------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ga/galario/package.nix b/pkgs/by-name/ga/galario/package.nix
index 56476ed562ea..d601722efab4 100644
--- a/pkgs/by-name/ga/galario/package.nix
+++ b/pkgs/by-name/ga/galario/package.nix
@@ -10,23 +10,24 @@
   pythonPackages ? null,
   llvmPackages,
 }:
+
 let
   # CMake recipes are needed to build galario
   # Build process would usually download them
   great-cmake-cookoff = fetchzip {
     url = "https://github.com/UCL/GreatCMakeCookOff/archive/v2.1.9.tar.gz";
-    sha256 = "1yd53b5gx38g6f44jmjk4lc4igs3p25z6616hfb7aq79ly01q0w2";
+    hash = "sha256-ggMcgKfpYHWWgyYY84u4Q79IGCVTVkmIMw+N/soapfk=";
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs:{
   pname = "galario";
   version = "1.2.2";
 
   src = fetchFromGitHub {
     owner = "mtazzari";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "0dw88ga50x3jwyfgcarn4azlhiarggvdg262hilm7rbrvlpyvha0";
+    repo = "galario";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QMHtL9155VNphMKI1/Z7WUVIvyI2K/ac53J0UNRDiDc=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -41,10 +42,17 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = lib.optionals enablePython [
     pythonPackages.numpy
-    pythonPackages.cython
+    pythonPackages.cython_0
+    pythonPackages.distutils
     pythonPackages.pytest
   ];
 
+  postPatch = ''
+    substituteInPlace python/utils.py \
+      --replace-fail "trapz" "trapezoid" \
+      --replace-fail "np.int" "int"
+  '';
+
   nativeCheckInputs = lib.optionals enablePython [
     pythonPackages.scipy
     pythonPackages.pytest-cov
@@ -78,7 +86,7 @@ stdenv.mkDerivation rec {
     install_name_tool -change libgalario_single.dylib $out/lib/libgalario_single.dylib $out/lib/python*/site-packages/galario/single/libcommon.so
   '';
 
-  meta = with lib; {
+  meta = {
     description = "GPU Accelerated Library for Analysing Radio Interferometer Observations";
     longDescription = ''
       Galario is a library that exploits the computing power of modern
@@ -89,8 +97,8 @@ stdenv.mkDerivation rec {
       comparison to the observations.
     '';
     homepage = "https://mtazzari.github.io/galario/";
-    license = licenses.lgpl3;
-    maintainers = [ maintainers.smaret ];
-    platforms = platforms.all;
+    license = lib.licenses.lgpl3;
+    maintainers = [ lib.maintainers.smaret ];
+    platforms = lib.platforms.all;
   };
-}
+})
