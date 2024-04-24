From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] indi-full: refactor 3rdparty drivers
Date: Wed, 24 Apr 2024 22:47:44 +0000
Message-ID: <306650.patch.d2367c3f7e85@nixpkgs.nixlore.dev>
In-Reply-To: <306650@nixpkgs.nixlore.dev>
References: <306650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306650/commits/d2367c3f7e85566f6cd5c7dab111d042191f9f64
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This splits the 3rdparty drivers into seperate
packages as recommended by upstream. This also
allows to build a indi-full equivalent with only
the needed drivers. Also add indi-full-nonfree
with all the nonfree drivers. And remove them
from indi-full.
---
 .../manual/release-notes/rl-2411.section.md   |    4 +
 pkgs/by-name/in/indi-full-nonfree/package.nix |   15 +
 pkgs/by-name/in/indi-full/package.nix         |   23 +
 pkgs/by-name/in/indi-with-drivers/package.nix |   24 +
 .../science/astronomy/indilib/default.nix     |    2 +-
 .../astronomy/indilib/indi-3rdparty.nix       | 1145 +++++++++++++++--
 .../astronomy/indilib/indi-firmware.nix       |   82 --
 .../science/astronomy/indilib/indi-full.nix   |   29 -
 .../astronomy/indilib/indi-with-drivers.nix   |   18 -
 pkgs/top-level/all-packages.nix               |    2 +-
 10 files changed, 1126 insertions(+), 218 deletions(-)
 create mode 100644 pkgs/by-name/in/indi-full-nonfree/package.nix
 create mode 100644 pkgs/by-name/in/indi-full/package.nix
 create mode 100644 pkgs/by-name/in/indi-with-drivers/package.nix
 delete mode 100644 pkgs/development/libraries/science/astronomy/indilib/indi-firmware.nix
 delete mode 100644 pkgs/development/libraries/science/astronomy/indilib/indi-full.nix
 delete mode 100644 pkgs/development/libraries/science/astronomy/indilib/indi-with-drivers.nix

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 972e13852eca..acb9433ed3c2 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -288,6 +288,10 @@
 
 - `programs.vim.defaultEditor` now only works if `programs.vim.enable` is enabled.
 
+- The `indi-full` package no longer contains non-free drivers.
+  To get the old collection of drivers use `indi-full-nonfree` or create your own collection of drivers by overriding indi-with-drivers.
+  E.g.: `pkgs.indi-with-drivers.override {extraDrivers = with pkgs.indi-3rdparty; [indi-gphoto];}`
+
 - `/share/vim-plugins` now only gets linked if `programs.vim.enable` is enabled
 
 - The `tracy` package no longer works on X11, since it's moved to Wayland
diff --git a/pkgs/by-name/in/indi-full-nonfree/package.nix b/pkgs/by-name/in/indi-full-nonfree/package.nix
new file mode 100644
index 000000000000..899afb4e4305
--- /dev/null
+++ b/pkgs/by-name/in/indi-full-nonfree/package.nix
@@ -0,0 +1,15 @@
+{
+  lib,
+  stdenv,
+  indi-3rdparty,
+  indilib,
+  indi-with-drivers,
+}:
+
+indi-with-drivers.override {
+  pname = "indi-full-nonfree";
+  inherit (indilib) version;
+  extraDrivers = builtins.filter (attrs: lib.meta.availableOn stdenv.hostPlatform attrs) (
+    builtins.attrValues indi-3rdparty
+  );
+}
diff --git a/pkgs/by-name/in/indi-full/package.nix b/pkgs/by-name/in/indi-full/package.nix
new file mode 100644
index 000000000000..44493f9e5d34
--- /dev/null
+++ b/pkgs/by-name/in/indi-full/package.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  stdenv,
+  indi-3rdparty,
+  indi-with-drivers,
+  indilib,
+}:
+
+let
+  licenseFree = p: p.meta.license.free or false;
+  isFree =
+    p:
+    (builtins.all licenseFree ((p.buildInputs or [ ]) ++ (p.propagatedBuildInputs or [ ])))
+    && licenseFree p;
+  drivers = builtins.filter (
+    attrs: isFree attrs && (lib.meta.availableOn stdenv.hostPlatform attrs)
+  ) (builtins.attrValues indi-3rdparty);
+in
+indi-with-drivers.override {
+  pname = "indi-full";
+  inherit (indilib) version;
+  extraDrivers = drivers;
+}
diff --git a/pkgs/by-name/in/indi-with-drivers/package.nix b/pkgs/by-name/in/indi-with-drivers/package.nix
new file mode 100644
index 000000000000..173afdedb4aa
--- /dev/null
+++ b/pkgs/by-name/in/indi-with-drivers/package.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  buildEnv,
+  makeBinaryWrapper,
+  indilib ? indilib,
+  pname ? "indi-with-drivers",
+  version ? indilib.version,
+  extraDrivers ? [ ],
+}:
+
+buildEnv {
+  name = "${pname}-${version}";
+
+  paths = [ indilib ] ++ extraDrivers;
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  postBuild = lib.optionalString (extraDrivers != [ ]) ''
+    rm $out/bin/indiserver
+    makeBinaryWrapper ${indilib}/bin/indiserver $out/bin/indiserver --set-default INDIPREFIX $out
+  '';
+
+  inherit (indilib) meta;
+}
diff --git a/pkgs/development/libraries/science/astronomy/indilib/default.nix b/pkgs/development/libraries/science/astronomy/indilib/default.nix
index 0fd659b0e1b7..74bb75878f9a 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/default.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/default.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Implementation of the INDI protocol for POSIX operating systems";
     changelog = "https://github.com/indilib/indi/releases/tag/v${finalAttrs.version}";
     license = licenses.lgpl2Plus;
