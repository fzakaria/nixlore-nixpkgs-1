From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] renderdoc: refactor
Date: Sat, 28 Sep 2024 02:56:49 +0000
Message-ID: <344995.patch.4e77373c08ee@nixpkgs.nixlore.dev>
In-Reply-To: <344995@nixpkgs.nixlore.dev>
References: <344995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344995/commits/4e77373c08eed2b6734e29bec656aa74a141b848
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- nixfmt-rfc-style
- finalAttrs
- strictDeps
  - and related changes
- cmakeFlagsArray instead of cmakeFlags
---
 pkgs/by-name/re/renderdoc/package.nix | 155 ++++++++++++++++----------
 1 file changed, 99 insertions(+), 56 deletions(-)

diff --git a/pkgs/by-name/re/renderdoc/package.nix b/pkgs/by-name/re/renderdoc/package.nix
index 682fe81dc90c..9f2fea85ff53 100644
--- a/pkgs/by-name/re/renderdoc/package.nix
+++ b/pkgs/by-name/re/renderdoc/package.nix
@@ -1,100 +1,143 @@
-{ lib
-, addDriverRunpath
-, autoconf
-, automake
-, bison
-, cmake
-, fetchFromGitHub
-, libglvnd
-, makeWrapper
-, nix-update-script
-, pcre
-, pkg-config
-, python311Packages
-, vulkan-loader
-, wayland
-, xorg
-, qt5
-, stdenv
-# Boolean flags
-, waylandSupport ? true
+{
+  lib,
+  addDriverRunpath,
+  autoconf,
+  automake,
+  bison,
+  cmake,
+  fetchFromGitHub,
+  libXdmcp,
+  libglvnd,
+  libpthreadstubs,
+  makeWrapper,
+  nix-update-script,
+  pcre,
+  pkg-config,
+  python311Packages,
+  qt5,
+  stdenv,
+  vulkan-loader,
+  wayland,
+  # Boolean flags
+  waylandSupport ? true,
 }:
 
 let
-  inherit (qt5) qtbase qtsvg qtx11extras wrapQtAppsHook;
-
   custom_swig = fetchFromGitHub {
     owner = "baldurk";
     repo = "swig";
     rev = "renderdoc-modified-7";
-    sha256 = "15r2m5kcs0id64pa2fsw58qll3jyh71jzc04wy20pgsh2326zis6";
+    hash = "sha256-RsdvxBBQvwuE5wSwL8OBXg5KMSpcO6EuMS0CzWapIpc=";
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "renderdoc";
   version = "1.34";
 
   src = fetchFromGitHub {
     owner = "baldurk";
     repo = "renderdoc";
-    rev = "v${version}";
-    sha256 = "sha256-obRCILzMR7tCni0YoT3/oesTSADGI2sXqY3G6RS1h1o=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-obRCILzMR7tCni0YoT3/oesTSADGI2sXqY3G6RS1h1o=";
   };
 
-  buildInputs = [
-    qtbase qtsvg xorg.libpthreadstubs xorg.libXdmcp qtx11extras vulkan-loader
-  ] ++ (with python311Packages; [
-    python pyside2 pyside2-tools shiboken2
-  ])
-  ++ lib.optional waylandSupport wayland;
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
 
-  nativeBuildInputs = [ cmake makeWrapper pkg-config bison pcre automake autoconf addDriverRunpath wrapQtAppsHook ];
+  buildInputs =
+    [
+      libXdmcp
+      libpthreadstubs
+      python311Packages.pyside2
+      python311Packages.pyside2-tools
+      python311Packages.shiboken2
+      qt5.qtbase
+      qt5.qtsvg
+      vulkan-loader
+    ]
+    ++ lib.optionals waylandSupport [
+      wayland
+    ];
 
-  postUnpack = ''
-    cp -r ${custom_swig} swig
-    chmod -R +w swig
-    patchShebangs swig/autogen.sh
-  '';
+  nativeBuildInputs = [
+    addDriverRunpath
+    autoconf
+    automake
+    bison
+    cmake
+    makeWrapper
+    pcre
+    pkg-config
+    python311Packages.python
+    qt5.qtx11extras
+    qt5.wrapQtAppsHook
+  ];
 
   cmakeFlags = [
-    (lib.cmakeFeature "BUILD_VERSION_HASH" src.rev)
+    (lib.cmakeFeature "BUILD_VERSION_HASH" finalAttrs.src.rev)
     (lib.cmakeFeature "BUILD_VERSION_DIST_NAME" "NixOS")
-    (lib.cmakeFeature "BUILD_VERSION_DIST_VER" version)
-    (lib.cmakeFeature "BUILD_VERSION_DIST_CONTACT" "https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/graphics/renderdoc")
+    (lib.cmakeFeature "BUILD_VERSION_DIST_VER" finalAttrs.version)
+    (lib.cmakeFeature "BUILD_VERSION_DIST_CONTACT" "https://github.com/NixOS/nixpkgs/")
     (lib.cmakeBool "BUILD_VERSION_STABLE" true)
     (lib.cmakeBool "ENABLE_WAYLAND" waylandSupport)
   ];
 
-  # TODO: define these in the above array via placeholders, once those are widely supported
-  preConfigure = ''
-    cmakeFlags+=" -DVULKAN_LAYER_FOLDER=$out/share/vulkan/implicit_layer.d/"
-    cmakeFlags+=" -DRENDERDOC_SWIG_PACKAGE=$PWD/../swig"
+  dontWrapQtApps = true;
+
+  strictDeps = true;
+
+  postUnpack = ''
+    cp -r ${custom_swig} swig
+    chmod -R +w swig
+    patchShebangs swig/autogen.sh
   '';
 
-  dontWrapQtApps = true;
-  preFixup = ''
-    wrapQtApp $out/bin/qrenderdoc --suffix LD_LIBRARY_PATH : "$out/lib:${vulkan-loader}/lib:${libglvnd}/lib"
-    wrapProgram $out/bin/renderdoccmd --suffix LD_LIBRARY_PATH : "$out/lib:${vulkan-loader}/lib:${libglvnd}/lib"
+  # TODO: define these in the above array via placeholders, once those are
+  # widely supported
+  preConfigure = ''
+    cmakeFlagsArray+=(
+      "-DRENDERDOC_SWIG_PACKAGE=$PWD/../swig"
+      "-DVULKAN_LAYER_FOLDER=$out/share/vulkan/implicit_layer.d/"
+     )
   '';
 
-  # The only documentation for this so far is in pkgs/build-support/add-opengl-runpath/setup-hook.sh
+  preFixup =
+    let
+      libPath = lib.makeLibraryPath [
+        libglvnd
+        vulkan-loader
+      ];
+    in
+    ''
+      wrapQtApp $out/bin/qrenderdoc \
+        --suffix LD_LIBRARY_PATH : "$out/lib:${libPath}"
+      wrapProgram $out/bin/renderdoccmd \
+        --suffix LD_LIBRARY_PATH : "$out/lib:${libPath}"
+    '';
+
+  # The only documentation for this so far is in the setup-hook.sh script from
+  # add-opengl-runpath
   postFixup = ''
     addDriverRunpath $out/lib/librenderdoc.so
   '';
 
   passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
-    description = "Single-frame graphics debugger";
+  meta = {
     homepage = "https://renderdoc.org/";
-    license = licenses.mit;
+    description = "Single-frame graphics debugger";
     longDescription = ''
       RenderDoc is a free MIT licensed stand-alone graphics debugger that
       allows quick and easy single-frame capture and detailed introspection
       of any application using Vulkan, D3D11, OpenGL or D3D12 across
       Windows 7 - 10, Linux or Android.
     '';
-    maintainers = [ ];
-    platforms = [ "i686-linux" "x86_64-linux" ];
+    license = lib.licenses.mit;
+    mainProgram = "renderdoccmd";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.intersectLists lib.platforms.linux (lib.platforms.x86_64 ++ lib.platforms.i686);
   };
-}
+})
