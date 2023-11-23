From: "Timothy DeHerrera" <tim@nrdxp.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libffado: don't build GUI mixer when used as lib
Date: Thu, 23 Nov 2023 17:32:35 +0000
Message-ID: <269467.patch.3cbfcf3ec441@nixpkgs.nixlore.dev>
In-Reply-To: <269467@nixpkgs.nixlore.dev>
References: <269467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269467/commits/3cbfcf3ec441eca2e1f4a5311e4cef1298c1915d
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pipewire/default.nix |  4 ++--
 pkgs/os-specific/linux/ffado/default.nix        | 17 ++++++++++++-----
 pkgs/top-level/all-packages.nix                 |  6 ++----
 3 files changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index 3876a5c892a0..dbac01103af2 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -69,7 +69,7 @@
 , libmysofa
 , tinycompress
 , ffadoSupport ? stdenv.buildPlatform.canExecute stdenv.hostPlatform
-, ffado
+, libffado
 , libselinux
 }:
 
@@ -148,7 +148,7 @@ let
     ++ lib.optional rocSupport roc-toolkit
     ++ lib.optionals x11Support [ libcanberra xorg.libX11 xorg.libXfixes ]
     ++ lib.optional mysofaSupport libmysofa
-    ++ lib.optional ffadoSupport ffado;
+    ++ lib.optional ffadoSupport libffado;
 
     # Valgrind binary is required for running one optional test.
     nativeCheckInputs = lib.optional withValgrind valgrind;
diff --git a/pkgs/os-specific/linux/ffado/default.nix b/pkgs/os-specific/linux/ffado/default.nix
index 3d44ad813a69..f4869689f0b8 100644
--- a/pkgs/os-specific/linux/ffado/default.nix
+++ b/pkgs/os-specific/linux/ffado/default.nix
@@ -5,7 +5,6 @@
 , desktop-file-utils
 , fetchurl
 , glibmm
-, kernel
 , libavc1394
 , libconfig
 , libiec61883
@@ -16,11 +15,13 @@
 , scons
 , which
 , wrapQtAppsHook
+, withMixer ? true
 }:
 
 let
-  inherit (python3.pkgs) pyqt5 dbus-python;
-  python = python3.withPackages (pkgs: with pkgs; [ pyqt5 dbus-python ]);
+  python = if withMixer
+           then python3.withPackages (p: with p; [ pyqt5 dbus-python ])
+           else python3;
 in
 mkDerivation rec {
   pname = "ffado";
@@ -49,7 +50,6 @@ mkDerivation rec {
     pkg-config
     which
     python
-    pyqt5
     wrapQtAppsHook
   ];
 
@@ -59,7 +59,7 @@ mkDerivation rec {
     "ENABLE_ALL=True"
     "BUILD_TESTS=True"
     "WILL_DEAL_WITH_XDG_MYSELF=True"
-    "BUILD_MIXER=True"
+    "BUILD_MIXER=${if withMixer then "True" else "False"}"
     "UDEVDIR=${placeholder "out"}/lib/udev/rules.d"
     "PYPKGDIR=${placeholder "out"}/${python3.sitePackages}"
     "BINDIR=${placeholder "bin"}/bin"
@@ -98,6 +98,13 @@ mkDerivation rec {
     wrapQtApp $bin/bin/ffado-mixer
   '';
 
+  doDist = true;
+
+  distPhase = ''
+    # don't propagate runtime deps to `dev`
+    rm -rf "$dev/nix-support"
+  '';
+
   meta = with lib; {
     homepage = "http://www.ffado.org";
     description = "FireWire audio drivers";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab7bbc90a709..24753545c2de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27850,10 +27850,8 @@ with pkgs;
 
   fatrace = callPackage ../os-specific/linux/fatrace { };
 
-  ffado = libsForQt5.callPackage ../os-specific/linux/ffado {
-    inherit (linuxPackages) kernel;
-  };
-  libffado = ffado;
+  ffado = libsForQt5.callPackage ../os-specific/linux/ffado { };
+  libffado = ffado.override { withMixer = false; };
 
   fbterm = callPackage ../os-specific/linux/fbterm { };
 
