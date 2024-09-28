From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] renderdoc: migrate to by-name
Date: Sat, 28 Sep 2024 02:56:48 +0000
Message-ID: <344995.patch.257ebd4d0bd6@nixpkgs.nixlore.dev>
In-Reply-To: <344995@nixpkgs.nixlore.dev>
References: <344995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344995/commits/257ebd4d0bd6354094e982548764dd16a4dcac78
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renderdoc/package.nix        | 100 +++++++++++++++++++
 pkgs/development/tools/renderdoc/default.nix | 100 -------------------
 pkgs/top-level/all-packages.nix              |   2 -
 3 files changed, 100 insertions(+), 102 deletions(-)
 create mode 100644 pkgs/by-name/re/renderdoc/package.nix
 delete mode 100644 pkgs/development/tools/renderdoc/default.nix

diff --git a/pkgs/by-name/re/renderdoc/package.nix b/pkgs/by-name/re/renderdoc/package.nix
new file mode 100644
index 000000000000..682fe81dc90c
--- /dev/null
+++ b/pkgs/by-name/re/renderdoc/package.nix
@@ -0,0 +1,100 @@
+{ lib
+, addDriverRunpath
+, autoconf
+, automake
+, bison
+, cmake
+, fetchFromGitHub
+, libglvnd
+, makeWrapper
+, nix-update-script
+, pcre
+, pkg-config
+, python311Packages
+, vulkan-loader
+, wayland
+, xorg
+, qt5
+, stdenv
+# Boolean flags
+, waylandSupport ? true
+}:
+
+let
+  inherit (qt5) qtbase qtsvg qtx11extras wrapQtAppsHook;
+
+  custom_swig = fetchFromGitHub {
+    owner = "baldurk";
+    repo = "swig";
+    rev = "renderdoc-modified-7";
+    sha256 = "15r2m5kcs0id64pa2fsw58qll3jyh71jzc04wy20pgsh2326zis6";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "renderdoc";
+  version = "1.34";
+
+  src = fetchFromGitHub {
+    owner = "baldurk";
+    repo = "renderdoc";
+    rev = "v${version}";
+    sha256 = "sha256-obRCILzMR7tCni0YoT3/oesTSADGI2sXqY3G6RS1h1o=";
+  };
+
+  buildInputs = [
+    qtbase qtsvg xorg.libpthreadstubs xorg.libXdmcp qtx11extras vulkan-loader
+  ] ++ (with python311Packages; [
+    python pyside2 pyside2-tools shiboken2
+  ])
+  ++ lib.optional waylandSupport wayland;
+
+  nativeBuildInputs = [ cmake makeWrapper pkg-config bison pcre automake autoconf addDriverRunpath wrapQtAppsHook ];
+
+  postUnpack = ''
+    cp -r ${custom_swig} swig
+    chmod -R +w swig
+    patchShebangs swig/autogen.sh
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeFeature "BUILD_VERSION_HASH" src.rev)
+    (lib.cmakeFeature "BUILD_VERSION_DIST_NAME" "NixOS")
+    (lib.cmakeFeature "BUILD_VERSION_DIST_VER" version)
+    (lib.cmakeFeature "BUILD_VERSION_DIST_CONTACT" "https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/graphics/renderdoc")
+    (lib.cmakeBool "BUILD_VERSION_STABLE" true)
+    (lib.cmakeBool "ENABLE_WAYLAND" waylandSupport)
+  ];
+
+  # TODO: define these in the above array via placeholders, once those are widely supported
+  preConfigure = ''
+    cmakeFlags+=" -DVULKAN_LAYER_FOLDER=$out/share/vulkan/implicit_layer.d/"
+    cmakeFlags+=" -DRENDERDOC_SWIG_PACKAGE=$PWD/../swig"
+  '';
+
+  dontWrapQtApps = true;
+  preFixup = ''
+    wrapQtApp $out/bin/qrenderdoc --suffix LD_LIBRARY_PATH : "$out/lib:${vulkan-loader}/lib:${libglvnd}/lib"
+    wrapProgram $out/bin/renderdoccmd --suffix LD_LIBRARY_PATH : "$out/lib:${vulkan-loader}/lib:${libglvnd}/lib"
+  '';
+
+  # The only documentation for this so far is in pkgs/build-support/add-opengl-runpath/setup-hook.sh
+  postFixup = ''
+    addDriverRunpath $out/lib/librenderdoc.so
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Single-frame graphics debugger";
+    homepage = "https://renderdoc.org/";
+    license = licenses.mit;
+    longDescription = ''
+      RenderDoc is a free MIT licensed stand-alone graphics debugger that
+      allows quick and easy single-frame capture and detailed introspection
+      of any application using Vulkan, D3D11, OpenGL or D3D12 across
+      Windows 7 - 10, Linux or Android.
+    '';
+    maintainers = [ ];
+    platforms = [ "i686-linux" "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/development/tools/renderdoc/default.nix b/pkgs/development/tools/renderdoc/default.nix
deleted file mode 100644
index 682fe81dc90c..000000000000
--- a/pkgs/development/tools/renderdoc/default.nix
+++ /dev/null
@@ -1,100 +0,0 @@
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
-}:
-
-let
-  inherit (qt5) qtbase qtsvg qtx11extras wrapQtAppsHook;
-
-  custom_swig = fetchFromGitHub {
-    owner = "baldurk";
-    repo = "swig";
-    rev = "renderdoc-modified-7";
-    sha256 = "15r2m5kcs0id64pa2fsw58qll3jyh71jzc04wy20pgsh2326zis6";
-  };
-in
-stdenv.mkDerivation rec {
-  pname = "renderdoc";
-  version = "1.34";
-
-  src = fetchFromGitHub {
-    owner = "baldurk";
-    repo = "renderdoc";
-    rev = "v${version}";
-    sha256 = "sha256-obRCILzMR7tCni0YoT3/oesTSADGI2sXqY3G6RS1h1o=";
-  };
-
-  buildInputs = [
-    qtbase qtsvg xorg.libpthreadstubs xorg.libXdmcp qtx11extras vulkan-loader
-  ] ++ (with python311Packages; [
-    python pyside2 pyside2-tools shiboken2
-  ])
-  ++ lib.optional waylandSupport wayland;
-
-  nativeBuildInputs = [ cmake makeWrapper pkg-config bison pcre automake autoconf addDriverRunpath wrapQtAppsHook ];
-
-  postUnpack = ''
-    cp -r ${custom_swig} swig
-    chmod -R +w swig
-    patchShebangs swig/autogen.sh
-  '';
-
-  cmakeFlags = [
-    (lib.cmakeFeature "BUILD_VERSION_HASH" src.rev)
-    (lib.cmakeFeature "BUILD_VERSION_DIST_NAME" "NixOS")
-    (lib.cmakeFeature "BUILD_VERSION_DIST_VER" version)
-    (lib.cmakeFeature "BUILD_VERSION_DIST_CONTACT" "https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/graphics/renderdoc")
-    (lib.cmakeBool "BUILD_VERSION_STABLE" true)
-    (lib.cmakeBool "ENABLE_WAYLAND" waylandSupport)
-  ];
-
-  # TODO: define these in the above array via placeholders, once those are widely supported
-  preConfigure = ''
-    cmakeFlags+=" -DVULKAN_LAYER_FOLDER=$out/share/vulkan/implicit_layer.d/"
-    cmakeFlags+=" -DRENDERDOC_SWIG_PACKAGE=$PWD/../swig"
-  '';
-
-  dontWrapQtApps = true;
-  preFixup = ''
-    wrapQtApp $out/bin/qrenderdoc --suffix LD_LIBRARY_PATH : "$out/lib:${vulkan-loader}/lib:${libglvnd}/lib"
-    wrapProgram $out/bin/renderdoccmd --suffix LD_LIBRARY_PATH : "$out/lib:${vulkan-loader}/lib:${libglvnd}/lib"
-  '';
-
-  # The only documentation for this so far is in pkgs/build-support/add-opengl-runpath/setup-hook.sh
-  postFixup = ''
-    addDriverRunpath $out/lib/librenderdoc.so
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    description = "Single-frame graphics debugger";
-    homepage = "https://renderdoc.org/";
-    license = licenses.mit;
-    longDescription = ''
-      RenderDoc is a free MIT licensed stand-alone graphics debugger that
-      allows quick and easy single-frame capture and detailed introspection
-      of any application using Vulkan, D3D11, OpenGL or D3D12 across
-      Windows 7 - 10, Linux or Android.
-    '';
-    maintainers = [ ];
-    platforms = [ "i686-linux" "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bc4da1418b30..a9dd366e208e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11875,8 +11875,6 @@ with pkgs;
 
   renameutils = callPackage ../tools/misc/renameutils { };
 
-  renderdoc = callPackage ../development/tools/renderdoc { };
-
   repgrep = callPackage ../tools/text/repgrep { };
 
   replace = callPackage ../tools/text/replace { };
