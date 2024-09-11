From: "Mica Semrick" <mica@silentumbrella.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darktable: move to packages by-name
Date: Wed, 11 Sep 2024 04:17:40 +0000
Message-ID: <341144.patch.da07910d1ba4@nixpkgs.nixlore.dev>
In-Reply-To: <341144@nixpkgs.nixlore.dev>
References: <341144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341144/commits/da07910d1ba4c18d4eb8f8409a875b8c224a5603
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/darktable/default.nix            | 150 ------------------
 pkgs/by-name/da/darktable/package.nix         | 150 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +-
 3 files changed, 151 insertions(+), 151 deletions(-)
 delete mode 100644 pkgs/applications/graphics/darktable/default.nix
 create mode 100644 pkgs/by-name/da/darktable/package.nix

diff --git a/pkgs/applications/graphics/darktable/default.nix b/pkgs/applications/graphics/darktable/default.nix
deleted file mode 100644
index 0d19158f4476..000000000000
--- a/pkgs/applications/graphics/darktable/default.nix
+++ /dev/null
@@ -1,150 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, libsoup
-, graphicsmagick
-, json-glib
-, wrapGAppsHook3
-, cairo
-, cmake
-, ninja
-, curl
-, perl
-, desktop-file-utils
-, exiv2
-, glib
-, glib-networking
-, ilmbase
-, gtk3
-, intltool
-, lcms2
-, lensfun
-, libX11
-, libexif
-, libgphoto2
-, libjpeg
-, libpng
-, librsvg
-, libtiff
-, libjxl
-, openexr_3
-, osm-gps-map
-, pkg-config
-, sqlite
-, libxslt
-, openjpeg
-, pugixml
-, colord
-, colord-gtk
-, libwebp
-, libsecret
-, adwaita-icon-theme
-, SDL2
-, ocl-icd
-, pcre
-, gtk-mac-integration
-, isocodes
-, llvmPackages
-, gmic
-, libavif
-, icu
-, jasper
-, libheif
-, libaom
-, portmidi
-, lua
-}:
-
-stdenv.mkDerivation rec {
-  version = "4.8.1";
-  pname = "darktable";
-
-  src = fetchurl {
-    url = "https://github.com/darktable-org/darktable/releases/download/release-${version}/darktable-${version}.tar.xz";
-    sha256 = "sha256-kBsOLK7Tb7hhn99MYO37jTETS5R9MFS1xm/VXDivWZE=";
-  };
-
-  nativeBuildInputs = [ cmake ninja llvmPackages.llvm pkg-config intltool perl desktop-file-utils wrapGAppsHook3 ];
-
-  buildInputs = [
-    cairo
-    curl
-    exiv2
-    glib
-    glib-networking
-    gtk3
-    ilmbase
-    lcms2
-    lensfun
-    libexif
-    libgphoto2
-    libjpeg
-    libpng
-    librsvg
-    libtiff
-    libjxl
-    openexr_3
-    sqlite
-    libxslt
-    libsoup
-    graphicsmagick
-    json-glib
-    openjpeg
-    pugixml
-    libwebp
-    libsecret
-    SDL2
-    adwaita-icon-theme
-    osm-gps-map
-    pcre
-    isocodes
-    gmic
-    libavif
-    icu
-    jasper
-    libheif
-    libaom
-    portmidi
-    lua
-  ] ++ lib.optionals stdenv.isLinux [
-    colord
-    colord-gtk
-    libX11
-    ocl-icd
-  ] ++ lib.optional stdenv.isDarwin gtk-mac-integration
-  ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
-
-  cmakeFlags = [
-    "-DBUILD_USERMANUAL=False"
-  ] ++ lib.optionals stdenv.isDarwin [
-    "-DUSE_COLORD=OFF"
-    "-DUSE_KWALLET=OFF"
-  ];
-
-  # darktable changed its rpath handling in commit
-  # 83c70b876af6484506901e6b381304ae0d073d3c and as a result the
-  # binaries can't find libdarktable.so, so change LD_LIBRARY_PATH in
-  # the wrappers:
-  preFixup =
-    let
-      libPathEnvVar = if stdenv.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
-      libPathPrefix = "$out/lib/darktable" + lib.optionalString stdenv.isLinux ":${ocl-icd}/lib";
-    in
-    ''
-      for f in $out/share/darktable/kernels/*.cl; do
-        sed -r "s|#include \"(.*)\"|#include \"$out/share/darktable/kernels/\1\"|g" -i "$f"
-      done
-
-      gappsWrapperArgs+=(
-        --prefix ${libPathEnvVar} ":" "${libPathPrefix}"
-      )
-    '';
-
-  meta = with lib; {
-    description = "Virtual lighttable and darkroom for photographers";
-    homepage = "https://www.darktable.org";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ flosse mrVanDalo paperdigits freyacodes ];
-  };
-}
diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
new file mode 100644
index 000000000000..0d19158f4476
--- /dev/null
+++ b/pkgs/by-name/da/darktable/package.nix
@@ -0,0 +1,150 @@
+{ lib
+, stdenv
+, fetchurl
+, libsoup
+, graphicsmagick
+, json-glib
+, wrapGAppsHook3
+, cairo
+, cmake
+, ninja
+, curl
+, perl
+, desktop-file-utils
+, exiv2
+, glib
+, glib-networking
+, ilmbase
+, gtk3
+, intltool
+, lcms2
+, lensfun
+, libX11
+, libexif
+, libgphoto2
+, libjpeg
+, libpng
+, librsvg
+, libtiff
+, libjxl
+, openexr_3
+, osm-gps-map
+, pkg-config
+, sqlite
+, libxslt
+, openjpeg
+, pugixml
+, colord
+, colord-gtk
+, libwebp
+, libsecret
+, adwaita-icon-theme
+, SDL2
+, ocl-icd
+, pcre
+, gtk-mac-integration
+, isocodes
+, llvmPackages
+, gmic
+, libavif
+, icu
+, jasper
+, libheif
+, libaom
+, portmidi
+, lua
+}:
+
+stdenv.mkDerivation rec {
+  version = "4.8.1";
+  pname = "darktable";
+
+  src = fetchurl {
+    url = "https://github.com/darktable-org/darktable/releases/download/release-${version}/darktable-${version}.tar.xz";
+    sha256 = "sha256-kBsOLK7Tb7hhn99MYO37jTETS5R9MFS1xm/VXDivWZE=";
+  };
+
+  nativeBuildInputs = [ cmake ninja llvmPackages.llvm pkg-config intltool perl desktop-file-utils wrapGAppsHook3 ];
+
+  buildInputs = [
+    cairo
+    curl
+    exiv2
+    glib
+    glib-networking
+    gtk3
+    ilmbase
+    lcms2
+    lensfun
+    libexif
+    libgphoto2
+    libjpeg
+    libpng
+    librsvg
+    libtiff
+    libjxl
+    openexr_3
+    sqlite
+    libxslt
+    libsoup
+    graphicsmagick
+    json-glib
+    openjpeg
+    pugixml
+    libwebp
+    libsecret
+    SDL2
+    adwaita-icon-theme
+    osm-gps-map
+    pcre
+    isocodes
+    gmic
+    libavif
+    icu
+    jasper
+    libheif
+    libaom
+    portmidi
+    lua
+  ] ++ lib.optionals stdenv.isLinux [
+    colord
+    colord-gtk
+    libX11
+    ocl-icd
+  ] ++ lib.optional stdenv.isDarwin gtk-mac-integration
+  ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
+
+  cmakeFlags = [
+    "-DBUILD_USERMANUAL=False"
+  ] ++ lib.optionals stdenv.isDarwin [
+    "-DUSE_COLORD=OFF"
+    "-DUSE_KWALLET=OFF"
+  ];
+
+  # darktable changed its rpath handling in commit
+  # 83c70b876af6484506901e6b381304ae0d073d3c and as a result the
+  # binaries can't find libdarktable.so, so change LD_LIBRARY_PATH in
+  # the wrappers:
+  preFixup =
+    let
+      libPathEnvVar = if stdenv.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
+      libPathPrefix = "$out/lib/darktable" + lib.optionalString stdenv.isLinux ":${ocl-icd}/lib";
+    in
+    ''
+      for f in $out/share/darktable/kernels/*.cl; do
+        sed -r "s|#include \"(.*)\"|#include \"$out/share/darktable/kernels/\1\"|g" -i "$f"
+      done
+
+      gappsWrapperArgs+=(
+        --prefix ${libPathEnvVar} ":" "${libPathPrefix}"
+      )
+    '';
+
+  meta = with lib; {
+    description = "Virtual lighttable and darkroom for photographers";
+    homepage = "https://www.darktable.org";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [ flosse mrVanDalo paperdigits freyacodes ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a6bbd69898f5..00d656b1d663 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29289,7 +29289,7 @@ with pkgs;
 
   darkman = callPackage ../applications/misc/darkman { };
 
-  darktable = callPackage ../applications/graphics/darktable {
+  darktable = callPackage ../by-name/da/darktable/package.nix {
     lua = lua5_4;
     pugixml = pugixml.override { shared = true; };
     stdenv = if stdenv.isDarwin && stdenv.isx86_64 then overrideSDK llvmPackages_18.stdenv { darwinMinVersion = "10.14"; darwinSdkVersion = "11.0"; } else stdenv;
