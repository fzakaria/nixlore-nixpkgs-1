From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] treewide: enable `doPostInstall` for libusb1 packages that expose udev rules
Date: Wed, 21 May 2025 22:17:01 +0000
Message-ID: <409564.patch.65012b363e86@nixpkgs.nixlore.dev>
In-Reply-To: <409564@nixpkgs.nixlore.dev>
References: <409564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409564/commits/65012b363e86df989f2986700c52c45a90c205c7
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libusb1` propagates the `udevCheckHook`.
Packages which depend on `libusb1` and expose udev
rules should enable the `doPostInstall` flag.
---
 pkgs/applications/graphics/sane/backends/default.nix        | 2 ++
 pkgs/applications/misc/moolticute/default.nix               | 2 ++
 pkgs/applications/misc/openambit/default.nix                | 4 ++++
 pkgs/applications/radio/limesuite/default.nix               | 2 ++
 pkgs/applications/radio/qdmr/default.nix                    | 2 ++
 pkgs/applications/radio/rtl-sdr/default.nix                 | 2 ++
 pkgs/applications/science/electronics/dsview/default.nix    | 2 ++
 .../science/electronics/openhantek6022/default.nix          | 2 ++
 pkgs/by-name/ai/airspy/package.nix                          | 2 ++
 pkgs/by-name/cc/cc-tool/package.nix                         | 2 ++
 pkgs/by-name/cc/ccid/package.nix                            | 6 ++++++
 pkgs/by-name/cu/cutecapture/package.nix                     | 2 ++
 pkgs/by-name/dd/ddcutil/package.nix                         | 1 +
 pkgs/by-name/de/dediprog-sf100/package.nix                  | 1 +
 pkgs/by-name/dm/dmrconfig/package.nix                       | 1 +
 pkgs/by-name/do/dolphin-emu-primehack/package.nix           | 2 ++
 pkgs/by-name/do/dolphin-emu/package.nix                     | 2 ++
 pkgs/by-name/ec/ecpdap/package.nix                          | 2 ++
 pkgs/by-name/eg/eg25-manager/package.nix                    | 1 +
 pkgs/by-name/em/em100/package.nix                           | 2 ++
 pkgs/by-name/ep/epsonscan2/package.nix                      | 2 ++
 pkgs/by-name/fl/flashprog/package.nix                       | 2 ++
 pkgs/by-name/fl/flashrom/package.nix                        | 1 +
 pkgs/by-name/gp/gpsd/package.nix                            | 2 ++
 pkgs/by-name/ha/hackrf/package.nix                          | 2 ++
 pkgs/by-name/im/imsprog/package.nix                         | 2 ++
 pkgs/by-name/ip/ipad_charge/package.nix                     | 2 ++
 pkgs/by-name/ip/ipp-usb/package.nix                         | 2 ++
 pkgs/by-name/li/libbladeRF/package.nix                      | 2 ++
 pkgs/by-name/li/libedgetpu/package.nix                      | 2 ++
 pkgs/by-name/li/libftdi1/package.nix                        | 2 ++
 pkgs/by-name/li/libgphoto2/package.nix                      | 2 ++
 pkgs/by-name/li/libirecovery/package.nix                    | 2 ++
 pkgs/by-name/li/libjaylink/package.nix                      | 2 ++
 pkgs/by-name/li/libmtp/package.nix                          | 2 ++
 pkgs/by-name/li/libnitrokey/package.nix                     | 2 ++
 pkgs/by-name/li/libticables2/package.nix                    | 2 ++
 pkgs/by-name/li/libuldaq/package.nix                        | 2 ++
 pkgs/by-name/lm/lm4flash/package.nix                        | 2 ++
 pkgs/by-name/mi/minipro/package.nix                         | 2 ++
 pkgs/by-name/mo/mouse_m908/package.nix                      | 2 ++
 pkgs/by-name/nu/nut/package.nix                             | 2 ++
 pkgs/by-name/nx/nxpmicro-mfgtools/package.nix               | 2 ++
 pkgs/by-name/op/opencbm/package.nix                         | 2 ++
 pkgs/by-name/op/openocd/package.nix                         | 2 ++
 pkgs/by-name/op/openrgb/package.nix                         | 4 ++++
 pkgs/by-name/op/openterface-qt/package.nix                  | 2 ++
 pkgs/by-name/or/orbuculum/package.nix                       | 2 ++
 pkgs/by-name/rk/rkdeveloptool-pine64/package.nix            | 2 ++
 pkgs/by-name/rp/rpcs3/package.nix                           | 2 ++
 pkgs/by-name/rt/rtl_fm_streamer/package.nix                 | 2 ++
 pkgs/by-name/sc/sc-controller/package.nix                   | 4 ++++
 pkgs/by-name/st/stlink/package.nix                          | 2 ++
 pkgs/by-name/ti/tiscamera/package.nix                       | 2 ++
 pkgs/by-name/ub/ubertooth/package.nix                       | 2 ++
 pkgs/by-name/uh/uhd/package.nix                             | 2 ++
 pkgs/by-name/up/upower/package.nix                          | 1 +
 pkgs/by-name/us/usbmuxd/package.nix                         | 2 ++
 pkgs/by-name/us/usbmuxd2/package.nix                        | 2 ++
 pkgs/by-name/uu/uuu/package.nix                             | 2 ++
 pkgs/by-name/wc/wch-isp/package.nix                         | 2 ++
 pkgs/by-name/xf/xfel/package.nix                            | 2 ++
 pkgs/by-name/yu/yubikey-personalization/package.nix         | 2 ++
 pkgs/development/libraries/libiio/default.nix               | 2 ++
 pkgs/development/libraries/pipewire/default.nix             | 1 +
 .../libraries/science/astronomy/indilib/default.nix         | 3 +++
 .../libraries/science/astronomy/indilib/indi-3rdparty.nix   | 4 ++++
 pkgs/development/tools/libsigrok/default.nix                | 4 ++++
 pkgs/misc/drivers/utsushi/default.nix                       | 2 +-
 pkgs/tools/misc/heimdall/default.nix                        | 2 ++
 pkgs/tools/misc/qflipper/default.nix                        | 2 ++
 pkgs/tools/misc/system-config-printer/default.nix           | 1 +
 72 files changed, 150 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/sane/backends/default.nix b/pkgs/applications/graphics/sane/backends/default.nix
index 2777e107511a..1c821164ffc9 100644
--- a/pkgs/applications/graphics/sane/backends/default.nix
+++ b/pkgs/applications/graphics/sane/backends/default.nix
@@ -175,6 +175,8 @@ stdenv.mkDerivation rec {
   # https://github.com/NixOS/nixpkgs/issues/224569
   enableParallelInstalling = false;
 
+  doInstallCheck = true;
+
   passthru.tests = {
     inherit (nixosTests) sane;
   };
diff --git a/pkgs/applications/misc/moolticute/default.nix b/pkgs/applications/misc/moolticute/default.nix
index b8023272f60f..e6692affc065 100644
--- a/pkgs/applications/misc/moolticute/default.nix
+++ b/pkgs/applications/misc/moolticute/default.nix
@@ -37,6 +37,8 @@ mkDerivation rec {
     qtwebsockets
   ];
 
+  doInstallCheck = true;
+
   preConfigure = "mkdir -p build && cd build";
   qmakeFlags = [ "../Moolticute.pro" ];
 
diff --git a/pkgs/applications/misc/openambit/default.nix b/pkgs/applications/misc/openambit/default.nix
index 9f80b8ee3168..9dcc3dac7cbb 100644
--- a/pkgs/applications/misc/openambit/default.nix
+++ b/pkgs/applications/misc/openambit/default.nix
@@ -49,7 +49,11 @@ mkDerivation rec {
 
   doInstallCheck = true;
   installCheckPhase = ''
+    runHook preInstallCheck
+
     $out/bin/openambit --version
+
+    runHook postInstallCheck
   '';
 
   postInstall = ''
diff --git a/pkgs/applications/radio/limesuite/default.nix b/pkgs/applications/radio/limesuite/default.nix
index 40929d11910d..70fea61eff97 100644
--- a/pkgs/applications/radio/limesuite/default.nix
+++ b/pkgs/applications/radio/limesuite/default.nix
@@ -46,6 +46,8 @@ stdenv.mkDerivation rec {
       wxGTK32
     ];
 
+  doInstallCheck = true;
+
   postInstall = ''
     install -Dm444 -t $out/lib/udev/rules.d ../udev-rules/64-limesuite.rules
     install -Dm444 -t $out/share/limesuite bin/Release/lms7suite_mcu/*
diff --git a/pkgs/applications/radio/qdmr/default.nix b/pkgs/applications/radio/qdmr/default.nix
index 6e023899d639..510b1f102b34 100644
--- a/pkgs/applications/radio/qdmr/default.nix
+++ b/pkgs/applications/radio/qdmr/default.nix
@@ -62,6 +62,8 @@ stdenv.mkDerivation rec {
     cp ${src}/dist/99-qdmr.rules $out/etc/udev/rules.d/
   '';
 
+  doInstallCheck = true;
+
   meta = {
     description = "GUI application and command line tool for programming DMR radios";
     homepage = "https://dm3mat.darc.de/qdmr/";
diff --git a/pkgs/applications/radio/rtl-sdr/default.nix b/pkgs/applications/radio/rtl-sdr/default.nix
index 9697488a7b7d..e49832d1f1f7 100644
--- a/pkgs/applications/radio/rtl-sdr/default.nix
+++ b/pkgs/applications/radio/rtl-sdr/default.nix
@@ -28,6 +28,8 @@ let
         "-DWITH_RPC=ON"
       ];
 
+      doInstallCheck = true;
+
       postPatch = ''
         substituteInPlace CMakeLists.txt \
           --replace '/etc/udev/rules.d' "$out/etc/udev/rules.d" \
diff --git a/pkgs/applications/science/electronics/dsview/default.nix b/pkgs/applications/science/electronics/dsview/default.nix
index 44a1e07ced10..661bf9f3fc08 100644
--- a/pkgs/applications/science/electronics/dsview/default.nix
+++ b/pkgs/applications/science/electronics/dsview/default.nix
@@ -52,6 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ] ++ lib.optional stdenv.hostPlatform.isLinux qtwayland;
 
+  doInstallCheck = true;
+
   meta = {
     description = "GUI program for supporting various instruments from DreamSourceLab, including logic analyzer, oscilloscope, etc";
     mainProgram = "DSView";
diff --git a/pkgs/applications/science/electronics/openhantek6022/default.nix b/pkgs/applications/science/electronics/openhantek6022/default.nix
index 9aab0615d9fc..bf45edb15e8b 100644
--- a/pkgs/applications/science/electronics/openhantek6022/default.nix
+++ b/pkgs/applications/science/electronics/openhantek6022/default.nix
@@ -41,6 +41,8 @@ mkDerivation rec {
     sed -i 's#/usr/share#share#g' CMakeLists.txt
   '';
 
+  doInstallCheck = true;
+
   meta = with lib; {
     description = "Free software for Hantek and compatible (Voltcraft/Darkwire/Protek/Acetech) USB digital signal oscilloscopes";
     mainProgram = "OpenHantek";
diff --git a/pkgs/by-name/ai/airspy/package.nix b/pkgs/by-name/ai/airspy/package.nix
index c6f19b1a47bd..2209b21e3c27 100644
--- a/pkgs/by-name/ai/airspy/package.nix
+++ b/pkgs/by-name/ai/airspy/package.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation rec {
     cmake
     pkg-config
   ];
+
+  doInstallCheck = true;
   buildInputs = [ libusb1 ];
 
   cmakeFlags = lib.optionals stdenv.hostPlatform.isLinux [ "-DINSTALL_UDEV_RULES=ON" ];
diff --git a/pkgs/by-name/cc/cc-tool/package.nix b/pkgs/by-name/cc/cc-tool/package.nix
index ee09f80585a4..5691929654b4 100644
--- a/pkgs/by-name/cc/cc-tool/package.nix
+++ b/pkgs/by-name/cc/cc-tool/package.nix
@@ -33,6 +33,8 @@ stdenv.mkDerivation {
       --replace 'MODE="0666"' 'MODE="0660", GROUP="plugdev", TAG+="uaccess"'
   '';
 
+  doInstallCheck = true;
+
   postInstall = ''
     install -D udev/90-cc-debugger.rules $out/lib/udev/rules.d/90-cc-debugger.rules
   '';
diff --git a/pkgs/by-name/cc/ccid/package.nix b/pkgs/by-name/cc/ccid/package.nix
index 9f4f625ae237..f46499111ae3 100644
--- a/pkgs/by-name/cc/ccid/package.nix
+++ b/pkgs/by-name/cc/ccid/package.nix
@@ -53,6 +53,8 @@ stdenv.mkDerivation rec {
     zlib
   ];
 
+  doInstallCheck = true;
+
   postInstall = ''
     install -Dm 0444 -t $out/lib/udev/rules.d ../src/92_pcscd_ccid.rules
     substituteInPlace $out/lib/udev/rules.d/92_pcscd_ccid.rules \
@@ -68,11 +70,15 @@ stdenv.mkDerivation rec {
   };
 
   installCheckPhase = ''
+    runHook preInstallCheck
+
     [ -f $out/etc/reader.conf.d/libccidtwin ]
     [ -f $out/lib/udev/rules.d/92_pcscd_ccid.rules ]
     [ -f $out/pcsc/drivers/ifd-ccid.bundle/Contents/Info.plist ]
     [ -f $out/pcsc/drivers/ifd-ccid.bundle/Contents/Linux/libccid.so ]
     [ -f $out/pcsc/drivers/serial/libccidtwin.so ]
+
+    runHook preInstallCheck
   '';
 
   meta = with lib; {
diff --git a/pkgs/by-name/cu/cutecapture/package.nix b/pkgs/by-name/cu/cutecapture/package.nix
index 1c49e8c834d1..17b8a059a88b 100644
--- a/pkgs/by-name/cu/cutecapture/package.nix
+++ b/pkgs/by-name/cu/cutecapture/package.nix
@@ -34,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
     EOF
   '';
 
+  doInstallCheck = true;
+
   postInstall = ''
     install -Dm644 -t $out/lib/udev/rules.d 95-{3,}dscapture.rules
     install -Dm444 -t $out/share/applications Cute{3,}DSCapture.desktop
diff --git a/pkgs/by-name/dd/ddcutil/package.nix b/pkgs/by-name/dd/ddcutil/package.nix
index 12754468dea7..2f33d0f66a84 100644
--- a/pkgs/by-name/dd/ddcutil/package.nix
+++ b/pkgs/by-name/dd/ddcutil/package.nix
@@ -39,6 +39,7 @@ stdenv.mkDerivation rec {
   ];
 
   enableParallelBuilding = true;
+  doInstallCheck = true;
 
   meta = with lib; {
     homepage = "http://www.ddcutil.com/";
diff --git a/pkgs/by-name/de/dediprog-sf100/package.nix b/pkgs/by-name/de/dediprog-sf100/package.nix
index 48b6e67e0143..ea9abd8f5be2 100644
--- a/pkgs/by-name/de/dediprog-sf100/package.nix
+++ b/pkgs/by-name/de/dediprog-sf100/package.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ libusb1 ];
   nativeBuildInputs = [ pkg-config ];
 
+  doInstallCheck = true;
   udevRules = pkgs.writeText "dediprog.rules" ''
     ACTION=="add", SUBSYSTEM=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="dada", MODE="660", GROUP="plugdev"
   '';
diff --git a/pkgs/by-name/dm/dmrconfig/package.nix b/pkgs/by-name/dm/dmrconfig/package.nix
index 2821b9996c46..6cd3f95b3c7b 100644
--- a/pkgs/by-name/dm/dmrconfig/package.nix
+++ b/pkgs/by-name/dm/dmrconfig/package.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
     systemd
   ];
 
+  doInstallCheck = true;
   preConfigure = ''
     substituteInPlace Makefile \
       --replace /usr/local/bin/dmrconfig $out/bin/dmrconfig
diff --git a/pkgs/by-name/do/dolphin-emu-primehack/package.nix b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
index cddbe407e301..dc8764653dce 100644
--- a/pkgs/by-name/do/dolphin-emu-primehack/package.nix
+++ b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
@@ -142,6 +142,8 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail 'if(LIBUSB_FOUND AND NOT APPLE)' 'if(LIBUSB_FOUND)'
     '';
 
+  doInstallCheck = true;
+
   postInstall =
     ''
       mv $out/bin/dolphin-emu $out/bin/dolphin-emu-primehack
diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
index 79e343544514..add6ec45b66d 100644
--- a/pkgs/by-name/do/dolphin-emu/package.nix
+++ b/pkgs/by-name/do/dolphin-emu/package.nix
@@ -156,6 +156,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--set QT_QPA_PLATFORM xcb"
   ];
 
+  doInstallCheck = true;
+
   postInstall =
     lib.optionalString stdenv.hostPlatform.isLinux ''
       install -D $src/Data/51-usb-device.rules $out/etc/udev/rules.d/51-usb-device.rules
diff --git a/pkgs/by-name/ec/ecpdap/package.nix b/pkgs/by-name/ec/ecpdap/package.nix
index 7b594468a732..549762e32f4c 100644
--- a/pkgs/by-name/ec/ecpdap/package.nix
+++ b/pkgs/by-name/ec/ecpdap/package.nix
@@ -24,6 +24,8 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [ libusb1 ];
 
+  doInstallCheck = true;
+
   postInstall = ''
     mkdir -p $out/etc/udev/rules.d
     cp drivers/*.rules $out/etc/udev/rules.d
diff --git a/pkgs/by-name/eg/eg25-manager/package.nix b/pkgs/by-name/eg/eg25-manager/package.nix
index f76b07173fc9..a168ee59ceb4 100644
--- a/pkgs/by-name/eg/eg25-manager/package.nix
+++ b/pkgs/by-name/eg/eg25-manager/package.nix
@@ -51,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   strictDeps = true;
+  doInstallCheck = true;
 
   meta = {
     description = "Manager daemon for the Quectel EG25 mobile broadband modem found on the Pine64 PinePhone and PinePhone Pro";
diff --git a/pkgs/by-name/em/em100/package.nix b/pkgs/by-name/em/em100/package.nix
index c755b66869e4..866ff412a037 100644
--- a/pkgs/by-name/em/em100/package.nix
+++ b/pkgs/by-name/em/em100/package.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation {
     "makedpfw"
   ];
 
+  doInstallCheck = true;
+
   installPhase = ''
     runHook preInstall
     install -Dm755 em100 $out/bin/em100
diff --git a/pkgs/by-name/ep/epsonscan2/package.nix b/pkgs/by-name/ep/epsonscan2/package.nix
index 358012828acc..bf596d39b4b1 100644
--- a/pkgs/by-name/ep/epsonscan2/package.nix
+++ b/pkgs/by-name/ep/epsonscan2/package.nix
@@ -114,6 +114,8 @@ stdenv.mkDerivation {
       "-DNO_GUI=ON"
     ];
 
+  doInstallCheck = true;
+
   postInstall =
     ''
       # But when we put all the libraries in lib/${system}-gnu, then SANE can't find the
diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
index 29e01cf79b7c..e78025cea23f 100644
--- a/pkgs/by-name/fl/flashprog/package.nix
+++ b/pkgs/by-name/fl/flashprog/package.nix
@@ -58,6 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm644 ../util/50-flashprog.rules "$out/lib/udev/rules.d/50-flashprog.rules"
   '';
 
+  doInstallCheck = true;
+
   passthru.updateScript = gitUpdater {
     rev-prefix = "v";
     allowedVersions = "^[0-9\\.]+$";
diff --git a/pkgs/by-name/fl/flashrom/package.nix b/pkgs/by-name/fl/flashrom/package.nix
index 77ea39d34128..2994a67399da 100644
--- a/pkgs/by-name/fl/flashrom/package.nix
+++ b/pkgs/by-name/fl/flashrom/package.nix
@@ -63,6 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doCheck = !stdenv.hostPlatform.isDarwin;
+  doInstallCheck = true;
 
   postInstall = ''
     install -Dm644 $NIX_BUILD_TOP/$sourceRoot/util/flashrom_udev.rules $out/lib/udev/rules.d/flashrom.rules
diff --git a/pkgs/by-name/gp/gpsd/package.nix b/pkgs/by-name/gp/gpsd/package.nix
index 553f2780c448..abd9e8a59603 100644
--- a/pkgs/by-name/gp/gpsd/package.nix
+++ b/pkgs/by-name/gp/gpsd/package.nix
@@ -121,6 +121,8 @@ stdenv.mkDerivation rec {
     mkdir -p "$out/lib/udev/rules.d"
   '';
 
+  doInstallCheck = true;
+
   installTargets = [
     "install"
     "udev-install"
diff --git a/pkgs/by-name/ha/hackrf/package.nix b/pkgs/by-name/ha/hackrf/package.nix
index 999353e527bd..1bdd32f0afda 100644
--- a/pkgs/by-name/ha/hackrf/package.nix
+++ b/pkgs/by-name/ha/hackrf/package.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation rec {
     cd host
   '';
 
+  doInstallCheck = true;
+
   postPatch = ''
     substituteInPlace host/cmake/modules/FindFFTW.cmake \
       --replace "find_library (FFTW_LIBRARIES NAMES fftw3)" "find_library (FFTW_LIBRARIES NAMES fftw3f)"
diff --git a/pkgs/by-name/im/imsprog/package.nix b/pkgs/by-name/im/imsprog/package.nix
index 7c0fb436f311..c78a167c24de 100644
--- a/pkgs/by-name/im/imsprog/package.nix
+++ b/pkgs/by-name/im/imsprog/package.nix
@@ -60,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
       }"
   '';
 
+  doInstallCheck = true;
+
   meta = {
     changelog = "https://github.com/bigbigmdm/IMSProg/releases/tag/v${finalAttrs.version}";
     description = "A free I2C EEPROM programmer tool for CH341A device";
diff --git a/pkgs/by-name/ip/ipad_charge/package.nix b/pkgs/by-name/ip/ipad_charge/package.nix
index aeb4fc2ea222..4cd28169fbcd 100644
--- a/pkgs/by-name/ip/ipad_charge/package.nix
+++ b/pkgs/by-name/ip/ipad_charge/package.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libusb1 ];
 
+  doInstallCheck = true;
+
   postPatch = ''
     substituteInPlace Makefile \
       --replace " -o root -g root" "" \
diff --git a/pkgs/by-name/ip/ipp-usb/package.nix b/pkgs/by-name/ip/ipp-usb/package.nix
index 76fa581d83d0..c2350842ee2f 100644
--- a/pkgs/by-name/ip/ipp-usb/package.nix
+++ b/pkgs/by-name/ip/ipp-usb/package.nix
@@ -40,6 +40,8 @@ buildGoModule rec {
 
   vendorHash = null;
 
+  doInstallCheck = true;
+
   postInstall = ''
     # to accomodate the makefile
     cp $out/bin/ipp-usb .
diff --git a/pkgs/by-name/li/libbladeRF/package.nix b/pkgs/by-name/li/libbladeRF/package.nix
index ccf75f7e7aab..f09ab673cd87 100644
--- a/pkgs/by-name/li/libbladeRF/package.nix
+++ b/pkgs/by-name/li/libbladeRF/package.nix
@@ -54,6 +54,8 @@ stdenv.mkDerivation rec {
     sed -i 's/$(hostname)/hostname/' host/utilities/bladeRF-cli/src/cmd/doc/generate.bash
   '';
 
+  doInstallCheck = true;
+
   cmakeFlags =
     [
       "-DBUILD_DOCUMENTATION=ON"
diff --git a/pkgs/by-name/li/libedgetpu/package.nix b/pkgs/by-name/li/libedgetpu/package.nix
index 563e4d56dda1..86679e8bb7c5 100644
--- a/pkgs/by-name/li/libedgetpu/package.nix
+++ b/pkgs/by-name/li/libedgetpu/package.nix
@@ -61,6 +61,8 @@ stdenv.mkDerivation {
     flatbuffers_23_5_26
   ];
 
+  doInstallCheck = true;
+
   nativeBuildInputs = [ xxd ];
 
   NIX_CXXSTDLIB_COMPILE = "-std=c++17";
diff --git a/pkgs/by-name/li/libftdi1/package.nix b/pkgs/by-name/li/libftdi1/package.nix
index eda5731f57ba..c2c3613c9f7f 100644
--- a/pkgs/by-name/li/libftdi1/package.nix
+++ b/pkgs/by-name/li/libftdi1/package.nix
@@ -43,6 +43,8 @@ stdenv.mkDerivation {
 
   strictDeps = true;
 
+  doInstallCheck = true;
+
   nativeBuildInputs =
     [
       cmake
diff --git a/pkgs/by-name/li/libgphoto2/package.nix b/pkgs/by-name/li/libgphoto2/package.nix
index e3101400b22c..f2dcce8066fd 100644
--- a/pkgs/by-name/li/libgphoto2/package.nix
+++ b/pkgs/by-name/li/libgphoto2/package.nix
@@ -45,6 +45,8 @@ stdenv.mkDerivation rec {
     gd
   ];
 
+  doInstallCheck = true;
+
   # These are mentioned in the Requires line of libgphoto's pkg-config file.
   propagatedBuildInputs = [ libexif ];
 
diff --git a/pkgs/by-name/li/libirecovery/package.nix b/pkgs/by-name/li/libirecovery/package.nix
index f9be0ab0146b..3b34944a8221 100644
--- a/pkgs/by-name/li/libirecovery/package.nix
+++ b/pkgs/by-name/li/libirecovery/package.nix
@@ -36,6 +36,8 @@ stdenv.mkDerivation rec {
     libimobiledevice-glue
   ];
 
+  doInstallCheck = true;
+
   preAutoreconf = ''
     export RELEASE_VERSION=${version}
   '';
diff --git a/pkgs/by-name/li/libjaylink/package.nix b/pkgs/by-name/li/libjaylink/package.nix
index 8e343447441c..4976341c2700 100644
--- a/pkgs/by-name/li/libjaylink/package.nix
+++ b/pkgs/by-name/li/libjaylink/package.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ libusb1 ];
 
+  doInstallCheck = true;
+
   postPatch = ''
     substituteInPlace contrib/60-libjaylink.rules \
       --replace-fail 'GROUP="plugdev"' 'GROUP="jlink"'
diff --git a/pkgs/by-name/li/libmtp/package.nix b/pkgs/by-name/li/libmtp/package.nix
index dae6f4450e85..d3edc7c2cf41 100644
--- a/pkgs/by-name/li/libmtp/package.nix
+++ b/pkgs/by-name/li/libmtp/package.nix
@@ -58,6 +58,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  doInstallCheck = true;
+
   meta = with lib; {
     homepage = "https://github.com/libmtp/libmtp";
     description = "Implementation of Microsoft's Media Transfer Protocol";
diff --git a/pkgs/by-name/li/libnitrokey/package.nix b/pkgs/by-name/li/libnitrokey/package.nix
index 5b73a5963bb7..5b084bc64a69 100644
--- a/pkgs/by-name/li/libnitrokey/package.nix
+++ b/pkgs/by-name/li/libnitrokey/package.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [ hidapi ];
 
+  doInstallCheck = true;
+
   meta = with lib; {
     description = "Communicate with Nitrokey devices in a clean and easy manner";
     homepage = "https://github.com/Nitrokey/libnitrokey";
diff --git a/pkgs/by-name/li/libticables2/package.nix b/pkgs/by-name/li/libticables2/package.nix
index 162b8332c7f5..73919235a189 100644
--- a/pkgs/by-name/li/libticables2/package.nix
+++ b/pkgs/by-name/li/libticables2/package.nix
@@ -40,6 +40,8 @@ stdenv.mkDerivation rec {
     "--enable-libusb10"
   ];
 
+  doInstallCheck = true;
+
   postInstall = ''
     mkdir -p $out/etc/udev/rules.d
     cat > $out/etc/udev/rules.d/69-libsane.rules << EOF
diff --git a/pkgs/by-name/li/libuldaq/package.nix b/pkgs/by-name/li/libuldaq/package.nix
index cb5adc4c4560..a0736e822e5f 100644
--- a/pkgs/by-name/li/libuldaq/package.nix
+++ b/pkgs/by-name/li/libuldaq/package.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libusb1 ];
 
+  doInstallCheck = true;
+
   meta = with lib; {
     description = "Library to talk to uldaq devices";
     longDescription = ''
diff --git a/pkgs/by-name/lm/lm4flash/package.nix b/pkgs/by-name/lm/lm4flash/package.nix
index ca94fa67ff78..46bfbe2c3e41 100644
--- a/pkgs/by-name/lm/lm4flash/package.nix
+++ b/pkgs/by-name/lm/lm4flash/package.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation rec {
 
   installFlags = [ "PREFIX=$(out)" ];
 
+  doInstallCheck = true;
+
   postInstall = ''
     install -Dm644 "${stellaris-udev-rules}" "$out/etc/udev/rules.d/61.stellpad.rules"
   '';
diff --git a/pkgs/by-name/mi/minipro/package.nix b/pkgs/by-name/mi/minipro/package.nix
index b48a4033690f..da7a2774f83b 100644
--- a/pkgs/by-name/mi/minipro/package.nix
+++ b/pkgs/by-name/mi/minipro/package.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation rec {
     "CFLAGS=-O2"
   ];
 
+  doInstallCheck = true;
+
   meta = with lib; {
     homepage = "https://gitlab.com/DavidGriffith/minipro";
     description = "Open source program for controlling the MiniPRO TL866xx series of chip programmers";
diff --git a/pkgs/by-name/mo/mouse_m908/package.nix b/pkgs/by-name/mo/mouse_m908/package.nix
index 56e320c0ba04..8b0797f54114 100644
--- a/pkgs/by-name/mo/mouse_m908/package.nix
+++ b/pkgs/by-name/mo/mouse_m908/package.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ libusb1 ];
 
+  doInstallCheck = true;
+
   # Uses proper nix directories rather than the ones specified in the makefile
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/by-name/nu/nut/package.nix b/pkgs/by-name/nu/nut/package.nix
index 6f5e774b74a7..cbda0ad87a4a 100644
--- a/pkgs/by-name/nu/nut/package.nix
+++ b/pkgs/by-name/nu/nut/package.nix
@@ -72,6 +72,8 @@ stdenv.mkDerivation rec {
     makeWrapper
   ];
 
+  doInstallCheck = true;
+
   configureFlags = [
     "--with-all"
     "--with-ssl"
diff --git a/pkgs/by-name/nx/nxpmicro-mfgtools/package.nix b/pkgs/by-name/nx/nxpmicro-mfgtools/package.nix
index 17d14dce081c..2f1886881d44 100644
--- a/pkgs/by-name/nx/nxpmicro-mfgtools/package.nix
+++ b/pkgs/by-name/nx/nxpmicro-mfgtools/package.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation rec {
     zstd
   ];
 
+  doInstallCheck = true;
+
   preConfigure = "echo ${version} > .tarball-version";
 
   postInstall = ''
diff --git a/pkgs/by-name/op/opencbm/package.nix b/pkgs/by-name/op/opencbm/package.nix
index 88fc9aa8a15b..31986058429a 100644
--- a/pkgs/by-name/op/opencbm/package.nix
+++ b/pkgs/by-name/op/opencbm/package.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation rec {
     ncurses
   ];
 
+  doInstallCheck = true;
+
   meta = with lib; {
     description = "Kernel driver and development library to control serial CBM devices";
     longDescription = ''
diff --git a/pkgs/by-name/op/openocd/package.nix b/pkgs/by-name/op/openocd/package.nix
index 618b998eefcb..9ce9e0f79f64 100644
--- a/pkgs/by-name/op/openocd/package.nix
+++ b/pkgs/by-name/op/openocd/package.nix
@@ -61,6 +61,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  doInstallCheck = true;
+
   env.NIX_CFLAGS_COMPILE = toString (
     lib.optionals stdenv.cc.isGNU [
       "-Wno-error=cpp"
diff --git a/pkgs/by-name/op/openrgb/package.nix b/pkgs/by-name/op/openrgb/package.nix
index 1974573c5a33..06d4cea41ef2 100644
--- a/pkgs/by-name/op/openrgb/package.nix
+++ b/pkgs/by-name/op/openrgb/package.nix
@@ -52,7 +52,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
   installCheckPhase = ''
+    runHook preInstallCheck
+
     HOME=$TMPDIR $out/bin/openrgb --help > /dev/null
+
+    runHook postInstallCheck
   '';
 
   passthru.withPlugins =
diff --git a/pkgs/by-name/op/openterface-qt/package.nix b/pkgs/by-name/op/openterface-qt/package.nix
index 543c192aa972..6642e3597c01 100644
--- a/pkgs/by-name/op/openterface-qt/package.nix
+++ b/pkgs/by-name/op/openterface-qt/package.nix
@@ -56,6 +56,8 @@ stdenv.mkDerivation (final: {
     runHook postInstall
   '';
 
+  doInstallCheck = true;
+
   desktopItems = [
     (makeDesktopItem {
       name = "openterfaceQT";
diff --git a/pkgs/by-name/or/orbuculum/package.nix b/pkgs/by-name/or/orbuculum/package.nix
index 8b20e5e78edf..19dbc67986bc 100644
--- a/pkgs/by-name/or/orbuculum/package.nix
+++ b/pkgs/by-name/or/orbuculum/package.nix
@@ -40,6 +40,8 @@ stdenv.mkDerivation rec {
     SDL2
   ];
 
+  doInstallCheck = true;
+
   installFlags = [
     "INSTALL_ROOT=$(out)/"
   ];
diff --git a/pkgs/by-name/rk/rkdeveloptool-pine64/package.nix b/pkgs/by-name/rk/rkdeveloptool-pine64/package.nix
index b7328a63d90a..19cb218444fe 100644
--- a/pkgs/by-name/rk/rkdeveloptool-pine64/package.nix
+++ b/pkgs/by-name/rk/rkdeveloptool-pine64/package.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation {
 
   buildInputs = [ libusb1 ];
 
+  doInstallCheck = true;
+
   meta = {
     homepage = "https://gitlab.com/pine64-org/quartz-bsp/rkdeveloptool/";
     description = "Tool from Rockchip to communicate with Rockusb devices (pine64 fork)";
diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index 93166a211e2f..d45d14703673 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -142,6 +142,8 @@ stdenv.mkDerivation {
       qtwayland
     ];
 
+  doInstallCheck = true;
+
   preFixup = ''
     qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
diff --git a/pkgs/by-name/rt/rtl_fm_streamer/package.nix b/pkgs/by-name/rt/rtl_fm_streamer/package.nix
index d2505587201a..ff1857e6d2cf 100644
--- a/pkgs/by-name/rt/rtl_fm_streamer/package.nix
+++ b/pkgs/by-name/rt/rtl_fm_streamer/package.nix
@@ -41,6 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "INSTALL_UDEV_RULES" stdenv.hostPlatform.isLinux)
   ];
 
+  doInstallCheck = true;
+
   meta = {
     description = "Turns your Realtek RTL2832 based DVB dongle into a FM radio stereo receiver";
     homepage = "https://github.com/AlbrechtL/rtl_fm_streamer";
diff --git a/pkgs/by-name/sc/sc-controller/package.nix b/pkgs/by-name/sc/sc-controller/package.nix
index f8d220639991..54247f1569b3 100644
--- a/pkgs/by-name/sc/sc-controller/package.nix
+++ b/pkgs/by-name/sc/sc-controller/package.nix
@@ -14,6 +14,7 @@
   libXfixes,
   libusb1,
   udev,
+  udevCheckHook,
   gtk-layer-shell,
 }:
 
@@ -31,6 +32,7 @@ python3Packages.buildPythonApplication rec {
   nativeBuildInputs = [
     wrapGAppsHook3
     gobject-introspection
+    udevCheckHook
   ];
 
   buildInputs = [
@@ -89,6 +91,8 @@ python3Packages.buildPythonApplication rec {
     )
   '';
 
+  doInstallCheck = true;
+
   meta = {
     homepage = "https://github.com/C0rn3j/sc-controller";
     # donations: https://www.patreon.com/kozec
diff --git a/pkgs/by-name/st/stlink/package.nix b/pkgs/by-name/st/stlink/package.nix
index b88b06393fed..c9ae3cee563d 100644
--- a/pkgs/by-name/st/stlink/package.nix
+++ b/pkgs/by-name/st/stlink/package.nix
@@ -56,6 +56,8 @@ stdenv.mkDerivation rec {
       wrapGAppsHook3
     ];
 
+  doInstallCheck = true;
+
   cmakeFlags = [
     "-DSTLINK_MODPROBED_DIR=${placeholder "out"}/etc/modprobe.d"
     "-DSTLINK_UDEV_RULES_DIR=${placeholder "out"}/lib/udev/rules.d"
diff --git a/pkgs/by-name/ti/tiscamera/package.nix b/pkgs/by-name/ti/tiscamera/package.nix
index d3aacec4e45a..94f27080d7e9 100644
--- a/pkgs/by-name/ti/tiscamera/package.nix
+++ b/pkgs/by-name/ti/tiscamera/package.nix
@@ -129,6 +129,8 @@ stdenv.mkDerivation rec {
 
   dontWrapQtApps = true;
 
+  doInstallCheck = true;
+
   preFixup = ''
     gappsWrapperArgs+=("''${qtWrapperArgs[@]}")
   '';
diff --git a/pkgs/by-name/ub/ubertooth/package.nix b/pkgs/by-name/ub/ubertooth/package.nix
index ea8cd38a1d16..9663fa2812f9 100644
--- a/pkgs/by-name/ub/ubertooth/package.nix
+++ b/pkgs/by-name/ub/ubertooth/package.nix
@@ -41,6 +41,8 @@ stdenv.mkDerivation rec {
     "-DUDEV_RULES_GROUP=${udevGroup}"
   ];
 
+  doInstallCheck = true;
+
   meta = with lib; {
     description = "Open source wireless development platform suitable for Bluetooth experimentation";
     homepage = "https://github.com/greatscottgadgets/ubertooth";
diff --git a/pkgs/by-name/uh/uhd/package.nix b/pkgs/by-name/uh/uhd/package.nix
index 6ff0c16a3106..100df1c58579 100644
--- a/pkgs/by-name/uh/uhd/package.nix
+++ b/pkgs/by-name/uh/uhd/package.nix
@@ -178,6 +178,8 @@ stdenv.mkDerivation (finalAttrs: {
   # many tests fails on darwin, according to ofborg
   doCheck = !stdenv.hostPlatform.isDarwin;
 
+  doInstallCheck = true;
+
   # Build only the host software
   preConfigure = "cd host";
   patches = [
diff --git a/pkgs/by-name/up/upower/package.nix b/pkgs/by-name/up/upower/package.nix
index b0c0c09573d3..52d3d5795a1a 100644
--- a/pkgs/by-name/up/upower/package.nix
+++ b/pkgs/by-name/up/upower/package.nix
@@ -162,6 +162,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doCheck = true;
+  doInstallCheck = true;
 
   postPatch = ''
     patchShebangs src/linux/integration-test.py
diff --git a/pkgs/by-name/us/usbmuxd/package.nix b/pkgs/by-name/us/usbmuxd/package.nix
index bf0ac9051ef2..0ef091ded10f 100644
--- a/pkgs/by-name/us/usbmuxd/package.nix
+++ b/pkgs/by-name/us/usbmuxd/package.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation rec {
     "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
   ];
 
+  doInstallCheck = true;
+
   meta = with lib; {
     homepage = "https://github.com/libimobiledevice/usbmuxd";
     description = "Socket daemon to multiplex connections from and to iOS devices";
diff --git a/pkgs/by-name/us/usbmuxd2/package.nix b/pkgs/by-name/us/usbmuxd2/package.nix
index 788b54b58f7e..8bf55a74bfcd 100644
--- a/pkgs/by-name/us/usbmuxd2/package.nix
+++ b/pkgs/by-name/us/usbmuxd2/package.nix
@@ -72,6 +72,8 @@ clangStdenv.mkDerivation rec {
     libusb1
   ];
 
+  doInstallCheck = true;
+
   configureFlags = [
     "--with-udevrulesdir=${placeholder "out"}/lib/udev/rules.d"
     "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
diff --git a/pkgs/by-name/uu/uuu/package.nix b/pkgs/by-name/uu/uuu/package.nix
index 295063456c63..1d7ee0625f94 100644
--- a/pkgs/by-name/uu/uuu/package.nix
+++ b/pkgs/by-name/uu/uuu/package.nix
@@ -61,6 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
     cat <($out/bin/uuu -udev) > $out/lib/udev/rules.d/70-uuu.rules
   '';
 
+  doInstallCheck = true;
+
   meta = with lib; {
     description = "Freescale/NXP I.MX Chip image deploy tools";
     homepage = "https://github.com/nxp-imx/mfgtools";
diff --git a/pkgs/by-name/wc/wch-isp/package.nix b/pkgs/by-name/wc/wch-isp/package.nix
index afc68ea32573..09beba2b96f3 100644
--- a/pkgs/by-name/wc/wch-isp/package.nix
+++ b/pkgs/by-name/wc/wch-isp/package.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation rec {
     "install-rules"
   ];
 
+  doInstallCheck = true;
+
   meta = {
     description = "Firmware programmer for WCH microcontrollers over USB";
     mainProgram = "wch-isp";
diff --git a/pkgs/by-name/xf/xfel/package.nix b/pkgs/by-name/xf/xfel/package.nix
index c4fe659c96d2..cdd368dc2418 100644
--- a/pkgs/by-name/xf/xfel/package.nix
+++ b/pkgs/by-name/xf/xfel/package.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
     "PREFIX=/"
   ];
 
+  doInstallCheck = true;
+
   meta = {
     description = "Tooling for working with the FEL mode on Allwinner SoCs";
     homepage = "https://github.com/xboot/xfel";
diff --git a/pkgs/by-name/yu/yubikey-personalization/package.nix b/pkgs/by-name/yu/yubikey-personalization/package.nix
index 135279a27b0e..e7627b241c9a 100644
--- a/pkgs/by-name/yu/yubikey-personalization/package.nix
+++ b/pkgs/by-name/yu/yubikey-personalization/package.nix
@@ -48,6 +48,8 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  doInstallCheck = true;
+
   postInstall = ''
     # Don't use 70-yubikey.rules because it depends on ConsoleKit
     install -D -t $out/lib/udev/rules.d 69-yubikey.rules
diff --git a/pkgs/development/libraries/libiio/default.nix b/pkgs/development/libraries/libiio/default.nix
index c63778c9b9d6..582382b8a2a3 100644
--- a/pkgs/development/libraries/libiio/default.nix
+++ b/pkgs/development/libraries/libiio/default.nix
@@ -59,6 +59,8 @@ stdenv.mkDerivation rec {
     ++ lib.optional avahiSupport avahi
     ++ lib.optional stdenv.hostPlatform.isLinux libaio;
 
+  doInstallCheck = true;
+
   cmakeFlags =
     [
       "-DUDEV_RULES_INSTALL_DIR=${placeholder "out"}/lib/udev/rules.d"
diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index 97d05c5ab0fa..ac6e27088d88 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -244,6 +244,7 @@ stdenv.mkDerivation (finalAttrs: {
   FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ ]; };
 
   doCheck = true;
+  doInstallCheck = true;
 
   postUnpack = ''
     patchShebangs ${finalAttrs.src.name}/doc/*.py
diff --git a/pkgs/development/libraries/science/astronomy/indilib/default.nix b/pkgs/development/libraries/science/astronomy/indilib/default.nix
index 8a4ca2f65cde..0bd95a563934 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/default.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/default.nix
@@ -16,6 +16,7 @@
   gsl,
   fftw,
   gtest,
+  udevCheckHook,
   indi-full,
 }:
 
@@ -32,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    udevCheckHook
   ];
 
   buildInputs = [
@@ -60,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
   checkInputs = [ gtest ];
 
   doCheck = true;
+  doInstallCheck = true;
 
   # Socket address collisions between tests
   enableParallelChecking = false;
diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
index eb1673875ddb..d924ae431d78 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
@@ -37,6 +37,7 @@
   limesuite,
   pkg-config,
   zeromq,
+  udevCheckHook,
 }:
 
 let
@@ -86,6 +87,7 @@ let
           cmake
           ninja
           pkg-config
+          udevCheckHook
         ] ++ nativeBuildInputs;
 
         checkInputs = [ gtest ];
@@ -103,6 +105,8 @@ let
           ${postInstall}
         '';
 
+        doInstallCheck = true;
+
         meta =
           with lib;
           {
diff --git a/pkgs/development/tools/libsigrok/default.nix b/pkgs/development/tools/libsigrok/default.nix
index fa291ee2a13e..691d4f60ca27 100644
--- a/pkgs/development/tools/libsigrok/default.nix
+++ b/pkgs/development/tools/libsigrok/default.nix
@@ -65,10 +65,14 @@ stdenv.mkDerivation {
 
   doInstallCheck = true;
   installCheckPhase = ''
+    runHook preInstallCheck
+
     # assert that c++ bindings are included
     # note that this is only true for modern (>0.5) versions; the 0.3 series does not have these
     [[ -f $out/include/libsigrokcxx/libsigrokcxx.hpp ]] \
       || { echo 'C++ bindings were not generated; check configure output'; false; }
+
+    runHook postInstallCheck
   '';
 
   meta = with lib; {
diff --git a/pkgs/misc/drivers/utsushi/default.nix b/pkgs/misc/drivers/utsushi/default.nix
index 436319b6b6e9..e826fa31fb7a 100644
--- a/pkgs/misc/drivers/utsushi/default.nix
+++ b/pkgs/misc/drivers/utsushi/default.nix
@@ -112,7 +112,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  doInstallCheck = false;
+  doInstallCheck = true;
 
   postInstall = lib.optionalString withNetworkScan ''
     ln -s ${utsushi-networkscan}/libexec/utsushi/networkscan $out/libexec/utsushi
diff --git a/pkgs/tools/misc/heimdall/default.nix b/pkgs/tools/misc/heimdall/default.nix
index 90af4652dad1..546652aa0916 100644
--- a/pkgs/tools/misc/heimdall/default.nix
+++ b/pkgs/tools/misc/heimdall/default.nix
@@ -41,6 +41,8 @@ mkDerivation rec {
       substituteInPlace libpit/CMakeLists.txt --replace "-std=gnu++11" ""
     '';
 
+  doInstallCheck = true;
+
   installPhase =
     lib.optionalString (stdenv.hostPlatform.isDarwin && enableGUI) ''
       mkdir -p $out/Applications
diff --git a/pkgs/tools/misc/qflipper/default.nix b/pkgs/tools/misc/qflipper/default.nix
index b8e971e767e7..e1528ddfb915 100644
--- a/pkgs/tools/misc/qflipper/default.nix
+++ b/pkgs/tools/misc/qflipper/default.nix
@@ -95,6 +95,8 @@ mkDerivation {
     cp installer-assets/udev/42-flipperzero.rules $out/etc/udev/rules.d/
   '';
 
+  doInstallCheck = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
diff --git a/pkgs/tools/misc/system-config-printer/default.nix b/pkgs/tools/misc/system-config-printer/default.nix
index aa1d78d7658d..5bb9af4aafb3 100644
--- a/pkgs/tools/misc/system-config-printer/default.nix
+++ b/pkgs/tools/misc/system-config-printer/default.nix
@@ -119,6 +119,7 @@ stdenv.mkDerivation rec {
   ];
 
   doCheck = true;
+  doInstallCheck = true;
 
   postInstall = ''
     buildPythonPath "$out $pythonPath"
