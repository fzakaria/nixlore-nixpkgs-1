From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/24] clight: move to by-name
Date: Thu, 21 Nov 2024 07:28:25 +0000
Message-ID: <357786.patch.0e1afe966b57@nixpkgs.nixlore.dev>
In-Reply-To: <357786@nixpkgs.nixlore.dev>
References: <357786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357786/commits/0e1afe966b57e35625e298c5eb26398296f5f81c
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/clight/clight-gui.nix | 34 --------
 pkgs/applications/misc/clight/clightd.nix    | 86 --------------------
 pkgs/applications/misc/clight/default.nix    | 53 ------------
 pkgs/by-name/cl/clight/clight-gui.nix        | 34 ++++++++
 pkgs/by-name/cl/clight/clightd.nix           | 86 ++++++++++++++++++++
 pkgs/by-name/cl/clight/package.nix           | 53 ++++++++++++
 pkgs/top-level/all-packages.nix              |  1 -
 7 files changed, 173 insertions(+), 174 deletions(-)
 delete mode 100644 pkgs/applications/misc/clight/clight-gui.nix
 delete mode 100644 pkgs/applications/misc/clight/clightd.nix
 delete mode 100644 pkgs/applications/misc/clight/default.nix
 create mode 100644 pkgs/by-name/cl/clight/clight-gui.nix
 create mode 100644 pkgs/by-name/cl/clight/clightd.nix
 create mode 100644 pkgs/by-name/cl/clight/package.nix

