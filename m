From: "materus" <materus@podkos.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] obs-studio: 29.1.3 -> 30.0
Date: Tue, 21 Nov 2023 17:56:14 +0000
Message-ID: <269008.patch.9fbabfcae586@nixpkgs.nixlore.dev>
In-Reply-To: <269008@nixpkgs.nixlore.dev>
References: <269008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269008/commits/9fbabfcae5866097cf68ead41258794d19e74822
X-GitHub-Login: materusPL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/video/obs-studio/default.nix | 14 +++---
 pkgs/applications/video/obs-studio/onevpl.nix | 44 +++++++++++++++++++
 .../video/obs-studio/qrcodegencpp.nix         | 27 ++++++++++++
 3 files changed, 80 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/applications/video/obs-studio/onevpl.nix
 create mode 100644 pkgs/applications/video/obs-studio/qrcodegencpp.nix

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index fee8325bf6d5..12566f67332a 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -1,4 +1,5 @@
 { config
+, pkgs
 , lib
 , stdenv
 , fetchFromGitHub
@@ -46,6 +47,7 @@
 , nlohmann_json
 , websocketpp
 , asio
+, libdatachannel
 , decklinkSupport ? false
 , blackmagic-desktop-video
 }:
@@ -56,13 +58,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "obs-studio";
-  version = "29.1.3";
+  version = "30.0.0";
 
   src = fetchFromGitHub {
     owner = "obsproject";
     repo = "obs-studio";
     rev = version;
-    sha256 = "sha256-D0DPueMtopwz5rLgM8QcPT7DgTKcJKQHnst69EY9V6Q=";
+    sha256 = "sha256-ce2qYtR+L8afT5qSoItltEbLtuPZQtWyS6PiN+UwATc=";
     fetchSubmodules = true;
   };
 
@@ -80,7 +82,6 @@ stdenv.mkDerivation rec {
     wrapQtAppsHook
   ]
   ++ optional scriptingSupport swig4;
-
   buildInputs = [
     curl
     fdk_aac
@@ -108,6 +109,9 @@ stdenv.mkDerivation rec {
     nlohmann_json
     websocketpp
     asio
+    libdatachannel
+    (pkgs.callPackage ./qrcodegencpp.nix {})
+    (pkgs.callPackage ./onevpl.nix {})
   ]
   ++ optionals scriptingSupport [ luajit python3 ]
   ++ optional alsaSupport alsa-lib
@@ -146,7 +150,7 @@ stdenv.mkDerivation rec {
     ];
   in ''
     # Remove libcef before patchelf, otherwise it will fail
-    rm $out/lib/obs-plugins/libcef.so
+    rm $out/lib/obs-plugins/libcef.so 
 
     qtWrapperArgs+=(
       --prefix LD_LIBRARY_PATH : "$out/lib:${lib.makeLibraryPath wrapperLibraries}"
@@ -159,7 +163,7 @@ stdenv.mkDerivation rec {
     addOpenGLRunpath $out/lib/obs-plugins/*.so
 
     # Link libcef again after patchelfing other libs
-    ln -s ${libcef}/lib/libcef.so $out/lib/obs-plugins/libcef.so
+    ln -s ${libcef}/lib/* $out/lib/obs-plugins/
   '';
 
   meta = with lib; {
diff --git a/pkgs/applications/video/obs-studio/onevpl.nix b/pkgs/applications/video/obs-studio/onevpl.nix
new file mode 100644
index 000000000000..5f81c8f5fb77
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/onevpl.nix
@@ -0,0 +1,44 @@
+{ stdenv
+, fetchFromGitHub
+, wayland
+, wayland-protocols
+, xorg
+, libva
+, libdrm
+, cmake
+, pkg-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "onevpl";
+  version = "v2023.3.1";
+
+  src = fetchFromGitHub {
+    owner = "oneapi-src";
+    repo = "oneVPL";
+    rev = version;
+    hash = "sha256-kFW5n3uGTS+7ATKAuVff5fK3LwEKdCQVgGElgypmrG4=";
+  };
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs = [
+    wayland
+    wayland-protocols
+    xorg.libxcb
+    xorg.libX11
+    xorg.libpciaccess
+    libva
+    libdrm
+  ];
+  cmakeFlags = [
+      "-DCMAKE_BUILD_TYPE=Release"
+      "-DCMAKE_INSTALL_LIBDIR=lib"
+      "-DENABLE_DRI3=ON"
+      "-DENABLE_DRM=ON"
+      "-DENABLE_VA=ON"
+      "-DENABLE_WAYLAND=ON"
+      "-DENABLE_X11=ON"
+  ];
+}
diff --git a/pkgs/applications/video/obs-studio/qrcodegencpp.nix b/pkgs/applications/video/obs-studio/qrcodegencpp.nix
new file mode 100644
index 000000000000..9e64e2e38840
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/qrcodegencpp.nix
@@ -0,0 +1,27 @@
+{ lib
+, stdenv
+, qrcodegen
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qrcodegencpp";
+  version = qrcodegen.version;
+
+  src = qrcodegen.src;
+
+  sourceRoot = "${finalAttrs.src.name}/cpp";
+
+  nativeBuildInputs = lib.optionals stdenv.cc.isClang [
+    stdenv.cc.cc.libllvm.out
+  ];
+
+  makeFlags = lib.optionals stdenv.cc.isClang [ "AR=llvm-ar" ];
+  installPhase = ''
+    runHook preInstall
+
+    install -Dt $out/lib/ libqrcodegencpp.a
+    install -Dt $out/include/qrcodegen/ qrcodegen.hpp
+
+    runHook postInstall
+  '';
+})
