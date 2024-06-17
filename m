From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] fixup! fixup! nerfstudio: init at 1.1.2
Date: Mon, 17 Jun 2024 19:20:31 +0000
Message-ID: <320599.patch.56dfd7cccfd9@nixpkgs.nixlore.dev>
In-Reply-To: <320599@nixpkgs.nixlore.dev>
References: <320599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320599/commits/56dfd7cccfd950c8ed49f4a7c44cfe6bec744a37
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open3d/package.nix | 52 ++++++++++++++++++++++++++----
 1 file changed, 45 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/op/open3d/package.nix b/pkgs/by-name/op/open3d/package.nix
index 6aa548b6775d..35e381b7ead7 100644
--- a/pkgs/by-name/op/open3d/package.nix
+++ b/pkgs/by-name/op/open3d/package.nix
@@ -11,6 +11,7 @@
   glfw3,
   xorg,
   assimp,
+  pkg-config,
   blas,
   curl,
   eigen,
@@ -18,6 +19,7 @@
   glew,
   imgui,
   nasm,
+  tinyobjloader,
   libjpeg,
   filament,
   libjpeg_turbo,
@@ -55,6 +57,28 @@ stdenv.mkDerivation rec {
 
   patches = [ ./0001-cmake-correct-msgpack-package-name.patch ];
 
+  extraCmakeFindModules = [
+    ./Findfilament.cmake
+    ./Findliblzf.cmake
+  ];
+  extraFindPackages = ''
+    # find_package(jsoncpp REQUIRED GLOBAL)
+    # add_library(jsoncpp ALIAS jsoncpp_lib)
+
+    find_package(msgpack REQUIRED GLOBAL)
+    find_package(TinyGLTF REQUIRED GLOBAL)
+    add_library(TinyGLTF::TinyGLTF ALIAS tinygltf::tinygltf)
+
+    # find_package(ZeroMQ REQUIRED GLOBAL)
+    # libzmq, libzmq-static
+    # add_library(Open3D::3rdparty_zeromq ALIAS libzmq-static)
+
+    # find_package(PkgConfig REQUIRED)
+    # pkg_check_modules(LIBCURL libcurl REQUIRED IMPORTED_TARGET)
+    # add_library(ext_curl ALIAS PkgConfig::LIBCURL)
+  '';
+  passAsFile = [ "extraFindPackages" ];
+
   postPatch = ''
     substituteInPlace "cmake/Open3DFetchISPCCompiler.cmake" \
       --replace-fail \
@@ -63,16 +87,25 @@ stdenv.mkDerivation rec {
                 DOWNLOAD_DIR "''${OPEN3D_THIRD_PARTY_DOWNLOAD_DIR}/ispc"
                 FIND_PACKAGE_ARGS ispc
         '
-    cat << \EOF > 3rdparty/jsoncpp/jsoncpp.cmake
-    find_package(jsoncpp REQUIRED)
-    add_library(jsoncpp ALIAS jsoncpp_lib)
-    EOF
+
+    substituteInPlace 3rdparty/find_dependencies.cmake \
+      --replace-fail \
+        'include(''${Open3D_3RDPARTY_DIR}/uvatlas/uvatlas.cmake)' \
+        '# include(''${Open3D_3RDPARTY_DIR}/uvatlas/uvatlas.cmake)'
+
+    sed -i "1r $extraFindPackagesPath" 3rdparty/find_dependencies.cmake
 
     rm -rf build/filament
+
+    echo "Installing extraCmakeFindModules" >&2
     mkdir -p cmake/
-    cp ${./Findfilament.cmake} ./cmake/Findfilament.cmake
-    cp ${./Findliblzf.cmake} ./cmake/Findliblzf.cmake
-    addToSearchPath CMAKE_MODULE_PATH $PWD/cmake
+    for path in $extraCmakeFindModules ; do
+      # Strip the hash bit to get the basename
+      name="$(echo "$path" | sed 's|${builtins.storeDir}[^-]\+-||')"
+      echo "Installing $path to ./cmake/$name" >&2
+      cp "$path" ./cmake/"$name"
+    done
+    addToSearchPath CMAKE_MODULE_PATH "$PWD/cmake"
   '';
 
   cmakeBuildDir = "builddir"; # build/ is checked in git
@@ -81,6 +114,7 @@ stdenv.mkDerivation rec {
     cmake
     ispc
     nasm
+    pkg-config
   ];
 
   buildInputs = [
@@ -106,6 +140,7 @@ stdenv.mkDerivation rec {
     nanoflann
     qhull
     tbb
+    tinyobjloader
     vtk
     vulkan-headers
     vulkan-loader
@@ -133,6 +168,9 @@ stdenv.mkDerivation rec {
 
     # Doesn't seem to generate a `*Config.cmake` file
     (lib.cmakeFeature "filament_DIR" "${lib.getDev filament}/share/cmake")
+
+    # Should work without this but it doesn't
+    (lib.cmakeFeature "TinyGLTF_DIR" "${lib.getDev draco.tinygltf}/lib/cmake")
   ];
 
   meta = {
