From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] blender: prefer using alias for desired pythonPackages
Date: Tue, 05 Mar 2024 14:22:52 +0000
Message-ID: <293514.patch.bd78a3bfa5e4@nixpkgs.nixlore.dev>
In-Reply-To: <293514@nixpkgs.nixlore.dev>
References: <293514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293514/commits/bd78a3bfa5e4437822ec89a8642ae25ccdcb1956
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise all these references have to be updated whenever the Python
version is changed.
---
 pkgs/applications/misc/blender/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
index 40a5e9066ebb..e689e0a6b506 100644
--- a/pkgs/applications/misc/blender/default.nix
+++ b/pkgs/applications/misc/blender/default.nix
@@ -130,7 +130,7 @@ stdenv.mkDerivation (finalAttrs: rec {
             --replace '${"$"}{LIBDIR}/opencollada' \
                       '${opencollada}' \
             --replace '${"$"}{PYTHON_LIBPATH}/site-packages/numpy' \
-                      '${python310Packages.numpy}/${python.sitePackages}/numpy'
+                      '${pythonPackages.numpy}/${python.sitePackages}/numpy'
         ''
       else
         ''
@@ -149,8 +149,8 @@ stdenv.mkDerivation (finalAttrs: rec {
       "-DPYTHON_INCLUDE_DIR=${python}/include/${python.libPrefix}"
       "-DPYTHON_LIBPATH=${python}/lib"
       "-DPYTHON_LIBRARY=${python.libPrefix}"
-      "-DPYTHON_NUMPY_INCLUDE_DIRS=${python310Packages.numpy}/${python.sitePackages}/numpy/core/include"
-      "-DPYTHON_NUMPY_PATH=${python310Packages.numpy}/${python.sitePackages}"
+      "-DPYTHON_NUMPY_INCLUDE_DIRS=${pythonPackages.numpy}/${python.sitePackages}/numpy/core/include"
+      "-DPYTHON_NUMPY_PATH=${pythonPackages.numpy}/${python.sitePackages}"
       "-DPYTHON_VERSION=${python.pythonVersion}"
       "-DWITH_ALEMBIC=ON"
       "-DWITH_CODEC_FFMPEG=ON"
@@ -198,7 +198,7 @@ stdenv.mkDerivation (finalAttrs: rec {
       cmake
       llvmPackages.llvm.dev
       makeWrapper
-      python310Packages.wrapPython
+      pythonPackages.wrapPython
     ]
     ++ lib.optionals cudaSupport [
       addOpenGLRunpath
@@ -281,7 +281,7 @@ stdenv.mkDerivation (finalAttrs: rec {
     ++ lib.optional jackaudioSupport libjack2
     ++ lib.optional spaceNavSupport libspnav;
 
-  pythonPath = with python310Packages; [
+  pythonPath = with pythonPackages; [
     numpy
     requests
     zstandard
