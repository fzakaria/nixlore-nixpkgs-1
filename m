From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] portaudio: build with cmake
Date: Mon, 31 Mar 2025 19:24:01 +0000
Message-ID: <394989.patch.4a2144432b22@nixpkgs.nixlore.dev>
In-Reply-To: <394989@nixpkgs.nixlore.dev>
References: <394989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394989/commits/4a2144432b22c32dd8c8d378bda5c5953c07650e
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portaudio/package.nix | 34 +++++++--------------------
 1 file changed, 8 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/po/portaudio/package.nix b/pkgs/by-name/po/portaudio/package.nix
index 79fbe1e13dbc..e38da4029c5c 100644
--- a/pkgs/by-name/po/portaudio/package.nix
+++ b/pkgs/by-name/po/portaudio/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  cmake,
   fetchFromGitHub,
   alsa-lib,
   libjack2,
@@ -22,6 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
   nativeBuildInputs = [
+    cmake
     pkg-config
     which
   ];
@@ -31,35 +33,15 @@ stdenv.mkDerivation (finalAttrs: {
   # Enabling alsa causes linux-only sources to be built
   ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
 
-  configureFlags = [
-    "--disable-mac-universal"
-    "--enable-cxx"
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
   ];
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=nullability-inferred-on-nested-type -Wno-error=nullability-completeness-on-arrays -Wno-error=implicit-const-int-float-conversion";
-
-  # Disable parallel build as it fails as:
-  #   make: *** No rule to make target '../../../lib/libportaudio.la',
-  #     needed by 'libportaudiocpp.la'.  Stop.
-  # Next release should address it with
-  #     https://github.com/PortAudio/portaudio/commit/28d2781d9216115543aa3f0a0ffb7b4ee0fac551.patch
-  enableParallelBuilding = false;
-
-  postPatch = ''
-    # workaround for the configure script which expects an absolute path
-    export AR=$(which $AR)
-  '';
-
-  # not sure why, but all the headers seem to be installed by the make install
-  installPhase = ''
-    make install
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     # fixup .pc file to find alsa library
-    sed -i "s|-lasound|-L${alsa-lib.out}/lib -lasound|" "$out/lib/pkgconfig/"*.pc
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    cp include/pa_mac_core.h $out/include/pa_mac_core.h
+    sed -i "s|-lasound|-L${lib.getLib alsa-lib}/lib -lasound|" "$out/lib/pkgconfig/"*.pc
   '';
 
   meta = {