diff --git a/pkgs/applications/misc/clight/clight-gui.nix b/pkgs/applications/misc/clight/clight-gui.nix
deleted file mode 100644
index da7dd77deeaa..000000000000
--- a/pkgs/applications/misc/clight/clight-gui.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, qtbase
-, qtcharts
-, wrapQtAppsHook
-}:
-
-stdenv.mkDerivation rec {
-  pname = "clight-gui";
-  version = "unstable-2023-02-21";
-
-  src = fetchFromGitHub {
-    owner = "nullobsi";
-    repo = "clight-gui";
-    rev = "29e7216bfcc68135350a695ce446134bcb0463a6";
-    hash = "sha256-U4vaMwnVDZnYLc+K3/yD81Q1vyBL8uSrrhOHbjbox5U=";
-  };
-
-  buildInputs = [ qtbase qtcharts ];
-  nativeBuildInputs = [ cmake wrapQtAppsHook ];
-
-  sourceRoot = "${src.name}/src";
-
-  meta = with lib; {
-    description = "Qt GUI for clight";
-    homepage = "https://github.com/nullobsi/clight-gui";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ nickhu ];
-    mainProgram = "clight-gui";
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/misc/clight/clightd.nix b/pkgs/applications/misc/clight/clightd.nix
deleted file mode 100644
index 14fba10232bb..000000000000
--- a/pkgs/applications/misc/clight/clightd.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{ lib, stdenv, fetchFromGitHub
-, dbus, cmake, pkg-config, wayland-scanner
-, glib, udev, polkit, libusb1, libjpeg, libmodule
-, pcre, libXdmcp, util-linux, libpthreadstubs
-, enableDdc ? true, ddcutil
-, enableDpms ? true, libXext
-, enableGamma ? true, libdrm, libXrandr, wayland
-, enableScreen ? true
-, enableYoctolight ? true }:
-
-stdenv.mkDerivation rec {
-  pname = "clightd";
-  version = "5.8";
-
-  src = fetchFromGitHub {
-    owner = "FedeDP";
-    repo = "Clightd";
-    rev = version;
-    hash = "sha256-Lmno/TJVCQVNzfpKNZzuDf2OM6w6rbz+zJTr3zVo/CM=";
-  };
-
-  # dbus-1.pc has datadir=/etc
-  SYSTEM_BUS_DIR = "${placeholder "out"}/share/dbus-1/system-services";
-  # polkit-gobject-1.pc has prefix=${polkit.out}
-  POLKIT_ACTION_DIR = "${placeholder "out"}/share/polkit-1/actions";
-
-  postPatch = ''
-    sed -i "s@pkg_get_variable(SYSTEM_BUS_DIR.*@set(SYSTEM_BUS_DIR $SYSTEM_BUS_DIR)@" CMakeLists.txt
-    sed -i "s@pkg_get_variable(POLKIT_ACTION_DIR.*@set(POLKIT_ACTION_DIR $POLKIT_ACTION_DIR)@" CMakeLists.txt
-  '';
-
-  cmakeFlags =
-    [ "-DSYSTEMD_SERVICE_DIR=${placeholder "out"}/lib/systemd/system"
-      "-DDBUS_CONFIG_DIR=${placeholder "out"}/etc/dbus-1/system.d"
-      # systemd.pc has prefix=${systemd.out}
-      "-DMODULE_LOAD_DIR=${placeholder "out"}/lib/modules-load.d"
-    ] ++ lib.optional enableDdc        "-DENABLE_DDC=1"
-      ++ lib.optional enableDpms       "-DENABLE_DPMS=1"
-      ++ lib.optional enableGamma      "-DENABLE_GAMMA=1"
-      ++ lib.optional enableScreen     "-DENABLE_SCREEN=1"
-      ++ lib.optional enableYoctolight "-DENABLE_YOCTOLIGHT=1";
-
-  depsBuildBuild = [
-    pkg-config
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wayland-scanner
-  ];
-
-  buildInputs = [
-    dbus
-    glib
-    udev
-    polkit
-    libusb1
-    libjpeg
-    libmodule
-
-    pcre
-    libXdmcp
-    util-linux
-    libpthreadstubs
-  ] ++ lib.optionals enableDdc [ ddcutil ]
-    ++ lib.optionals enableDpms [ libXext ]
-    ++ lib.optionals enableGamma [ libXrandr ]
-    ++ lib.optionals (enableDpms || enableGamma || enableScreen) [ libdrm wayland ];
-
-  postInstall = ''
-    mkdir -p $out/bin
-    ln -svT $out/libexec/clightd $out/bin/clightd
-  '';
-
-  meta = with lib; {
-    description = "Linux bus interface that changes screen brightness/temperature";
-    mainProgram = "clightd";
-    homepage = "https://github.com/FedeDP/Clightd";
-    platforms = platforms.linux;
-    license = licenses.gpl3;
-    maintainers = with maintainers; [
-      eadwu
-    ];
-  };
-}
diff --git a/pkgs/applications/misc/clight/default.nix b/pkgs/applications/misc/clight/default.nix
deleted file mode 100644
index 3f3ea2416d89..000000000000
--- a/pkgs/applications/misc/clight/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{ lib, stdenv, fetchFromGitHub
-, dbus, cmake, pkg-config, bash-completion
-, gsl, popt, clightd, systemd, libconfig, libmodule
-, withGeoclue ? true, geoclue2
-, withUpower ? true, upower }:
-
-stdenv.mkDerivation rec {
-  pname = "clight";
-  version = "4.11";
-
-  src = fetchFromGitHub {
-    owner = "FedeDP";
-    repo = "Clight";
-    rev = version;
-    sha256 = "sha256-Fu38HRP83Yn2jsq9xnCWOXNlV/0hJKD1/cOOp3EV45Q=";
-  };
-
-  nativeBuildInputs = [
-    dbus
-    cmake
-    pkg-config
-    bash-completion
-  ];
-
-  buildInputs = [
-    gsl
-    popt
-    upower
-    clightd
-    systemd
-    geoclue2
-    libconfig
-    libmodule
-  ] ++ lib.optional withGeoclue geoclue2
-    ++ lib.optional withUpower upower;
-
-  cmakeFlags = [
-    "-DSESSION_BUS_DIR=${placeholder "out"}/share/dbus-1/services"
-    "-DBASH_COMPLETIONS_DIR=${placeholder "out"}/share/bash-completions/completions"
-    "-DZSH_COMPLETIONS_DIR=${placeholder "out"}/share/zsh/site-functions"
-  ];
-
-  meta = with lib; {
-    description = "C daemon that turns your webcam into a light sensor";
-    homepage = "https://github.com/FedeDP/Clight";
-    platforms = platforms.linux;
-    license = licenses.gpl3;
-    maintainers = with maintainers; [
-      eadwu
-    ];
-    mainProgram = "clight";
-  };
-}
diff --git a/pkgs/by-name/cl/clight/clight-gui.nix b/pkgs/by-name/cl/clight/clight-gui.nix
new file mode 100644
index 000000000000..da7dd77deeaa
--- /dev/null
+++ b/pkgs/by-name/cl/clight/clight-gui.nix
@@ -0,0 +1,34 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, qtbase
+, qtcharts
+, wrapQtAppsHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "clight-gui";
+  version = "unstable-2023-02-21";
+
+  src = fetchFromGitHub {
+    owner = "nullobsi";
+    repo = "clight-gui";
+    rev = "29e7216bfcc68135350a695ce446134bcb0463a6";
+    hash = "sha256-U4vaMwnVDZnYLc+K3/yD81Q1vyBL8uSrrhOHbjbox5U=";
+  };
+
+  buildInputs = [ qtbase qtcharts ];
+  nativeBuildInputs = [ cmake wrapQtAppsHook ];
+
+  sourceRoot = "${src.name}/src";
+
+  meta = with lib; {
+    description = "Qt GUI for clight";
+    homepage = "https://github.com/nullobsi/clight-gui";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ nickhu ];
+    mainProgram = "clight-gui";
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/cl/clight/clightd.nix b/pkgs/by-name/cl/clight/clightd.nix
new file mode 100644
index 000000000000..14fba10232bb
--- /dev/null
+++ b/pkgs/by-name/cl/clight/clightd.nix
@@ -0,0 +1,86 @@
+{ lib, stdenv, fetchFromGitHub
+, dbus, cmake, pkg-config, wayland-scanner
+, glib, udev, polkit, libusb1, libjpeg, libmodule
+, pcre, libXdmcp, util-linux, libpthreadstubs
+, enableDdc ? true, ddcutil
+, enableDpms ? true, libXext
+, enableGamma ? true, libdrm, libXrandr, wayland
+, enableScreen ? true
+, enableYoctolight ? true }:
+
+stdenv.mkDerivation rec {
+  pname = "clightd";
+  version = "5.8";
+
+  src = fetchFromGitHub {
+    owner = "FedeDP";
+    repo = "Clightd";
+    rev = version;
+    hash = "sha256-Lmno/TJVCQVNzfpKNZzuDf2OM6w6rbz+zJTr3zVo/CM=";
+  };
+
+  # dbus-1.pc has datadir=/etc
+  SYSTEM_BUS_DIR = "${placeholder "out"}/share/dbus-1/system-services";
+  # polkit-gobject-1.pc has prefix=${polkit.out}
+  POLKIT_ACTION_DIR = "${placeholder "out"}/share/polkit-1/actions";
+
+  postPatch = ''
+    sed -i "s@pkg_get_variable(SYSTEM_BUS_DIR.*@set(SYSTEM_BUS_DIR $SYSTEM_BUS_DIR)@" CMakeLists.txt
+    sed -i "s@pkg_get_variable(POLKIT_ACTION_DIR.*@set(POLKIT_ACTION_DIR $POLKIT_ACTION_DIR)@" CMakeLists.txt
+  '';
+
+  cmakeFlags =
+    [ "-DSYSTEMD_SERVICE_DIR=${placeholder "out"}/lib/systemd/system"
+      "-DDBUS_CONFIG_DIR=${placeholder "out"}/etc/dbus-1/system.d"
+      # systemd.pc has prefix=${systemd.out}
+      "-DMODULE_LOAD_DIR=${placeholder "out"}/lib/modules-load.d"
+    ] ++ lib.optional enableDdc        "-DENABLE_DDC=1"
+      ++ lib.optional enableDpms       "-DENABLE_DPMS=1"
+      ++ lib.optional enableGamma      "-DENABLE_GAMMA=1"
+      ++ lib.optional enableScreen     "-DENABLE_SCREEN=1"
+      ++ lib.optional enableYoctolight "-DENABLE_YOCTOLIGHT=1";
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    dbus
+    glib
+    udev
+    polkit
+    libusb1
+    libjpeg
+    libmodule
+
+    pcre
+    libXdmcp
+    util-linux
+    libpthreadstubs
+  ] ++ lib.optionals enableDdc [ ddcutil ]
+    ++ lib.optionals enableDpms [ libXext ]
+    ++ lib.optionals enableGamma [ libXrandr ]
+    ++ lib.optionals (enableDpms || enableGamma || enableScreen) [ libdrm wayland ];
+
+  postInstall = ''
+    mkdir -p $out/bin
+    ln -svT $out/libexec/clightd $out/bin/clightd
+  '';
+
+  meta = with lib; {
+    description = "Linux bus interface that changes screen brightness/temperature";
+    mainProgram = "clightd";
+    homepage = "https://github.com/FedeDP/Clightd";
+    platforms = platforms.linux;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [
+      eadwu
+    ];
+  };
+}
diff --git a/pkgs/by-name/cl/clight/package.nix b/pkgs/by-name/cl/clight/package.nix
new file mode 100644
index 000000000000..3f3ea2416d89
--- /dev/null
+++ b/pkgs/by-name/cl/clight/package.nix
@@ -0,0 +1,53 @@
+{ lib, stdenv, fetchFromGitHub
+, dbus, cmake, pkg-config, bash-completion
+, gsl, popt, clightd, systemd, libconfig, libmodule
+, withGeoclue ? true, geoclue2
+, withUpower ? true, upower }:
+
+stdenv.mkDerivation rec {
+  pname = "clight";
+  version = "4.11";
+
+  src = fetchFromGitHub {
+    owner = "FedeDP";
+    repo = "Clight";
+    rev = version;
+    sha256 = "sha256-Fu38HRP83Yn2jsq9xnCWOXNlV/0hJKD1/cOOp3EV45Q=";
+  };
+
+  nativeBuildInputs = [
+    dbus
+    cmake
+    pkg-config
+    bash-completion
+  ];
+
+  buildInputs = [
+    gsl
+    popt
+    upower
+    clightd
+    systemd
+    geoclue2
+    libconfig
+    libmodule
+  ] ++ lib.optional withGeoclue geoclue2
+    ++ lib.optional withUpower upower;
+
+  cmakeFlags = [
+    "-DSESSION_BUS_DIR=${placeholder "out"}/share/dbus-1/services"
+    "-DBASH_COMPLETIONS_DIR=${placeholder "out"}/share/bash-completions/completions"
+    "-DZSH_COMPLETIONS_DIR=${placeholder "out"}/share/zsh/site-functions"
+  ];
+
+  meta = with lib; {
+    description = "C daemon that turns your webcam into a light sensor";
+    homepage = "https://github.com/FedeDP/Clight";
+    platforms = platforms.linux;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [
+      eadwu
+    ];
+    mainProgram = "clight";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3b5e37858fb9..2880c96a39f9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13622,7 +13622,6 @@ with pkgs;
 
   cligh = python3Packages.callPackage ../development/tools/github/cligh { };
 
-  clight = callPackage ../applications/misc/clight { };
 
   clight-gui = libsForQt5.callPackage ../applications/misc/clight/clight-gui.nix { };
 
