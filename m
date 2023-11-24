From: "Jake Arkinstall" <65358059+jake-arkinstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] wfview: init at master
Date: Fri, 24 Nov 2023 17:42:25 +0000
Message-ID: <269686.patch.44984c9eb28d@nixpkgs.nixlore.dev>
In-Reply-To: <269686@nixpkgs.nixlore.dev>
References: <269686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269686/commits/44984c9eb28dead78f69a1d5f5facb264673e7ea
X-GitHub-Login: jake-arkinstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wfview is a handy application for Icom radio tranceiver users. It serves as
an open-source alternative to Icom's proprietary application. The
install process is designed for ubuntu-like systems so I have added a
nix install approach.
---
 pkgs/applications/radio/wfview/default.nix    | 66 +++++++++++++++++++
 .../radio/wfview/remove-syscalls.patch        | 38 +++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 106 insertions(+)
 create mode 100644 pkgs/applications/radio/wfview/default.nix
 create mode 100644 pkgs/applications/radio/wfview/remove-syscalls.patch

diff --git a/pkgs/applications/radio/wfview/default.nix b/pkgs/applications/radio/wfview/default.nix
new file mode 100644
index 000000000000..52ffebe870ef
--- /dev/null
+++ b/pkgs/applications/radio/wfview/default.nix
@@ -0,0 +1,66 @@
+{ stdenv, lib, fetchFromGitLab, qcustomplot, qt5, libopus, eigen, portaudio
+, rtaudio, hidapi, udev, pulseaudio }:
+stdenv.mkDerivation {
+  name = "wfview";
+  src = fetchFromGitLab {
+    owner = "eliggett";
+    repo = "wfview";
+    rev = "b68874d32878278e6e84668aaa44534255e7e1f5";
+    sha256 = "fCb7KSHv7J8DHfr4KYUeaR1lbqaI6IYTvU2O8/iejuQ=";
+  };
+  patches = [ ./remove-syscalls.patch ];
+  nativeBuildInputs = [ qt5.qmake qt5.wrapQtAppsHook ];
+  buildInputs = [
+    qcustomplot
+    qt5.qtserialport
+    qt5.qtmultimedia
+    qt5.qtgamepad
+    libopus
+    eigen
+    portaudio
+    rtaudio
+    hidapi
+    udev
+    pulseaudio
+  ];
+  preConfigure = ''
+    # wfview requires building from a subdirectory due to
+    # use of relative paths
+    mkdir -p build;
+    cd build;
+  '';
+  postInstall = ''
+    mkdir -p $out/usr/share/applications;
+    mkdir -p $out/usr/share/icons/hicolor/256x256/apps;
+    mkdir -p $out/usr/share/metainfo;
+    mkdir -p $out/usr/share/wfview/stylesheets;
+    cp $src/resources/wfview.desktop $out/usr/share/applications;
+    cp $src/resources/wfview.png $out/usr/share/icons/hicolor/256x256/apps;
+    cp $src/resources/org.wfview.wfview.metainfo.xml $out/usr/share/metainfo;
+    cp -r $src/qdarkstyle $out/usr/share/wfview/stylesheets;
+  '';
+  qmakeFlags = [ "../wfview.pro" ];
+  meta = with lib; {
+    homepage = "https://wfview.org/";
+    description =
+      "A program that allows many modern Icom ham radio transceivers to be controlled via a computer";
+    license = licenses.gpl3;
+
+    longDescription = ''
+      wfview is a program that allows many modern Icom ham radio transceivers
+       (such as the IC-7300, IC-9700, IC-7610, IC-R8600, the IC-705, and many others)
+       to be controlled via a computer. wfview shows the gorgeous spectrum display on
+       whatever display is connected, including projectors, touch screens, and TVs.
+       wfview allows for full radio control from a computer keyboard and basic control
+       from a numeric keypad. wfview can run on hardware ranging from the $35 Raspberry
+       Pi to laptops to desktops. wfview runs on recent versions of Linux, macOS,
+       and Windows. wfview supports rig control over ethernet/wifi as well as over
+       the traditional USB serial CIV bus. wfview also allows older radios to be
+       accessed over the internet, for full control and low-latency audio streaming.
+    '';
+
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ jake-arkinstall ];
+  };
+}
+
diff --git a/pkgs/applications/radio/wfview/remove-syscalls.patch b/pkgs/applications/radio/wfview/remove-syscalls.patch
new file mode 100644
index 000000000000..b122853b4683
--- /dev/null
+++ b/pkgs/applications/radio/wfview/remove-syscalls.patch
@@ -0,0 +1,38 @@
+diff --git a/wfview.pro b/wfview.pro
+index bd9062e..5f0671f 100644
+--- a/wfview.pro
++++ b/wfview.pro
+@@ -100,9 +100,7 @@ macx:QMAKE_INFO_PLIST = ../wfview/resources/Info.plist
+
+ QMAKE_TARGET_BUNDLE_PREFIX = org.wfview
+
+-!win32:DEFINES += HOST=\\\"`hostname`\\\" UNAME=\\\"`whoami`\\\"
+-
+-!win32:DEFINES += GITSHORT="\\\"$(shell git -C \"$$PWD\" rev-parse --short HEAD)\\\""
++!win32:DEFINES += HOST=\\\"nixos\\\" UNAME=\\\"nix\\\" GITSHORT=\\\"0.0\\\"
+ win32:DEFINES += GITSHORT=\\\"$$system(git -C $$PWD rev-parse --short HEAD)\\\"
+
+ win32:DEFINES += HOST=\\\"wfview.org\\\"
+@@ -143,9 +141,7 @@ macx:LIBS += -framework CoreAudio -framework CoreFoundation -lpthread -lopus
+ # CONFIG(release, debug|release):DEFINES += QT_NO_DEBUG_OUTPUT
+
+ CONFIG(debug, release|debug) {
+-  linux:LIBS += $$system("/sbin/ldconfig -p | awk '/libQCustomPlotd.so/ {print \"-lQCustomPlotd\"}'")
+-  linux:LIBS += $$system("/sbin/ldconfig -p | awk '/libqcustomplotd2.so/ {print \"-lqcustomplotd2\"}'")
+-  linux:LIBS += $$system("/sbin/ldconfig -p | awk '/libqcustomplotd.so/ {print \"-lqcustomplotd\"}'")
++  linux:LIBS += -lqCustomPlot
+   macos:LIBS += -lqcustomplotd
+   win32:LIBS += -lqcustomplotd2
+   win32 {
+@@ -174,10 +170,8 @@ CONFIG(debug, release|debug) {
+     }
+   }
+ } else {
+-  linux:LIBS += $$system("/sbin/ldconfig -p | awk '/libQCustomPlot.so/ {print \"-lQCustomPlot\"}'")
+-  linux:LIBS += $$system("/sbin/ldconfig -p | awk '/libqcustomplot2.so/ {print \"-lqcustomplot2\"}'")
+-  linux:LIBS += $$system("/sbin/ldconfig -p | awk '/libqcustomplot.so/ {print \"-lqcustomplot\"}'")
+   macos:LIBS += -lqcustomplot
++  linux:LIBS += -lQCustomPlot
+   win32:LIBS += -lqcustomplot2
+   win32 {
+     contains(QMAKE_TARGET.arch, x86_64) {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 12bc8a304d4c..255584db3553 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31853,6 +31853,8 @@ with pkgs;
 
   welle-io = libsForQt5.callPackage ../applications/radio/welle-io { };
 
+  wfview = callPackage ../applications/radio/wfview { };
+
   wireshark = qt6Packages.callPackage ../applications/networking/sniffers/wireshark {
     inherit (darwin.apple_sdk_11_0.frameworks) ApplicationServices SystemConfiguration;
     libpcap = libpcap.override { withBluez = stdenv.isLinux; };