-    maintainers = with maintainers; [ hjones2199 sheepforce ];
+    maintainers = with maintainers; [ hjones2199 sheepforce returntoreality ];
     platforms = platforms.unix;
   };
 })
diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
index 9dafb64e9292..6d19253bcce3 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
@@ -1,100 +1,1071 @@
-{ stdenv
-, lib
-, bash
-, cmake
-, coreutils
-, cfitsio
-, libusb1
-, zlib
-, boost
-, libnova
-, curl
-, libjpeg
-, gsl
-, fftw
-, indilib
-, libgphoto2
-, libraw
-, libftdi1
-, libdc1394
-, gpsd
-, ffmpeg
-, limesuite
-, pkg-config
-, zeromq
-, version
-, src
-, withFirmware ? false
-, firmware ? null
+{
+  stdenv,
+  lib,
+  autoPatchelfHook,
+  aravis,
+  bash,
+  boost,
+  cmake,
+  coreutils,
+  cfitsio,
+  fetchFromGitHub,
+  gtest,
+  libusb1,
+  libusb-compat-0_1,
+  zlib,
+  libnova,
+  curl,
+  libjpeg,
+  gsl,
+  indilib,
+  libcamera,
+  libdc1394,
+  libdrm,
+  libexif,
+  libftdi1,
+  libgphoto2,
+  libpng,
+  libraw,
+  ninja,
+  nut,
+  glib,
+  systemd,
+  urjtag,
+  gpsd,
+  ffmpeg-headless,
+  limesuite,
+  pkg-config,
+  zeromq,
 }:
 
 let
-  libusb-with-fxload = libusb1.override { withExamples = true;};
+  fxload = libusb1.override { withExamples = true; };
+  src-3rdparty = fetchFromGitHub {
+    owner = "indilib";
+    repo = "indi-3rdparty";
+    rev = "v${indilib.version}";
+    hash = "sha256-0M+k3A2Lw9EU9V5bX9dGztmdcJzc71XQZv8srmY5NmY=";
+  };
+
+  buildIndi3rdParty =
+    args@{
+      pname,
+      nativeBuildInputs ? [ ],
+      propagatedBuildInputs ? [ ],
+      cmakeFlags ? [ ],
+      postInstall ? "",
+      doCheck ? true,
+      version ? indilib.version,
+      src ? src-3rdparty,
+      meta ? { },
+      ...
+    }:
+    stdenv.mkDerivation (
+      args
+      // {
+        pname = "indi-3rdparty-${pname}";
+        inherit src version;
+
+        sourceRoot = "source/${pname}";
+
+        cmakeFlags =
+          [
+            "-DCMAKE_INSTALL_LIBDIR=lib"
+            "-DUDEVRULES_INSTALL_DIR=lib/udev/rules.d"
+            "-DRULES_INSTALL_DIR=lib/udev/rules.d"
+            "-DINDI_DATA_DIR=share/indi/"
+          ]
+          ++ lib.optional doCheck [
+            "-DINDI_BUILD_UNITTESTS=ON"
+            "-DINDI_BUILD_INTEGTESTS=ON"
+          ]
+          ++ cmakeFlags;
+
+        nativeBuildInputs = [
+          cmake
+          ninja
+          pkg-config
+        ] ++ nativeBuildInputs;
+
+        checkInputs = [ gtest ];
+
+        postInstall = ''
+          mkdir -p $out/lib/udev/rules.d/
+          shopt -s nullglob
+          for i in $propagatedBuildInputs; do
+            echo "Adding rules for package $i"
+            for j in $i/{etc,lib}/udev/rules.d/*; do
+              echo "Linking $j to $out/lib/udev/rules.d/$(basename $j)"
+              ln -s $j $out/lib/udev/rules.d/$(basename $j)
+            done
+          done
+          ${postInstall}
+        '';
+
+        meta =
+          with lib;
+          {
+            homepage = "https://www.indilib.org/";
+            description = "Third party drivers for the INDI astronomical software suite";
+            changelog = "https://github.com/indilib/indi-3rdparty/releases/tag/v${version}";
+            license = licenses.lgpl2Plus;
+            maintainers = with maintainers; [
+              hjones2199
+              sheepforce
+              returntoreality
+            ];
+            platforms = platforms.linux;
+          }
+          // meta;
+      }
+    );
+
+  libahp-gt = buildIndi3rdParty {
+    pname = "libahp-gt";
+    meta = with lib; {
+      license = licenses.unfreeRedistributable;
+      platforms = with platforms; x86_64 ++ aarch64 ++ i686 ++ arm;
+    };
+  };
+
+  # broken: needs libdfu
+  libahp-xc = buildIndi3rdParty {
+    pname = "libahp-xc";
+    buildInputs = [
+      libusb-compat-0_1
+      urjtag
+      libftdi1
+    ];
+    meta = with lib; {
+      license = licenses.unfreeRedistributable;
+      broken = true;
+      platforms = [ ];
+    };
+  };
+
+  libaltaircam = buildIndi3rdParty {
+    pname = "libaltaircam";
+    meta = with lib; {
+      license = licenses.unfreeRedistributable;
+      platforms = with platforms; x86_64 ++ aarch64 ++ arm;
+    };
+  };
+
+  libapogee = buildIndi3rdParty {
+    pname = "libapogee";
+    buildInputs = [
+      curl
+      indilib
+      libusb1
+    ];
+    nativeBuildInputs = [ autoPatchelfHook ];
+    cmakeFlags = [ "-DCONF_DIR=etc/" ];
+    meta = with lib; {
+      license = licenses.mpl20;
+      platforms = platforms.linux;
+    };
+  };
+
+  libasi = buildIndi3rdParty {
+    pname = "libasi";
+    buildInputs = [
+      libusb1
+      stdenv.cc.cc.lib
+    ];
+    nativeBuildInputs = [ autoPatchelfHook ];
+    meta = with lib; {
+      license = licenses.unfreeRedistributable;
+      platforms = with platforms; x86_64 ++ aarch64 ++ i686 ++ arm;
+    };
+  };
+
+  libastroasis = buildIndi3rdParty {
+    pname = "libastroasis";
+    buildInputs = [ stdenv.cc.cc.lib ];
+    nativeBuildInputs = [ autoPatchelfHook ];
+    meta = with lib; {
+      license = licenses.unfreeRedistributable;
+      platforms = with platforms; x86_64 ++ aarch64 ++ arm;
+    };
+  };
+
+  libatik = buildIndi3rdParty {
+    pname = "libatik";
+    buildInputs = [
+      stdenv.cc.cc.lib
+      libusb1
+      systemd
+      libdc1394
+    ];
+    nativeBuildInputs = [ autoPatchelfHook ];
+    meta = with lib; {
+      license = licenses.unfreeRedistributable;
+      platforms = with platforms; x86_64 ++ aarch64 ++ i686 ++ arm;
+    };
+  };
+
+  libbressercam = buildIndi3rdParty {
+    pname = "libbressercam";
+    nativeBuildInputs = [ autoPatchelfHook ];
+    meta = with lib; {
+      license = licenses.unfreeRedistributable;
+      platforms = with platforms; x86_64 ++ aarch64 ++ arm;
+    };
+  };
+
+  libfishcamp = buildIndi3rdParty {
+    pname = "libfishcamp";
+
+    postPatch = ''
+      substituteInPlace CMakeLists.txt --replace "/lib/firmware" "lib/firmware"
+    '';
+
+    buildInputs = [
+      indilib
+      libusb1
+    ];
+
+    meta = with lib; {
+      license = licenses.bsd2;
+      platforms = platforms.linux;
+    };
+  };
+
+  libfli = buildIndi3rdParty {
+    pname = "libfli";
+    buildInputs = [
+      indilib
+      libusb1
+    ];
+    meta = with lib; {
+      license = licenses.bsd2;
+      platforms = platforms.linux;
+    };
+  };
+
+  libinovasdk = buildIndi3rdParty {
+    pname = "libinovasdk";
+    buildInputs = [
+      stdenv.cc.cc.lib
+      libusb1
+    ];
+    nativeBuildInputs = [ autoPatchelfHook ];
+    meta = with lib; {
+      license = lib.licenses.unfreeRedistributable;
+      platforms = with platforms; x86_64 ++ aarch64 ++ arm ++ i686;
+    };
+  };
+
+  libmallincam = buildIndi3rdParty {
+    pname = "libmallincam";
+    nativeBuildInputs = [ autoPatchelfHook ];
+    meta = with lib; {
+      license = lib.licenses.unfreeRedistributable;
+      platforms = with platforms; x86_64 ++ aarch64 ++ arm;
+    };
+  };
+
+  libmeadecam = buildIndi3rdParty {
+    pname = "libmeadecam";
+    buildInputs = [ libusb1 ];
+    meta = with lib; {
+      license = lib.licenses.lgpl21Only;
+      platforms = platforms.linux;
+    };
+  };
+
+  libmicam = buildIndi3rdParty {
+    pname = "libmicam";
+    buildInputs = [ libusb1 ];
+    nativeBuildInputs = [ autoPatchelfHook ];
+    meta = with lib; {
+      license = lib.licenses.unfreeRedistributable;
+      platforms = with platforms; x86_64 ++ aarch64 ++ arm ++ i686;
+    };
+  };
+
+  libnncam = buildIndi3rdParty {
+    pname = "libnncam";
+    nativeBuildInputs = [ autoPatchelfHook ];
+    meta = with lib; {
+      license = lib.licenses.unfreeRedistributable;
+      platforms = with platforms; x86_64 ++ aarch64 ++ arm;
+    };
+  };
+
+  libogmacam = buildIndi3rdParty {
+    pname = "libogmacam";
+    nativeBuildInputs = [ autoPatchelfHook ];
+    meta = with lib; {
+      license = lib.licenses.unfreeRedistributable;
+      platforms = with platforms; x86_64 ++ aarch64 ++ arm;
+    };
+  };
+
+  libomegonprocam = buildIndi3rdParty {
+    pname = "libomegonprocam";
+    nativeBuildInputs = [ autoPatchelfHook ];
+    meta = with lib; {
+      license = lib.licenses.unfreeRedistributable;
+      platforms = with platforms; x86_64 ++ aarch64 ++ arm;
+    };
+  };
+
+  # broken: needs pigpio library
+  libpigpiod = buildIndi3rdParty {
+    pname = "libpigpiod";
+    buildInputs = [ indilib ];
+    meta = with lib; {
+      license = licenses.unlicense;
+      broken = true;
+      platforms = [ ];
+    };
+  };
+
+  libpktriggercord = buildIndi3rdParty {
+    pname = "libpktriggercord";
+
+    postPatch = ''
+      substituteInPlace CMakeLists.txt \
+        --replace "set (PK_DATADIR /usr/share/pktriggercord)" "set (PK_DATADIR $out/share/pkgtriggercord)"
+    '';
+
+    buildInputs = [ indilib ];
+
+    meta = with lib; {
+      license = licenses.lgpl3Plus;
+      platforms = platforms.linux;
+    };
+  };
+
+  libplayerone = buildIndi3rdParty {
+    pname = "libplayerone";
+    postPatch = ''
+      substituteInPlace 99-player_one_astronomy.rules \
+        --replace "/bin/echo" "${coreutils}/bin/echo" \
+        --replace "/bin/sh" "${bash}/bin/sh"
+    '';
+
+    buildInputs = [
+      stdenv.cc.cc.lib
+      libusb1
+      systemd
+    ];
+    nativeBuildInputs = [ autoPatchelfHook ];
+    meta = with lib; {
+      license = lib.licenses.unfreeRedistributable;
+      platforms = with platforms; x86_64 ++ aarch64 ++ arm;
+    };
+  };
+
+  libqhy = buildIndi3rdParty {
+    pname = "libqhy";
+
+    postPatch = ''
+      sed -ie 's/LIBQHY_SOVERSION "24"/LIBQHY_SOVERSION "20"/' CMakeLists.txt
+      substituteInPlace CMakeLists.txt \
+        --replace "/lib/firmware" "lib/firmware"
+
+      substituteInPlace 85-qhyccd.rules \
+        --replace "/sbin/fxload" "${fxload}/sbin/fxload" \
+        --replace "/lib/firmware" "$out/lib/firmware" \
+        --replace "/bin/sleep" "${coreutils}/bin/sleep"
+
+      sed -e 's|-D $env{DEVNAME}|-p $env{BUSNUM},$env{DEVNUM}|' -i 85-qhyccd.rules
+    '';
+
+    cmakeFlags = [ "-DQHY_FIRMWARE_INSTALL_DIR=\${CMAKE_INSTALL_PREFIX}/lib/firmware/qhy" ];
+
+    buildInputs = [
+      stdenv.cc.cc.lib
+      libusb1
+    ];
+    nativeBuildInputs = [ autoPatchelfHook ];
+
+    meta = with lib; {
+      license = lib.licenses.unfreeRedistributable;
+      platforms = with platforms; x86_64 ++ aarch64 ++ arm;
+    };
+  };
+
+  libqsi = buildIndi3rdParty {
+    pname = "libqsi";
+    buildInputs = [
+      libftdi1
+      indilib
+    ];
+    nativeBuildInputs = [ autoPatchelfHook ];
+    meta = with lib; {
+      license = lib.licenses.unfreeRedistributable;
+      platforms = platforms.linux;
+    };
+  };
+
+  libricohcamerasdk = buildIndi3rdParty {
+    pname = "libricohcamerasdk";
+    buildInputs = [
+      stdenv.cc.cc.lib
+      libusb1
+    ];
+    nativeBuildInputs = [ autoPatchelfHook ];
+    meta = with lib; {
+      license = lib.licenses.unfreeRedistributable;
+      platforms = with platforms; x86_64 ++ i686 ++ arm;
+    };
+  };
+
+  libsbig = buildIndi3rdParty {
+    pname = "libsbig";
+
+    postPatch = ''
+      substituteInPlace CMakeLists.txt --replace "/lib/firmware" "lib/firmware"
+      substituteInPlace 51-sbig-debian.rules \
+        --replace "/sbin/fxload" "${fxload}/sbin/fxload" \
+        --replace "/lib/firmware" "$out/lib/firmware"
+
+      sed -e 's|-D $env{DEVNAME}|-p $env{BUSNUM},$env{DEVNUM}|' -i 51-sbig-debian.rules
+    '';
+
+    buildInputs = [ libusb1 ];
+    nativeBuildInputs = [ autoPatchelfHook ];
+
+    meta = with lib; {
+      license = lib.licenses.unfreeRedistributable;
+      platforms = with platforms; x86_64 ++ aarch64 ++ arm;
+    };
+  };
+
+  libstarshootg = buildIndi3rdParty {
+    pname = "libstarshootg";
+    nativeBuildInputs = [ autoPatchelfHook ];
+    meta = with lib; {
+      license = lib.licenses.unfreeRedistributable;
+      platforms = with platforms; x86_64 ++ aarch64 ++ arm;
+    };
+  };
+
+  libsvbony = buildIndi3rdParty {
+    pname = "libsvbony";
+    buildInputs = [
+      stdenv.cc.cc.lib
+      libusb1
+    ];
+    nativeBuildInputs = [ autoPatchelfHook ];
+    meta = with lib; {
+      license = lib.licenses.unfreeRedistributable;
+      platforms = with platforms; x86_64 ++ aarch64 ++ arm ++ i686;
+    };
+  };
+
+  libtoupcam = buildIndi3rdParty {
+    pname = "libtoupcam";
+    nativeBuildInputs = [ autoPatchelfHook ];
+    meta = with lib; {
+      license = lib.licenses.unfreeRedistributable;
+      platforms = with platforms; x86_64 ++ aarch64 ++ arm;
+    };
+  };
+
+  libtscam = buildIndi3rdParty {
+    pname = "libtscam";
+    nativeBuildInputs = [ autoPatchelfHook ];
+    meta = with lib; {
+      license = lib.licenses.unfreeRedistributable;
+      platforms = with platforms; x86_64 ++ aarch64 ++ arm;
+    };
+  };
+
 in
+{
+
+  indi-aagcloudwatcher-ng = buildIndi3rdParty {
+    pname = "indi-aagcloudwatcher-ng";
+    buildInputs = [ indilib ];
+  };
+
+  # libahc-xc needs libdfu, which is not packaged
+  # indi-ahp-xc = buildIndi3rdParty {
+  #   pname = "indi-ahp-xc";
+  #   buildInputs = [ cfitsio indilib libahp-xc libnova zlib ];
+  #   meta.platforms = libahp-xc.meta.platforms;
+  # };
+
+  indi-aok = buildIndi3rdParty {
+    pname = "indi-aok";
+    buildInputs = [
+      indilib
+      libnova
+    ];
+  };
+
+  indi-apogee = buildIndi3rdParty {
+    pname = "indi-apogee";
+    buildInputs = [
+      cfitsio
+      indilib
+      libapogee
+      zlib
+    ];
+    meta.platforms = libapogee.meta.platforms;
+  };
+
+  indi-armadillo-platypus = buildIndi3rdParty {
+    pname = "indi-armadillo-platypus";
+    buildInputs = [
+      indilib
+      libnova
+    ];
+    postPatch = ''
+      substituteInPlace CMakeLists.txt --replace "/lib/udev/rules.d" "lib/udev/rules.d"
+    '';
+  };
+
+  indi-asi = buildIndi3rdParty {
+    pname = "indi-asi";
+    buildInputs = [
+      cfitsio
+      indilib
+      libasi
+      libusb1
+      zlib
+    ];
+    meta.platforms = libasi.meta.platforms;
+  };
 
-stdenv.mkDerivation rec {
-  pname = "indi-3rdparty";
+  # broken needs pigpio
+  indi-asi-power = buildIndi3rdParty {
+    pname = "indi-asi-power";
+    buildInputs = [ indilib ];
+    meta.platforms = [ ];
+    meta.broken = true;
+  };
 
-  inherit version src;
+  indi-astroasis = buildIndi3rdParty {
+    pname = "indi-astroasis";
+    buildInputs = [
+      cfitsio
+      indilib
+      libastroasis
+      libusb1
+      zlib
+    ];
+    meta.platforms = libastroasis.meta.platforms;
+  };
 
-  nativeBuildInputs = [ cmake pkg-config ];
+  indi-astrolink4 = buildIndi3rdParty {
+    pname = "indi-astrolink4";
+    buildInputs = [ indilib ];
+  };
 
-  buildInputs = [
-    indilib libnova curl cfitsio libusb1 zlib boost gsl gpsd
-    libjpeg libgphoto2 libraw libftdi1 libdc1394 ffmpeg fftw
-    limesuite zeromq
-  ] ++ lib.optionals withFirmware [
-    firmware
-  ];
+  indi-astromechfoc = buildIndi3rdParty {
+    pname = "indi-astromechfoc";
+    buildInputs = [
+      indilib
+      zlib
+    ];
+  };
 
-  postPatch = ''
-    for f in $(find . -name "CMakeLists.txt"); do
-      substituteInPlace $f \
+  indi-atik = buildIndi3rdParty {
+    pname = "indi-atik";
+    buildInputs = [
+      cfitsio
+      indilib
+      libusb1
+      zlib
+    ];
+    propagatedBuildInputs = [ libatik ];
+    meta.platforms = libatik.meta.platforms;
+  };
+
+  indi-avalon = buildIndi3rdParty {
+    pname = "indi-avalon";
+    buildInputs = [
+      indilib
+      libnova
+    ];
+  };
+
+  indi-avalonud = buildIndi3rdParty {
+    pname = "indi-avalonud";
+    buildInputs = [
+      indilib
+      libnova
+      zeromq
+    ];
+  };
+
+  indi-beefocus = buildIndi3rdParty {
+    pname = "indi-beefocus";
+    buildInputs = [
+      gtest
+      indilib
+    ];
+  };
+
+  indi-bresserexos2 = buildIndi3rdParty {
+    pname = "indi-bresserexos2";
+    buildInputs = [
+      indilib
+      libnova
+    ];
+  };
+
+  indi-celestronaux = buildIndi3rdParty {
+    pname = "indi-celestronaux";
+    buildInputs = [
+      indilib
+      gsl
+      libnova
+      zlib
+    ];
+  };
+
+  indi-dreamfocuser = buildIndi3rdParty {
+    pname = "indi-dreamfocuser";
+    buildInputs = [ indilib ];
+  };
+
+  indi-dsi = buildIndi3rdParty {
+    pname = "indi-dsi";
+    buildInputs = [
+      gtest
+      cfitsio
+      indilib
+      libusb1
+      zlib
+    ];
+
+    postPatch = ''
+      substituteInPlace CMakeLists.txt \
         --replace "/lib/udev/rules.d" "lib/udev/rules.d" \
-        --replace "/etc/udev/rules.d" "lib/udev/rules.d" \
         --replace "/lib/firmware" "lib/firmware"
-    done
-
-    substituteInPlace libpktriggercord/CMakeLists.txt \
-      --replace "set (PK_DATADIR /usr/share/pktriggercord)" "set (PK_DATADIR $out/share/pkgtriggercord)"
-
-    sed '1i#include <ctime>' -i indi-duino/libfirmata/src/firmata.cpp # gcc12
-  '';
-
-  cmakeFlags = [
-    "-DINDI_DATA_DIR=share/indi"
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-    "-DUDEVRULES_INSTALL_DIR=lib/udev/rules.d"
-    "-DRULES_INSTALL_DIR=lib/udev/rules.d"
-  ] ++ lib.optionals (!withFirmware) [
-    "-DWITH_ATIK=off"
-    "-DWITH_APOGEE=off"
-    "-DWITH_DSI=off"
-    "-DWITH_QHY=off"
-    "-DWITH_ARMADILLO=off"
-    "-DWITH_FISHCAMP=off"
-    "-DWITH_SBIG=off"
-  ];
-
-  postFixup = lib.optionalString stdenv.isLinux ''
-    for f in $out/lib/udev/rules.d/*.rules
-    do
-      substituteInPlace $f --replace "/sbin/fxload" "${libusb-with-fxload}/sbin/fxload" \
-                           --replace "/lib/firmware/" "$out/lib/firmware/" \
-                           --replace "/bin/sleep" "${coreutils}/bin/sleep" \
-                           --replace "/bin/cat" "${coreutils}/bin/cat" \
-                           --replace "/bin/echo" "${coreutils}/bin/echo" \
-                           --replace "/bin/sh" "${bash}/bin/sh"
-    done
-  '';
-
-
-  meta = with lib; {
-    homepage = "https://www.indilib.org/";
-    description = "Third party drivers for the INDI astronomical software suite";
-    changelog = "https://github.com/indilib/indi-3rdparty/releases/tag/v${version}";
-    license = licenses.lgpl2Plus;
-    maintainers = with maintainers; [ hjones2199 sheepforce ];
-    platforms = platforms.linux;
+      substituteInPlace 99-meadedsi.rules \
+        --replace "/sbin/fxload" "${fxload}/sbin/fxload" \
+        --replace "/lib/firmware" "$out/lib/firmware"
+
+      sed -e 's|-D $env{DEVNAME}|-p $env{BUSNUM},$env{DEVNUM}|' -i 99-meadedsi.rules
+    '';
+  };
+
+  indi-duino = buildIndi3rdParty {
+    pname = "indi-duino";
+    buildInputs = [
+      curl
+      indilib
+    ];
+  };
+
+  indi-eqmod = buildIndi3rdParty {
+    pname = "indi-eqmod";
+    buildInputs = [
+      indilib
+      gsl
+      gtest
+      libahp-gt
+      libnova
+      zlib
+    ];
+    meta.platforms = libahp-gt.meta.platforms;
+  };
+
+  indi-ffmv = buildIndi3rdParty {
+    pname = "indi-ffmv";
+    buildInputs = [
+      cfitsio
+      indilib
+      libdc1394
+      zlib
+    ];
+  };
+
+  indi-fishcamp = buildIndi3rdParty {
+    pname = "indi-fishcamp";
+    buildInputs = [
+      cfitsio
+      indilib
+      libusb1
+      zlib
+    ];
+    propagatedBuildInputs = [ libfishcamp ];
+    meta.platforms = libfishcamp.meta.platforms;
+  };
+
+  indi-fli = buildIndi3rdParty {
+    pname = "indi-fli";
+    buildInputs = [
+      cfitsio
+      indilib
+      zlib
+    ];
+    propagatedBuildInputs = [ libfli ];
+    meta.platforms = libfli.meta.platforms;
+  };
+
+  indi-gige = buildIndi3rdParty {
+    pname = "indi-gige";
+    buildInputs = [
+      aravis
+      cfitsio
+      indilib
+      glib
+      zlib
+    ];
+  };
+
+  indi-gphoto = buildIndi3rdParty {
+    pname = "indi-gphoto";
+    buildInputs = [
+      cfitsio
+      libjpeg
+      libraw
+      libusb1
+      indilib
+      zlib
+    ];
+    propagatedBuildInputs = [ libgphoto2 ];
+  };
+
+  indi-gpsd = buildIndi3rdParty {
+    pname = "indi-gpsd";
+    buildInputs = [
+      indilib
+      gpsd
+      libnova
+      zlib
+    ];
+  };
+
+  indi-gpsnmea = buildIndi3rdParty {
+    pname = "indi-gpsnmea";
+    buildInputs = [
+      indilib
+      libnova
+      zlib
+    ];
+  };
+
+  indi-inovaplx = buildIndi3rdParty {
+    pname = "indi-inovaplx";
+    buildInputs = [
+      cfitsio
+      indilib
+      zlib
+    ];
+    propagatedBuildInputs = [ libinovasdk ];
+    meta.platforms = libinovasdk.meta.platforms;
+  };
+
+  # broken, wants rpicam-apps
+  indi-libcamera = buildIndi3rdParty {
+    pname = "indi-libcamera";
+    buildInputs = [
+      boost
+      cfitsio
+      indilib
+      libcamera
+      libexif
+      libdrm
+      libpng
+      libusb1
+      libraw
+      zlib
+    ];
+    meta.platforms = [ ];
+    meta.broken = true;
+  };
+
+  indi-limesdr = buildIndi3rdParty {
+    pname = "indi-limesdr";
+    buildInputs = [
+      cfitsio
+      indilib
+      limesuite
+      zlib
+    ];
+  };
+
+  indi-maxdomeii = buildIndi3rdParty {
+    pname = "indi-maxdomeii";
+    buildInputs = [
+      gtest
+      indilib
+      libnova
+      zlib
+    ];
+  };
+
+  indi-mgen = buildIndi3rdParty {
+    pname = "indi-mgen";
+    buildInputs = [
+      cfitsio
+      indilib
+      libftdi1
+      zlib
+    ];
+  };
+
+  indi-mi = buildIndi3rdParty {
+    pname = "indi-mi";
+    buildInputs = [
+      cfitsio
+      indilib
+      libusb1
+      zlib
+    ];
+    propagatedBuildInputs = [ libmicam ];
+  };
+
+  indi-nexdome = buildIndi3rdParty {
+    pname = "indi-nexdome";
+    buildInputs = [
+      indilib
+      libnova
+      zlib
+    ];
+  };
+
+  indi-nightscape = buildIndi3rdParty {
+    pname = "indi-nightscape";
+    buildInputs = [
+      cfitsio
+      indilib
+      libusb1
+      libftdi1
+      zlib
+    ];
   };
+
+  indi-nut = buildIndi3rdParty {
+    pname = "indi-nut";
+    buildInputs = [
+      indilib
+      nut
+      zlib
+    ];
+  };
+
+  indi-ocs = buildIndi3rdParty {
+    pname = "indi-ocs";
+    buildInputs = [
+      indilib
+      libnova
+    ];
+  };
+
+  indi-orion-ssg3 = buildIndi3rdParty {
+    pname = "indi-orion-ssg3";
+    buildInputs = [
+      cfitsio
+      indilib
+      libusb1
+      zlib
+    ];
+
+    postPatch = ''
+      substituteInPlace CMakeLists.txt --replace "/lib/udev/rules.d" "lib/udev/rules.d"
+    '';
+  };
+
+  indi-pentax = buildIndi3rdParty {
+    pname = "indi-pentax";
+    buildInputs = [
+      cfitsio
+      indilib
+      libraw
+      zlib
+    ];
+    propagatedBuildInputs = [
+      libpktriggercord
+      libricohcamerasdk
+    ];
+
+    meta.platforms = libricohcamerasdk.meta.platforms;
+  };
+
+  indi-playerone = buildIndi3rdParty {
+    pname = "indi-playerone";
+    buildInputs = [
+      cfitsio
+      indilib
+      libusb1
+      zlib
+    ];
+    propagatedBuildInputs = [ libplayerone ];
+    meta.platforms = libplayerone.meta.platforms;
+  };
+
+  indi-qhy = buildIndi3rdParty {
+    pname = "indi-qhy";
+    buildInputs = [
+      libqhy
+      cfitsio
+      indilib
+      libnova
+      libusb1
+      zlib
+    ];
+    propagatedBuildInputs = [ libqhy ];
+    meta.platforms = libqhy.meta.platforms;
+  };
+
+  indi-qsi = buildIndi3rdParty {
+    pname = "indi-qsi";
+    buildInputs = [
+      cfitsio
+      indilib
+      libqsi
+      zlib
+    ];
+
+    postPatch = ''
+      substituteInPlace CMakeLists.txt --replace "/lib/udev/rules.d" "lib/udev/rules.d"
+    '';
+
+    meta.platforms = libqsi.meta.platforms;
+  };
+
+  indi-rolloffino = buildIndi3rdParty {
+    pname = "indi-rolloffino";
+    buildInputs = [
+      indilib
+      libnova
+      zlib
+    ];
+  };
+
+  indi-rpi-gpio = buildIndi3rdParty {
+    pname = "indi-rpi-gpio";
+    buildInputs = [
+      indilib
+      libpigpiod
+    ];
+    meta.platforms = libpigpiod.meta.platforms;
+  };
+
+  indi-rtklib = buildIndi3rdParty {
+    pname = "indi-rtklib";
+    buildInputs = [
+      indilib
+      libnova
+      libpng
+      zlib
+    ];
+  };
+
+  indi-sbig = buildIndi3rdParty {
+    pname = "indi-sbig";
+    buildInputs = [
+      cfitsio
+      indilib
+      libusb1
+      zlib
+    ];
+    propagatedBuildInputs = [ libsbig ];
+  };
+
+  indi-shelyak = buildIndi3rdParty {
+    pname = "indi-shelyak";
+    buildInputs = [ indilib ];
+  };
+
+  indi-spectracyber = buildIndi3rdParty {
+    pname = "indi-spectracyber";
+    buildInputs = [
+      indilib
+      libnova
+      zlib
+    ];
+  };
+
+  indi-starbook = buildIndi3rdParty {
+    pname = "indi-starbook";
+    buildInputs = [
+      curl
+      indilib
+      gtest
+      libnova
+    ];
+  };
+
+  indi-starbook-ten = buildIndi3rdParty {
+    pname = "indi-starbook-ten";
+    buildInputs = [
+      indilib
+      libnova
+    ];
+  };
+
+  indi-svbony = buildIndi3rdParty {
+    pname = "indi-svbony";
+    buildInputs = [
+      cfitsio
+      indilib
+      zlib
+    ];
+    propagatedBuildInputs = [ libsvbony ];
+
+    meta.platforms = libsvbony.meta.platforms;
+  };
+
+  indi-sx = buildIndi3rdParty {
+    pname = "indi-sx";
+    buildInputs = [
+      cfitsio
+      indilib
+      libusb1
+    ];
+    postPatch = ''
+      substituteInPlace CMakeLists.txt --replace "/lib/udev/rules.d" "lib/udev/rules.d"
+    '';
+  };
+
+  indi-talon6 = buildIndi3rdParty {
+    pname = "indi-talon6";
+    buildInputs = [
+      indilib
+      libnova
+    ];
+  };
+
+  indi-toupbase = buildIndi3rdParty {
+    pname = "indi-toupbase";
+    buildInputs = [
+      cfitsio
+      indilib
+      zlib
+    ];
+    propagatedBuildInputs = [
+      libaltaircam
+      libbressercam
+      libmallincam
+      libmeadecam
+      libnncam
+      libogmacam
+      libomegonprocam
+      libstarshootg
+      libtoupcam
+      libtscam
+    ];
+
+    meta.platforms = with lib.platforms; aarch64 ++ x86_64;
+  };
+
+  indi-webcam = buildIndi3rdParty {
+    pname = "indi-webcam";
+    buildInputs = [
+      cfitsio
+      indilib
+      ffmpeg-headless
+      zlib
+    ];
+  };
+
+  indi-weewx-json = buildIndi3rdParty {
+    pname = "indi-weewx-json";
+    buildInputs = [
+      curl
+      indilib
+    ];
+  };
+
 }
diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-firmware.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-firmware.nix
deleted file mode 100644
index 1eedfd3fea0b..000000000000
--- a/pkgs/development/libraries/science/astronomy/indilib/indi-firmware.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{ stdenv
-, lib
-, bash
-, cmake
-, cfitsio
-, coreutils
-, libusb1
-, zlib
-, boost
-, libnova
-, curl
-, libjpeg
-, gsl
-, fftw
-, indilib
-, libgphoto2
-, libraw
-, libftdi1
-, libdc1394
-, gpsd
-, ffmpeg
-, version
-, src
-, autoPatchelfHook
-}:
-let
-  libusb-with-fxload = libusb1.override { withExamples = true;};
-in
-stdenv.mkDerivation rec {
-  pname = "indi-firmware";
-
-  inherit version src;
-
-  nativeBuildInputs = [ cmake autoPatchelfHook ];
-
-  buildInputs = [
-    indilib libnova curl cfitsio libusb1 zlib boost gsl gpsd
-    libjpeg libgphoto2 libraw libftdi1 libdc1394 ffmpeg fftw
-  ];
-
-  cmakeFlags = [
-    "-DINDI_DATA_DIR=\${CMAKE_INSTALL_PREFIX}/share/indi"
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-    "-DUDEVRULES_INSTALL_DIR=lib/udev/rules.d"
-    "-DRULES_INSTALL_DIR=lib/udev/rules.d"
-    "-DFIRMWARE_INSTALL_DIR=lib/firmware"
-    "-DQHY_FIRMWARE_INSTALL_DIR=\${CMAKE_INSTALL_PREFIX}/lib/firmware/qhy"
-    "-DCONF_DIR=etc"
-    "-DBUILD_LIBS=1"
-    "-DWITH_PENTAX=off"
-    "-DWITH_AHP_XC=off"
-  ];
-
-  postPatch = ''
-    for f in {libfishcamp,libsbig,libqhy}/CMakeLists.txt
-    do
-      substituteInPlace $f --replace "/lib/firmware" "lib/firmware"
-    done
-  '';
-
-  postFixup = lib.optionalString stdenv.isLinux ''
-    for f in $out/lib/udev/rules.d/*.rules
-    do
-      substituteInPlace "$f" --replace "/sbin/fxload" "${libusb-with-fxload}/sbin/fxload" \
-                             --replace "/bin/sleep" "${coreutils}/bin/sleep" \
-                             --replace "/bin/cat" "${coreutils}/bin/cat" \
-                             --replace "/bin/echo" "${coreutils}/bin/echo" \
-                             --replace "/bin/sh" "${bash}/bin/sh" \
-                             --replace "/lib/firmware/" "$out/lib/firmware/"
-      sed -e 's|-D $env{DEVNAME}|-p $env{BUSNUM},$env{DEVNUM}|' -i "$f"
-    done
-  '';
-
-  meta = with lib; {
-    homepage = "https://www.indilib.org/";
-    description = "Third party firmware for the INDI astronomical software suite";
-    changelog = "https://github.com/indilib/indi-3rdparty/releases/tag/v${version}";
-    license = licenses.lgpl2Plus;
-    maintainers = with maintainers; [ hjones2199 sheepforce ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-full.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-full.nix
deleted file mode 100644
index c24388582d36..000000000000
--- a/pkgs/development/libraries/science/astronomy/indilib/indi-full.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, lib, callPackage, fetchFromGitHub, indilib }:
-
-let
-  inherit (indilib) version;
-  indi-3rdparty-src = fetchFromGitHub {
-    owner = "indilib";
-    repo = "indi-3rdparty";
-    rev = "v${version}";
-    hash = "sha256-0M+k3A2Lw9EU9V5bX9dGztmdcJzc71XQZv8srmY5NmY=";
-  };
-  indi-firmware = callPackage ./indi-firmware.nix {
-    inherit version;
-    src = indi-3rdparty-src;
-  };
-  indi-3rdparty = callPackage ./indi-3rdparty.nix {
-    inherit version;
-    src = indi-3rdparty-src;
-    withFirmware = stdenv.isx86_64 || stdenv.isAarch64;
-    firmware = indi-firmware;
-  };
-in
-callPackage ./indi-with-drivers.nix {
-  pname = "indi-full";
-  inherit version;
-  extraDrivers = [
-    indi-3rdparty
-  ] ++ lib.optional (stdenv.isx86_64 || stdenv.isAarch64) indi-firmware
-  ;
-}
diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-with-drivers.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-with-drivers.nix
deleted file mode 100644
index f1201df1d8a0..000000000000
--- a/pkgs/development/libraries/science/astronomy/indilib/indi-with-drivers.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ buildEnv, makeBinaryWrapper, indilib ? indilib, pname ? "indi-with-drivers", version ? null, extraDrivers ? null }:
-
-buildEnv {
-  name = "${pname}-${version}";
-  paths = [
-    indilib
-  ]
-  ++ extraDrivers;
-
-  nativeBuildInputs = [ makeBinaryWrapper ];
-
-  postBuild = ''
-    makeBinaryWrapper ${indilib}/bin/indiserver $out/bin/indiserver --set-default INDIPREFIX $out
-  '';
-
-
-  inherit (indilib) meta;
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8dbe0527fff1..6b4055bf20bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20942,7 +20942,7 @@ with pkgs;
   indicator-sound-switcher = callPackage ../applications/audio/indicator-sound-switcher { };
 
   indilib = darwin.apple_sdk_11_0.callPackage ../development/libraries/science/astronomy/indilib { };
-  indi-full = callPackage ../development/libraries/science/astronomy/indilib/indi-full.nix { };
+  indi-3rdparty = recurseIntoAttrs (callPackages ../development/libraries/science/astronomy/indilib/indi-3rdparty.nix { });
 
   inih = callPackage ../development/libraries/inih { };
 
