From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages: Gear 24.08 -> 24.12
Date: Thu, 12 Dec 2024 13:09:43 +0000
Message-ID: <364590.patch.bf019896f7e4@nixpkgs.nixlore.dev>
In-Reply-To: <364590@nixpkgs.nixlore.dev>
References: <364590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364590/commits/bf019896f7e4973f3f7fefbed678037236513d2c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scripts/kde/collect-missing-deps.py       |    1 +
 pkgs/kde/default.nix                          |    2 -
 pkgs/kde/gear/akonadi-notes/default.nix       |    4 -
 pkgs/kde/gear/akonadi-search/default.nix      |    2 +-
 pkgs/kde/gear/angelfish/default.nix           |    2 +-
 pkgs/kde/gear/calligra/default.nix            |   71 +
 pkgs/kde/gear/cantor/default.nix              |   29 +-
 pkgs/kde/gear/default.nix                     |    3 +-
 .../optional-runtime-dependencies.patch       |   18 +-
 pkgs/kde/gear/kalk/default.nix                |    2 -
 .../gear/kdenetwork-filesharing/default.nix   |    3 +-
 .../kdenetwork-filesharing/samba-hint.patch   |   29 +-
 pkgs/kde/gear/kdepim-addons/default.nix       |    2 +-
 pkgs/kde/gear/kmix/default.nix                |   16 +-
 pkgs/kde/gear/koko/default.nix                |    6 +-
 .../koko/optional-runtime-dependencies.patch  |   13 +
 pkgs/kde/gear/krdc/default.nix                |    7 +-
 pkgs/kde/gear/kunifiedpush/default.nix        |   17 +
 pkgs/kde/gear/kwave/default.nix               |   38 +-
 pkgs/kde/gear/marble/default.nix              |   45 +-
 pkgs/kde/generated/dependencies.json          |  111 +-
 pkgs/kde/generated/licenses.json              |   55 +-
 pkgs/kde/generated/projects.json              |   32 +-
 pkgs/kde/generated/sources/gear.json          | 1509 +++++++++--------
 pkgs/kde/lib/mk-kde-derivation.nix            |    1 +
 pkgs/kde/misc/calligra/default.nix            |   76 -
 pkgs/kde/misc/kunifiedpush/default.nix        |   31 -
 27 files changed, 1167 insertions(+), 958 deletions(-)
 delete mode 100644 pkgs/kde/gear/akonadi-notes/default.nix
 create mode 100644 pkgs/kde/gear/calligra/default.nix
 create mode 100644 pkgs/kde/gear/koko/optional-runtime-dependencies.patch
 create mode 100644 pkgs/kde/gear/kunifiedpush/default.nix
 delete mode 100644 pkgs/kde/misc/calligra/default.nix
 delete mode 100644 pkgs/kde/misc/kunifiedpush/default.nix

diff --git a/maintainers/scripts/kde/collect-missing-deps.py b/maintainers/scripts/kde/collect-missing-deps.py
index bb2070ffe87b..d7e3ec899bb1 100755
--- a/maintainers/scripts/kde/collect-missing-deps.py
+++ b/maintainers/scripts/kde/collect-missing-deps.py
@@ -26,6 +26,7 @@ OK_MISSING_BY_PACKAGE = {
         "Python3",  # only used for license checks
     },
     "discover": {
+        "ApkQt",  # we don't have APK (duh)
         "rpm-ostree-1",  # we don't have rpm-ostree (duh)
         "Snapd",  # we don't have snaps and probably never will
         "packagekitqt6",  # intentionally disabled
diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index f5092b6da53d..515862d10f92 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -68,7 +68,6 @@ let
         selenium-webdriver-at-spi = null; # Used for integration tests that we don't run, stub
 
         alpaka = self.callPackage ./misc/alpaka { };
-        calligra = self.callPackage ./misc/calligra { };
         kdiagram = self.callPackage ./misc/kdiagram { };
         kdevelop-pg-qt = self.callPackage ./misc/kdevelop-pg-qt { };
         kdsoap-ws-discovery-client = self.callPackage ./misc/kdsoap-ws-discovery-client { };
@@ -77,7 +76,6 @@ let
         kio-fuse = self.callPackage ./misc/kio-fuse { };
         klevernotes = self.callPackage ./misc/klevernotes { };
         ktextaddons = self.callPackage ./misc/ktextaddons { };
-        kunifiedpush = self.callPackage ./misc/kunifiedpush { };
         kup = self.callPackage ./misc/kup { };
         marknote = self.callPackage ./misc/marknote { };
         mpvqt = self.callPackage ./misc/mpvqt { };
diff --git a/pkgs/kde/gear/akonadi-notes/default.nix b/pkgs/kde/gear/akonadi-notes/default.nix
deleted file mode 100644
index 01f572f8fb90..000000000000
--- a/pkgs/kde/gear/akonadi-notes/default.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-{ mkKdeDerivation }:
-mkKdeDerivation {
-  pname = "akonadi-notes";
-}
diff --git a/pkgs/kde/gear/akonadi-search/default.nix b/pkgs/kde/gear/akonadi-search/default.nix
index 04a79eae8e69..c8fa895676a0 100644
--- a/pkgs/kde/gear/akonadi-search/default.nix
+++ b/pkgs/kde/gear/akonadi-search/default.nix
@@ -7,7 +7,7 @@
   cargo,
   rustc,
   # provided as callPackage input to enable easier overrides through overlays
-  cargoHash ? "sha256-9cwNQSw0ueWyyL/qgWXXqIRsi4Lk/DX48CIbvQFNgP8=",
+  cargoHash ? "sha256-0lGK71Xk2p/mtOKnoyCtLzvjZKdVFNTz8eP/xg1RBC0=",
 }:
 mkKdeDerivation rec {
   pname = "akonadi-search";
diff --git a/pkgs/kde/gear/angelfish/default.nix b/pkgs/kde/gear/angelfish/default.nix
index b535a36e1786..ac587aadf129 100644
--- a/pkgs/kde/gear/angelfish/default.nix
+++ b/pkgs/kde/gear/angelfish/default.nix
@@ -8,7 +8,7 @@
   cargo,
   rustc,
   # provided as callPackage input to enable easier overrides through overlays
-  cargoHash ? "sha256-gE3wrRI8TaiA6LNqyrpEuw8ALnprGjzWQduCckG1Eo0=",
+  cargoHash ? "sha256-xF0tqJ//BacdfyCYvCuhg7bEjQh/RadBrRDfSVGdGXE=",
   qcoro,
 }:
 mkKdeDerivation rec {
diff --git a/pkgs/kde/gear/calligra/default.nix b/pkgs/kde/gear/calligra/default.nix
new file mode 100644
index 000000000000..6cbdeb223aa4
--- /dev/null
+++ b/pkgs/kde/gear/calligra/default.nix
@@ -0,0 +1,71 @@
+{
+  mkKdeDerivation,
+  lib,
+  boost,
+  eigen,
+  gsl,
+  imath,
+  libetonyek,
+  libgit2,
+  libodfgen,
+  librevenge,
+  libvisio,
+  libwpd,
+  libwpg,
+  libwps,
+  okular,
+  perl,
+  pkg-config,
+  poppler,
+  qtkeychain,
+  qtsvg,
+  qtwebengine,
+  shared-mime-info,
+}:
+
+mkKdeDerivation {
+  pname = "calligra";
+
+  extraBuildInputs = [
+    boost
+    eigen
+    gsl
+    imath
+    libetonyek
+    libgit2
+    libodfgen
+    librevenge
+    libvisio
+    libwpd
+    libwpg
+    libwps
+    okular
+    poppler
+    qtkeychain
+    qtsvg
+    qtwebengine
+  ];
+
+  extraNativeBuildInputs = [
+    perl
+    pkg-config
+    shared-mime-info
+  ];
+
+  # Recommended by the upstream packaging instructions. RELEASE_BUILD disables
+  # unmaintained components, like Braindump, from being built, and KDE_NO_DEBUG_OUTPUT
+  # is supposed to improve performance in the finished package.
+  extraCmakeFlags = [
+    (lib.cmakeBool "RELEASE_BUILD" true)
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-DKDE_NO_DEBUG_OUTPUT")
+  ];
+
+  meta = {
+    maintainers = with lib.maintainers; [
+      ebzzry
+      zraexy
+      sigmasquadron
+    ];
+    mainProgram = "calligralauncher";
+  };
+}
diff --git a/pkgs/kde/gear/cantor/default.nix b/pkgs/kde/gear/cantor/default.nix
index 80d11e576a98..6269359ae178 100644
--- a/pkgs/kde/gear/cantor/default.nix
+++ b/pkgs/kde/gear/cantor/default.nix
@@ -1,11 +1,34 @@
 {
   mkKdeDerivation,
+
+  pkg-config,
   shared-mime-info,
+
+  qtsvg,
+  qttools,
+  qtwebengine,
+
+  libqalculate,
+  libspectre,
+  luajit,
+  poppler,
 }:
 mkKdeDerivation {
   pname = "cantor";
 
-  extraNativeBuildInputs = [ shared-mime-info ];
-  # FIXME(qt5)
-  meta.broken = true;
+  extraNativeBuildInputs = [
+    pkg-config
+    shared-mime-info
+  ];
+  extraBuildInputs = [
+    qtsvg
+    qttools
+    qtwebengine
+
+    libqalculate
+    libspectre
+    luajit
+    poppler
+    # FIXME: can't find R, Julia - if anyone needs this, feel free to investigate
+  ];
 }
diff --git a/pkgs/kde/gear/default.nix b/pkgs/kde/gear/default.nix
index c296c82a8d9e..ce0cadba3dd2 100644
--- a/pkgs/kde/gear/default.nix
+++ b/pkgs/kde/gear/default.nix
@@ -7,7 +7,6 @@
   akonadi-contacts = callPackage ./akonadi-contacts { };
   akonadi-import-wizard = callPackage ./akonadi-import-wizard { };
   akonadi-mime = callPackage ./akonadi-mime { };
-  akonadi-notes = callPackage ./akonadi-notes { };
   akonadi-search = callPackage ./akonadi-search { };
   akonadiconsole = callPackage ./akonadiconsole { };
   akregator = callPackage ./akregator { };
@@ -26,6 +25,7 @@
   bovo = callPackage ./bovo { };
   calendarsupport = callPackage ./calendarsupport { };
   calindori = callPackage ./calindori { };
+  calligra = callPackage ./calligra { };
   cantor = callPackage ./cantor { };
   cervisia = callPackage ./cervisia { };
   colord-kde = callPackage ./colord-kde { };
@@ -192,6 +192,7 @@
   ktuberling = callPackage ./ktuberling { };
   kturtle = callPackage ./kturtle { };
   kubrick = callPackage ./kubrick { };
+  kunifiedpush = callPackage ./kunifiedpush { };
   kwalletmanager = callPackage ./kwalletmanager { };
   kwave = callPackage ./kwave { };
   kweather = callPackage ./kweather { };
diff --git a/pkgs/kde/gear/itinerary/optional-runtime-dependencies.patch b/pkgs/kde/gear/itinerary/optional-runtime-dependencies.patch
index 004122fab4c8..c82a3bf1ffe3 100644
--- a/pkgs/kde/gear/itinerary/optional-runtime-dependencies.patch
+++ b/pkgs/kde/gear/itinerary/optional-runtime-dependencies.patch
@@ -1,15 +1,13 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 55ae3280..cac86220 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -85,8 +85,8 @@ ecm_find_qmlmodule(QtPositioning 6.0)
- ecm_find_qmlmodule(org.kde.kitemmodels 5.245)
- ecm_find_qmlmodule(org.kde.prison 5.245)
- ecm_find_qmlmodule(org.kde.prison.scanner 5.245)
--ecm_find_qmlmodule(org.kde.kosmindoormap 24.02 REQUIRED)
--ecm_find_qmlmodule(org.kde.kopeninghours 24.02 REQUIRED)
-+ecm_find_qmlmodule(org.kde.kosmindoormap 24.02)
-+ecm_find_qmlmodule(org.kde.kopeninghours 24.02)
+@@ -80,8 +80,8 @@ ecm_find_qmlmodule(QtPositioning 6.0)
+ ecm_find_qmlmodule(org.kde.kitemmodels ${KF_MIN_VERSION})
+ ecm_find_qmlmodule(org.kde.prison ${KF_MIN_VERSION})
+ ecm_find_qmlmodule(org.kde.prison.scanner ${KF_MIN_VERSION})
+-ecm_find_qmlmodule(org.kde.kosmindoormap ${GEAR_MIN_VERSION} REQUIRED)
+-ecm_find_qmlmodule(org.kde.kopeninghours ${GEAR_MIN_VERSION} REQUIRED)
++ecm_find_qmlmodule(org.kde.kosmindoormap ${GEAR_MIN_VERSION})
++ecm_find_qmlmodule(org.kde.kopeninghours ${GEAR_MIN_VERSION})
  
  # runtime dependencies are build-time dependencies on Android
  if (ANDROID)
diff --git a/pkgs/kde/gear/kalk/default.nix b/pkgs/kde/gear/kalk/default.nix
index 6f339fe609dd..945269735e0a 100644
--- a/pkgs/kde/gear/kalk/default.nix
+++ b/pkgs/kde/gear/kalk/default.nix
@@ -1,7 +1,6 @@
 {
   mkKdeDerivation,
   qtdeclarative,
-  kirigami-addons,
   pkg-config,
   bison,
   flex,
@@ -19,7 +18,6 @@ mkKdeDerivation {
   ];
   extraBuildInputs = [
     qtdeclarative
-    kirigami-addons
     gmp
     mpfr
     libqalculate
diff --git a/pkgs/kde/gear/kdenetwork-filesharing/default.nix b/pkgs/kde/gear/kdenetwork-filesharing/default.nix
index 86089c92ced1..4127b9c24f94 100644
--- a/pkgs/kde/gear/kdenetwork-filesharing/default.nix
+++ b/pkgs/kde/gear/kdenetwork-filesharing/default.nix
@@ -16,8 +16,7 @@ mkKdeDerivation {
       usermod = lib.getExe' shadow "usermod";
     })
 
-    # Provide a better looking and more NixOS specific Samba hint
-    # Proposed upstream: https://invent.kde.org/network/kdenetwork-filesharing/-/merge_requests/56
+    # Provide a more NixOS specific Samba hint
     ./samba-hint.patch
   ];
 
diff --git a/pkgs/kde/gear/kdenetwork-filesharing/samba-hint.patch b/pkgs/kde/gear/kdenetwork-filesharing/samba-hint.patch
index 0849639fc49f..e340fafb2040 100644
--- a/pkgs/kde/gear/kdenetwork-filesharing/samba-hint.patch
+++ b/pkgs/kde/gear/kdenetwork-filesharing/samba-hint.patch
@@ -1,34 +1,11 @@
-diff --git a/samba/filepropertiesplugin/qml/MissingSambaPage.qml b/samba/filepropertiesplugin/qml/MissingSambaPage.qml
-index 327c4a7..9e2eba7 100644
 --- a/samba/filepropertiesplugin/qml/MissingSambaPage.qml
 +++ b/samba/filepropertiesplugin/qml/MissingSambaPage.qml
-@@ -6,20 +6,17 @@
- import QtQuick 2.12
- import QtQuick.Controls 2.5 as QQC2
- import QtQuick.Layouts 1.14
--import org.kde.kirigami 2.4 as Kirigami
--import org.kde.filesharing.samba 1.0 as Samba
-+import org.kde.kirigami as Kirigami
+@@ -16,7 +16,7 @@ Item {
+ 
+         icon.name: "dialog-error"
  
- // When built without packagekit we cannot do auto-installation.
--ColumnLayout {
--    QQC2.Label {
--        Layout.alignment: Qt.AlignHCenter
--        Layout.fillWidth: true
 -        text: xi18nc("@info", "The <application>Samba</application> file sharing service must be installed before folders can be shared.")
 -        explanation: i18n("Because this distro does not include PackageKit, we cannot show you a nice \"Install it\" button, and you will have to use your package manager to install the <command>samba</command> server package manually.")
--        wrapMode: Text.Wrap
--    }
--    Item {
--        Layout.alignment: Qt.AlignHCenter
--        Layout.fillHeight: true // space everything up
-+Item {
-+    Kirigami.PlaceholderMessage {
-+        anchors.centerIn: parent
-+        width: parent.width - (Kirigami.Units.largeSpacing * 4)
-+
-+        icon.name: "dialog-error"
-+
 +        text: xi18nc("@info", "File sharing service unavailable")
 +        explanation: i18n("Please enable the `services.samba.enable` and `services.samba.usershares.enable` options in your NixOS configuration.")
      }
diff --git a/pkgs/kde/gear/kdepim-addons/default.nix b/pkgs/kde/gear/kdepim-addons/default.nix
index f45370fc1426..2c10927106f3 100644
--- a/pkgs/kde/gear/kdepim-addons/default.nix
+++ b/pkgs/kde/gear/kdepim-addons/default.nix
@@ -8,7 +8,7 @@
   corrosion,
   alpaka,
   # provided as callPackage input to enable easier overrides through overlays
-  cargoHash ? "sha256-2t4i7lTJxVNjsU5eO6svadZBIerSyXt6BMScpEl119s=",
+  cargoHash ? "sha256-5RPNVw2oYbe4U1rweYArK8G/8XoTRpgbwq6OYkaZnZk=",
 }:
 mkKdeDerivation rec {
   pname = "kdepim-addons";
diff --git a/pkgs/kde/gear/kmix/default.nix b/pkgs/kde/gear/kmix/default.nix
index 8c6e1a3c4b81..9b9c8bc0076d 100644
--- a/pkgs/kde/gear/kmix/default.nix
+++ b/pkgs/kde/gear/kmix/default.nix
@@ -1,6 +1,16 @@
-{ mkKdeDerivation }:
+{
+  mkKdeDerivation,
+
+  alsa-lib,
+  libcanberra,
+  libpulseaudio,
+}:
 mkKdeDerivation {
   pname = "kmix";
-  # FIXME(qt5)
-  meta.broken = true;
+
+  extraBuildInputs = [
+    alsa-lib
+    libcanberra
+    libpulseaudio
+  ];
 }
diff --git a/pkgs/kde/gear/koko/default.nix b/pkgs/kde/gear/koko/default.nix
index e823a6cff139..613f2981fe52 100644
--- a/pkgs/kde/gear/koko/default.nix
+++ b/pkgs/kde/gear/koko/default.nix
@@ -6,7 +6,6 @@
   qtpositioning,
   qtsvg,
   exiv2,
-  kirigami-addons,
 }:
 let
   # URLs snapshotted through
@@ -34,13 +33,16 @@ mkKdeDerivation {
     ln -s ${cities1000} src/cities1000.zip
   '';
 
+  patches = [
+    ./optional-runtime-dependencies.patch
+  ];
+
   extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [
     qtmultimedia
     qtpositioning
     qtsvg
     exiv2
-    kirigami-addons
   ];
   meta.mainProgram = "koko";
 }
diff --git a/pkgs/kde/gear/koko/optional-runtime-dependencies.patch b/pkgs/kde/gear/koko/optional-runtime-dependencies.patch
new file mode 100644
index 000000000000..9bd628145acf
--- /dev/null
+++ b/pkgs/kde/gear/koko/optional-runtime-dependencies.patch
@@ -0,0 +1,13 @@
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -76,8 +76,8 @@ set_package_properties(KF6Kirigami PROPERTIES
+     TYPE RUNTIME
+ )
+ 
+-ecm_find_qmlmodule(org.kde.kirigamiaddons.formcard REQUIRED)
+-ecm_find_qmlmodule(org.kde.kirigamiaddons.delegates REQUIRED)
++ecm_find_qmlmodule(org.kde.kirigamiaddons.formcard)
++ecm_find_qmlmodule(org.kde.kirigamiaddons.delegates)
+ 
+ find_package(KF6KirigamiAddons)
+ set_package_properties(KF6KirigamiAddons PROPERTIES
diff --git a/pkgs/kde/gear/krdc/default.nix b/pkgs/kde/gear/krdc/default.nix
index f54d12364497..301b214f280d 100644
--- a/pkgs/kde/gear/krdc/default.nix
+++ b/pkgs/kde/gear/krdc/default.nix
@@ -1,6 +1,7 @@
 {
   mkKdeDerivation,
   pkg-config,
+  shared-mime-info,
   qtwayland,
   libssh,
   libvncserver,
@@ -9,7 +10,11 @@
 mkKdeDerivation {
   pname = "krdc";
 
-  extraNativeBuildInputs = [ pkg-config ];
+  extraNativeBuildInputs = [
+    pkg-config
+    shared-mime-info
+  ];
+
   extraBuildInputs = [
     qtwayland
     libssh
diff --git a/pkgs/kde/gear/kunifiedpush/default.nix b/pkgs/kde/gear/kunifiedpush/default.nix
new file mode 100644
index 000000000000..ccecbca0f2a3
--- /dev/null
+++ b/pkgs/kde/gear/kunifiedpush/default.nix
@@ -0,0 +1,17 @@
+{
+  mkKdeDerivation,
+  qtwebsockets,
+  kdeclarative,
+  kpackage,
+}:
+mkKdeDerivation {
+  pname = "kunifiedpush";
+
+  extraBuildInputs = [
+    qtwebsockets
+    kdeclarative
+    kpackage
+  ];
+
+  meta.mainProgram = "kunifiedpush-distributor";
+}
diff --git a/pkgs/kde/gear/kwave/default.nix b/pkgs/kde/gear/kwave/default.nix
index 0c0fa7aca5ac..e7fbff9937ca 100644
--- a/pkgs/kde/gear/kwave/default.nix
+++ b/pkgs/kde/gear/kwave/default.nix
@@ -1,6 +1,38 @@
-{ mkKdeDerivation }:
+{
+  mkKdeDerivation,
+  pkg-config,
+
+  qtmultimedia,
+
+  alsa-lib,
+  audiofile,
+  fftw,
+  flac,
+  id3lib,
+  libogg,
+  libopus,
+  libmad,
+  libpulseaudio,
+  libsamplerate,
+  libvorbis,
+}:
 mkKdeDerivation {
   pname = "kwave";
-  # FIXME(qt5)
-  meta.broken = true;
+
+  extraNativeBuildInputs = [ pkg-config ];
+  extraBuildInputs = [
+    qtmultimedia
+
+    alsa-lib
+    audiofile
+    fftw
+    flac
+    id3lib
+    libogg
+    libopus
+    libmad
+    libpulseaudio
+    libsamplerate
+    libvorbis
+  ];
 }
diff --git a/pkgs/kde/gear/marble/default.nix b/pkgs/kde/gear/marble/default.nix
index d2ecc7ae5093..9c3723815d51 100644
--- a/pkgs/kde/gear/marble/default.nix
+++ b/pkgs/kde/gear/marble/default.nix
@@ -1,6 +1,45 @@
-{ mkKdeDerivation }:
+{
+  mkKdeDerivation,
+
+  perl,
+  pkg-config,
+  shared-mime-info,
+
+  qtpositioning,
+  qtsvg,
+  qttools,
+  qtwebengine,
+
+  krunner,
+  libplasma,
+  phonon,
+
+  gpsd,
+  protobuf,
+  shapelib,
+}:
 mkKdeDerivation {
   pname = "marble";
-  # FIXME(qt5)
-  meta.broken = true;
+
+  extraNativeBuildInputs = [
+    perl
+    pkg-config
+    shared-mime-info
+  ];
+
+  extraBuildInputs = [
+    qtpositioning
+    qtsvg
+    qttools
+    qtwebengine
+
+    krunner
+    libplasma
+    phonon
+
+    gpsd
+    # FIXME: libwlocate
+    protobuf
+    shapelib
+  ];
 }
diff --git a/pkgs/kde/generated/dependencies.json b/pkgs/kde/generated/dependencies.json
index 1ac78bdc0813..52e01405accd 100644
--- a/pkgs/kde/generated/dependencies.json
+++ b/pkgs/kde/generated/dependencies.json
@@ -30,6 +30,7 @@
       "kcalendarcore",
       "kcalutils",
       "kcontacts",
+      "kcrash",
       "kdbusaddons",
       "kidentitymanagement",
       "kmailtransport",
@@ -122,7 +123,8 @@
       "kuserfeedback",
       "libkdepim",
       "messagelib",
-      "pimcommon"
+      "pimcommon",
+      "plasma-activities"
     ],
     "alkimia": [
       "extra-cmake-modules",
@@ -139,12 +141,12 @@
     ],
     "alligator": [
       "extra-cmake-modules",
+      "kcolorscheme",
       "kconfig",
       "kcoreaddons",
       "ki18n",
       "kirigami",
       "kirigami-addons",
-      "qqc2-desktop-style",
       "syndication"
     ],
     "alpaka": [
@@ -453,7 +455,6 @@
     "calendarsupport": [
       "akonadi",
       "akonadi-calendar",
-      "akonadi-notes",
       "extra-cmake-modules",
       "kcalendarcore",
       "kcalutils",
@@ -528,6 +529,7 @@
       "threadweaver"
     ],
     "cantor": [
+      "analitza",
       "extra-cmake-modules",
       "karchive",
       "kcompletion",
@@ -630,6 +632,7 @@
       "kidletime",
       "kio",
       "kirigami-addons",
+      "kitemmodels",
       "knewstuff",
       "knotifications",
       "kservice",
@@ -764,7 +767,6 @@
       "extra-cmake-modules",
       "kcalendarcore",
       "kcalutils",
-      "kconfigwidgets",
       "kdiagram",
       "kmime",
       "libkdepim"
@@ -897,6 +899,7 @@
       "extra-cmake-modules",
       "kconfig",
       "kcoreaddons",
+      "kcrash",
       "kdbusaddons",
       "kdoctools",
       "kglobalaccel",
@@ -963,6 +966,7 @@
       "kcalendarcore",
       "kcalutils",
       "kdiagram",
+      "kguiaddons",
       "kidentitymanagement",
       "kldap",
       "kmime",
@@ -1111,7 +1115,19 @@
       "kontactinterface",
       "kuserfeedback",
       "libkdepim",
-      "pimcommon"
+      "pimcommon",
+      "plasma-activities"
+    ],
+    "kaffeine": [
+      "extra-cmake-modules",
+      "kcoreaddons",
+      "kdbusaddons",
+      "ki18n",
+      "kio",
+      "kwidgetsaddons",
+      "kwindowsystem",
+      "kxmlgui",
+      "solid"
     ],
     "kaidan": [
       "extra-cmake-modules",
@@ -1178,6 +1194,7 @@
       "kcoreaddons",
       "ki18n",
       "kirigami",
+      "kirigami-addons",
       "kunitconversion",
       "qqc2-desktop-style"
     ],
@@ -1206,6 +1223,7 @@
       "kconfig",
       "kconfigwidgets",
       "kcoreaddons",
+      "kcrash",
       "kdoctools",
       "ki18n",
       "kio",
@@ -1269,12 +1287,12 @@
     "kapptemplate": [
       "extra-cmake-modules",
       "karchive",
-      "kcompletion",
-      "kconfigwidgets",
       "kcoreaddons",
       "kdoctools",
       "ki18n",
-      "kio"
+      "kio",
+      "kirigami",
+      "kirigami-addons"
     ],
     "karchive": [
       "extra-cmake-modules"
@@ -1284,6 +1302,7 @@
       "kcolorscheme",
       "kconfig",
       "kcoreaddons",
+      "kcrash",
       "ki18n",
       "kirigami",
       "kirigami-addons",
@@ -1303,7 +1322,6 @@
       "kiconthemes",
       "knewstuff",
       "ktexteditor",
-      "ktextwidgets",
       "kuserfeedback",
       "qtkeychain",
       "selenium-webdriver-at-spi"
@@ -1441,6 +1459,7 @@
     ],
     "kcalc": [
       "extra-cmake-modules",
+      "kcolorscheme",
       "kconfigwidgets",
       "kcoreaddons",
       "kcrash",
@@ -1477,6 +1496,7 @@
       "extra-cmake-modules",
       "kconfig",
       "kcoreaddons",
+      "kcrash",
       "kdbusaddons",
       "ki18n",
       "kirigami",
@@ -1552,11 +1572,15 @@
     ],
     "kcron": [
       "extra-cmake-modules",
+      "kauth",
       "kcmutils",
       "kconfigwidgets",
+      "kcoreaddons",
+      "kdeclarative",
       "kdoctools",
       "ki18n",
-      "kio"
+      "kio",
+      "kirigami-addons"
     ],
     "kdav": [
       "extra-cmake-modules",
@@ -1646,6 +1670,7 @@
       "kcompletion",
       "kconfig",
       "kcoreaddons",
+      "kcrash",
       "kdbusaddons",
       "ki18n",
       "kiconthemes",
@@ -1764,7 +1789,9 @@
       "kaddressbook",
       "kcalendarcore",
       "kcalutils",
+      "kcolorscheme",
       "kconfig",
+      "kconfigwidgets",
       "kcontacts",
       "kdbusaddons",
       "kdeclarative",
@@ -1791,6 +1818,7 @@
       "mailimporter",
       "messagelib",
       "pimcommon",
+      "plasma-activities",
       "prison"
     ],
     "kdepim-runtime": [
@@ -1798,7 +1826,6 @@
       "akonadi-calendar",
       "akonadi-contacts",
       "akonadi-mime",
-      "akonadi-notes",
       "extra-cmake-modules",
       "kcalendarcore",
       "kcalutils",
@@ -1819,9 +1846,9 @@
       "knotifications",
       "knotifyconfig",
       "ktextaddons",
-      "ktextwidgets",
       "kwindowsystem",
       "libkgapi",
+      "plasma-activities",
       "qtkeychain"
     ],
     "kdeplasma-addons": [
@@ -2015,6 +2042,7 @@
       "kcmutils",
       "kconfig",
       "kcoreaddons",
+      "kcrash",
       "kdoctools",
       "kio",
       "kjobwidgets",
@@ -2080,6 +2108,7 @@
       "kcodecs",
       "kconfigwidgets",
       "kcoreaddons",
+      "kcrash",
       "kdoctools",
       "ki18n",
       "kiconthemes",
@@ -2150,6 +2179,7 @@
       "extra-cmake-modules",
       "karchive",
       "kcoreaddons",
+      "kcrash",
       "kdoctools",
       "kfilemetadata",
       "ki18n",
@@ -2548,6 +2578,7 @@
     ],
     "kio-gdrive": [
       "extra-cmake-modules",
+      "kaccounts-integration",
       "kdoctools",
       "ki18n",
       "kio",
@@ -2597,6 +2628,7 @@
     "kirigami-gallery": [
       "extra-cmake-modules",
       "kirigami",
+      "kirigami-addons",
       "kitemmodels"
     ],
     "kiriki": [
@@ -2826,7 +2858,6 @@
       "kservice",
       "kstatusnotifieritem",
       "ktextaddons",
-      "ktextwidgets",
       "ktnef",
       "kuserfeedback",
       "kwidgetsaddons",
@@ -2839,6 +2870,7 @@
       "mailcommon",
       "messagelib",
       "pimcommon",
+      "plasma-activities",
       "qtkeychain",
       "sonnet"
     ],
@@ -2865,6 +2897,7 @@
     ],
     "kmenuedit": [
       "extra-cmake-modules",
+      "kcrash",
       "kdbusaddons",
       "kdoctools",
       "kglobalaccel",
@@ -2898,11 +2931,14 @@
       "extra-cmake-modules",
       "kconfig",
       "kconfigwidgets",
+      "kcoreaddons",
+      "kcrash",
       "kdbusaddons",
       "kdoctools",
       "kglobalaccel",
       "ki18n",
       "knotifications",
+      "kstatusnotifieritem",
       "kwidgetsaddons",
       "kwindowsystem",
       "kxmlgui",
@@ -3079,6 +3115,7 @@
       "ki18n",
       "kio",
       "kirigami",
+      "kirigami-addons",
       "knotifications",
       "kquickimageeditor",
       "purpose"
@@ -3117,12 +3154,12 @@
     ],
     "kolourpaint": [
       "extra-cmake-modules",
+      "kcrash",
       "kdoctools",
       "kguiaddons",
       "ki18n",
       "kio",
       "kjobwidgets",
-      "ktextwidgets",
       "kwidgetsaddons",
       "kxmlgui",
       "libksane"
@@ -3243,6 +3280,7 @@
       "extra-cmake-modules",
       "futuresql",
       "kcoreaddons",
+      "kcrash",
       "kdoctools",
       "ki18n",
       "kirigami",
@@ -3298,7 +3336,6 @@
       "akonadi",
       "akonadi-calendar",
       "akonadi-contacts",
-      "akonadi-notes",
       "calendarsupport",
       "eventviews",
       "extra-cmake-modules",
@@ -3307,7 +3344,6 @@
       "kcalutils",
       "kcmutils",
       "kconfig",
-      "kconfigwidgets",
       "kcontacts",
       "kcoreaddons",
       "kcrash",
@@ -3330,7 +3366,8 @@
       "kwindowsystem",
       "kxmlgui",
       "libkdepim",
-      "pimcommon"
+      "pimcommon",
+      "plasma-activities"
     ],
     "kosmindoormap": [
       "extra-cmake-modules",
@@ -3457,6 +3494,7 @@
       "kcmutils",
       "kcompletion",
       "kconfig",
+      "kcrash",
       "kdnssd",
       "ki18n",
       "kiconthemes",
@@ -3473,6 +3511,7 @@
       "extra-cmake-modules",
       "kcmutils",
       "kconfig",
+      "kcrash",
       "kdbusaddons",
       "kpipewire",
       "kstatusnotifieritem"
@@ -3539,6 +3578,7 @@
       "extra-cmake-modules",
       "kconfig",
       "kcoreaddons",
+      "kcrash",
       "kdbusaddons",
       "kdnssd",
       "kdoctools",
@@ -3565,6 +3605,7 @@
     ],
     "kruler": [
       "extra-cmake-modules",
+      "kcrash",
       "kdoctools",
       "ki18n",
       "knotifications",
@@ -3797,6 +3838,7 @@
       "kcompletion",
       "kconfig",
       "kcoreaddons",
+      "kcrash",
       "kdoctools",
       "ki18n",
       "kio",
@@ -3808,6 +3850,7 @@
     "ksystemstats": [
       "extra-cmake-modules",
       "kcoreaddons",
+      "kcrash",
       "kio",
       "libksysguard",
       "solid"
@@ -3831,8 +3874,8 @@
       "breeze-icons",
       "extra-cmake-modules",
       "karchive",
+      "kcolorscheme",
       "kconfig",
-      "kconfigwidgets",
       "kcoreaddons",
       "ki18n",
       "kio",
@@ -3872,6 +3915,7 @@
       "kconfig",
       "kconfigwidgets",
       "kcoreaddons",
+      "kcrash",
       "kdbusaddons",
       "kdoctools",
       "ki18n",
@@ -4102,6 +4146,7 @@
       "extra-cmake-modules",
       "kconfig",
       "kcoreaddons",
+      "kcrash",
       "ki18n",
       "kirigami",
       "kirigami-addons",
@@ -4248,6 +4293,7 @@
     ],
     "libgravatar": [
       "extra-cmake-modules",
+      "kconfigwidgets",
       "pimcommon"
     ],
     "libkcddb": [
@@ -4347,6 +4393,7 @@
     ],
     "libksieve": [
       "extra-cmake-modules",
+      "kcolorscheme",
       "kidentitymanagement",
       "kimap",
       "kmailtransport",
@@ -4450,7 +4497,8 @@
       "mailimporter",
       "messagelib",
       "phonon",
-      "pimcommon"
+      "pimcommon",
+      "plasma-activities"
     ],
     "mailimporter": [
       "akonadi",
@@ -4460,7 +4508,15 @@
       "pimcommon"
     ],
     "marble": [
-      "extra-cmake-modules"
+      "extra-cmake-modules",
+      "kconfig",
+      "kcoreaddons",
+      "kcrash",
+      "ki18n",
+      "kio",
+      "knewstuff",
+      "kparts",
+      "kwallet"
     ],
     "mark": [
       "extra-cmake-modules",
@@ -4575,6 +4631,7 @@
       "kcalutils",
       "kconfigwidgets",
       "kcontacts",
+      "kcrash",
       "kdepim-runtime",
       "kirigami",
       "kirigami-addons",
@@ -4839,7 +4896,6 @@
     ],
     "pim-data-exporter": [
       "akonadi",
-      "akonadi-notes",
       "extra-cmake-modules",
       "kcalendarcore",
       "kcontacts",
@@ -4890,11 +4946,11 @@
       "kparts",
       "kservice",
       "ktextaddons",
-      "ktextwidgets",
       "kwidgetsaddons",
       "kwindowsystem",
       "kxmlgui",
       "libkdepim",
+      "plasma-activities",
       "purpose",
       "sonnet"
     ],
@@ -5409,6 +5465,7 @@
       "kcoreaddons",
       "kguiaddons",
       "ki18n",
+      "kio",
       "knotifications",
       "libksysguard",
       "solid"
@@ -5473,6 +5530,7 @@
       "libkscreen",
       "plasma-activities",
       "plasma-workspace",
+      "selenium-webdriver-at-spi",
       "solid"
     ],
     "powerplant": [
@@ -5702,6 +5760,7 @@
     "skanlite": [
       "extra-cmake-modules",
       "kcoreaddons",
+      "kcrash",
       "kdoctools",
       "ki18n",
       "kio",
@@ -5811,6 +5870,7 @@
       "extra-cmake-modules",
       "kconfig",
       "kcoreaddons",
+      "kcrash",
       "kdbusaddons",
       "kdoctools",
       "kglobalaccel",
@@ -5924,7 +5984,8 @@
       "kwidgetsaddons",
       "kwindowsystem",
       "kxmlgui",
-      "plasma-activities"
+      "plasma-activities",
+      "selenium-webdriver-at-spi"
     ],
     "tellico": [
       "extra-cmake-modules",
@@ -6077,6 +6138,7 @@
       "kconfig",
       "kconfigwidgets",
       "kcoreaddons",
+      "kcrash",
       "ki18n",
       "kiconthemes",
       "kio",
@@ -6136,11 +6198,12 @@
       "akonadi-calendar",
       "extra-cmake-modules",
       "kcoreaddons",
+      "kcrash",
       "ki18n",
       "kontactinterface",
       "krunner",
       "kwindowsystem"
     ]
   },
-  "version": "9fe21091"
+  "version": "c8684032"
 }
\ No newline at end of file
diff --git a/pkgs/kde/generated/licenses.json b/pkgs/kde/generated/licenses.json
index b9ff32e2e483..9d0ae1ea165b 100644
--- a/pkgs/kde/generated/licenses.json
+++ b/pkgs/kde/generated/licenses.json
@@ -58,11 +58,6 @@
     "LGPL-3.0-only",
     "LicenseRef-KDE-Accepted-LGPL"
   ],
-  "akonadi-notes": [
-    "BSD-3-Clause",
-    "CC0-1.0",
-    "LGPL-2.0-or-later"
-  ],
   "akonadi-search": [
     "BSD-3-Clause",
     "CC0-1.0",
@@ -127,6 +122,7 @@
   "arianna": [
     "BSD-2-Clause",
     "BSD-3-Clause",
+    "CC-BY-SA-4.0",
     "CC0-1.0",
     "GPL-2.0-only",
     "GPL-3.0-only",
@@ -144,6 +140,7 @@
     "BSD-2-Clause",
     "CC0-1.0",
     "GPL-2.0-or-later",
+    "LGPL-3.0-only",
     "MIT"
   ],
   "artikulate": [
@@ -304,6 +301,23 @@
     "CC0-1.0",
     "GPL-3.0-or-later"
   ],
+  "calligra": [
+    "BSD-2-Clause",
+    "BSD-3-Clause",
+    "BSD-3-Clauses",
+    "BSL-1.0",
+    "CC0-1.0",
+    "CPL-1.0",
+    "GPL-2.0-only",
+    "GPL-2.0-or-later",
+    "GPL-3.0-only",
+    "GPL-3.0-or-later",
+    "LGPL-2.0-only",
+    "LGPL-2.0-or-later",
+    "LGPL-2.1-only",
+    "LGPL-2.1-or-later",
+    "LicenseRef-KDE-Accepted-GPL"
+  ],
   "cantor": [
     "BSD-3-Clause",
     "CC0-1.0",
@@ -596,10 +610,12 @@
     "GPL-2.0-or-later"
   ],
   "kapptemplate": [
+    "CC-BY-SA-4.0",
     "CC0-1.0",
     "GPL-2.0-only",
     "GPL-2.0-or-later",
     "GPL-3.0-only",
+    "LGPL-2.1-or-later",
     "LicenseRef-KDE-Accepted-GPL"
   ],
   "karchive": [
@@ -610,6 +626,7 @@
   "kasts": [
     "BSD-2-Clause",
     "BSD-3-Clause",
+    "CC-BY-SA-4.0",
     "CC0-1.0",
     "GPL-2.0-only",
     "GPL-2.0-or-later",
@@ -915,11 +932,13 @@
     "BSD-2-Clause",
     "BSD-3-Clause",
     "BSL-1.0",
+    "CC-BY-SA-4.0",
     "CC0-1.0",
     "GPL-2.0-only",
     "GPL-3.0-only",
     "GPL-3.0-or-later",
     "LGPL-3.0-only",
+    "LGPL-3.0-or-later",
     "LicenseRef-KDE-Accepted-GPL",
     "LicenseRef-KDE-Accepted-LGPL",
     "MIT"
@@ -1075,7 +1094,10 @@
     "BSD-3-Clause",
     "CC-BY-SA-4.0",
     "CC0-1.0",
-    "GPL-3.0-or-later"
+    "GPL-3.0-or-later",
+    "LGPL-2.1-only",
+    "LGPL-3.0-only",
+    "LicenseRef-KDE-Accepted-LGPL"
   ],
   "kfilemetadata": [
     "BSD-3-Clause",
@@ -1411,6 +1433,7 @@
     "LGPL-2.1-only",
     "LGPL-2.1-or-later",
     "LGPL-3.0-only",
+    "LGPL-3.0-or-later",
     "LicenseRef-KDE-Accepted-LGPL"
   ],
   "klettres": [
@@ -1745,6 +1768,7 @@
     "BSD-3-Clause",
     "CC0-1.0",
     "LGPL-2.0-or-later",
+    "LGPL-2.1-or-later",
     "MIT",
     "ODbL-1.0"
   ],
@@ -1792,6 +1816,8 @@
   "krfb": [
     "BSD-3-Clause",
     "CC0-1.0",
+    "GPL-2.0-or-later",
+    "GPL-3.0-or-later",
     "LGPL-2.1-only",
     "LGPL-3.0-only",
     "LicenseRef-KDE-Accepted-LGPL"
@@ -1936,7 +1962,8 @@
   ],
   "ktimer": [
     "BSD-3-Clause",
-    "CC0-1.0"
+    "CC0-1.0",
+    "GPL-2.0-or-later"
   ],
   "ktnef": [
     "BSD-3-Clause",
@@ -1981,6 +2008,12 @@
     "CC0-1.0",
     "GPL-2.0-or-later"
   ],
+  "kunifiedpush": [
+    "BSD-2-Clause",
+    "BSD-3-Clause",
+    "CC0-1.0",
+    "LGPL-2.0-or-later"
+  ],
   "kunitconversion": [
     "CC0-1.0",
     "LGPL-2.0-or-later"
@@ -2121,6 +2154,7 @@
     "LGPL-2.0-or-later"
   ],
   "libkcompactdisc": [
+    "BSD-3-Clause",
     "CC0-1.0"
   ],
   "libkdcraw": [
@@ -2274,6 +2308,7 @@
   "marble": [
     "Apache-2.0",
     "BSD-3-Clause",
+    "BSL-1.0",
     "CC0-1.0",
     "GPL-3.0-only",
     "GPL-3.0-or-later",
@@ -2283,6 +2318,7 @@
     "LGPL-3.0-only",
     "LicenseRef-Qt-Commercial",
     "MIT",
+    "ODbL-1.0",
     "Qt-LGPL-exception-1.1"
   ],
   "markdownpart": [
@@ -2461,6 +2497,7 @@
   "pim-data-exporter": [
     "BSD-3-Clause",
     "CC0-1.0",
+    "GFDL-1.2-or-later",
     "GPL-2.0-or-later",
     "LGPL-2.0-or-later"
   ],
@@ -2909,7 +2946,6 @@
   "tokodon": [
     "BSD-2-Clause",
     "BSD-3-Clause",
-    "BSL-1.0",
     "CC0-1.0",
     "GPL-2.0-only",
     "GPL-2.0-or-later",
@@ -2920,7 +2956,8 @@
     "LGPL-2.1-or-later",
     "LGPL-3.0-only",
     "LicenseRef-KDE-Accepted-GPL",
-    "LicenseRef-KDE-Accepted-LGPL"
+    "LicenseRef-KDE-Accepted-LGPL",
+    "MIT"
   ],
   "umbrello": [
     "CC0-1.0",
diff --git a/pkgs/kde/generated/projects.json b/pkgs/kde/generated/projects.json
index e3aa269e5dd0..3307433dd64a 100644
--- a/pkgs/kde/generated/projects.json
+++ b/pkgs/kde/generated/projects.json
@@ -875,6 +875,12 @@
     "project_path": "documentation/docs-krita-org",
     "repo_path": "documentation/docs-krita-org"
   },
+  "documentation-docs-labplot-org": {
+    "description": "Documentation for Labplot",
+    "name": "documentation-docs-labplot-org",
+    "project_path": "documentation/docs-labplot-org",
+    "repo_path": "documentation/docs-labplot-org"
+  },
   "documentation-docs-plasma-mobile-org": {
     "description": "Plasma Mobile documentation based on Sphinx",
     "name": "documentation-docs-plasma-mobile-org",
@@ -1421,6 +1427,12 @@
     "project_path": "playground/edu/kard",
     "repo_path": "education/kard"
   },
+  "karp": {
+    "description": "Simple PDF editor to arrange, merge and improve PDF file(s)",
+    "name": "karp",
+    "project_path": "playground/graphics/karp",
+    "repo_path": "graphics/karp"
+  },
   "kartesio": {
     "description": "Calculate best fit curves with experimental points using regression or neural networks",
     "name": "kartesio",
@@ -1440,7 +1452,7 @@
     "repo_path": "libraries/kasync"
   },
   "kate": {
-    "description": "Modern text editor built on the KDE Frameworks and Qt",
+    "description": "Advanced text editor",
     "name": "kate",
     "project_path": "kde/applications/kate",
     "repo_path": "utilities/kate"
@@ -6185,6 +6197,12 @@
     "project_path": "kde/kdebindings/smoke/smokeqt",
     "repo_path": "unmaintained/smokeqt"
   },
+  "snap-kcm": {
+    "description": "KCM allowing changing permissions which have granted to installed Snap applications.",
+    "name": "snap-kcm",
+    "project_path": "kdereview/snap-kcm",
+    "repo_path": "plasma/snap-kcm"
+  },
   "snap-kf5": {
     "description": "Content Snap for Qt5 and KF5",
     "name": "snap-kf5",
@@ -6431,6 +6449,12 @@
     "project_path": "sysadmin/bugzilla-bot",
     "repo_path": "sysadmin/bugzilla-bot"
   },
+  "sysadmin-ci-images": {
+    "description": "Images for use on the KDE CI System",
+    "name": "sysadmin-ci-images",
+    "project_path": "sysadmin/ci-images",
+    "repo_path": "sysadmin/ci-images"
+  },
   "sysadmin-ci-management": {
     "description": "Contains all management jobs and other data needed to run our Gitlab CI infrastructure.",
     "name": "sysadmin-ci-management",
@@ -6635,6 +6659,12 @@
     "project_path": "sysadmin/neon-sftp-bridge",
     "repo_path": "sysadmin/neon-sftp-bridge"
   },
+  "sysadmin-neon-tooling": {
+    "description": "",
+    "name": "sysadmin-neon-tooling",
+    "project_path": "sysadmin/neon-tooling",
+    "repo_path": "sysadmin/neon-tooling"
+  },
   "sysadmin-projects-api": {
     "description": "",
     "name": "sysadmin-projects-api",
diff --git a/pkgs/kde/generated/sources/gear.json b/pkgs/kde/generated/sources/gear.json
index 700c006d6347..3d428a5349c6 100644
--- a/pkgs/kde/generated/sources/gear.json
+++ b/pkgs/kde/generated/sources/gear.json
@@ -1,1252 +1,1257 @@
 {
   "accessibility-inspector": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/accessibility-inspector-24.08.3.tar.xz",
-    "hash": "sha256-ikrsuKExq9w1hXSvKSiJmagDpdcFvUdQ3kcLqNkHhj4="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/accessibility-inspector-24.12.0.tar.xz",
+    "hash": "sha256-/i1u2cTRSTKcSMMoPzw/UIj8yHatBdNmyoDk3X7yZ0w="
   },
   "akonadi": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/akonadi-24.08.3.tar.xz",
-    "hash": "sha256-lT4cVrjHdWgm7h7sqJHqOhlGZ7QywfX2xOoAxqD8Rms="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/akonadi-24.12.0.tar.xz",
+    "hash": "sha256-ynF1gxnwUptK8O9L8WNSsCPAArn+V4UkyC9Nx/8OmuI="
   },
   "akonadi-calendar": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/akonadi-calendar-24.08.3.tar.xz",
-    "hash": "sha256-UBOhptQzKHFKhsr6ixWlO2TExwMBSTouiV90PH+HPhk="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/akonadi-calendar-24.12.0.tar.xz",
+    "hash": "sha256-36TWAWK8NnL/OnZ0X3J+h7el4Im+a3nzmbDfI5cOumk="
   },
   "akonadi-calendar-tools": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/akonadi-calendar-tools-24.08.3.tar.xz",
-    "hash": "sha256-/nPs2U96d0STaIaEPZasraeECRphKsGMY74UTFLaDr8="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/akonadi-calendar-tools-24.12.0.tar.xz",
+    "hash": "sha256-+1UxyNekxBXgY7xsz2IRVBwf2K4EDw+0dIYWincdEEA="
   },
   "akonadiconsole": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/akonadiconsole-24.08.3.tar.xz",
-    "hash": "sha256-urufCBS9ZdlP4rNPx8gi8jjwldO6GsnmvFKHEm4o2jg="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/akonadiconsole-24.12.0.tar.xz",
+    "hash": "sha256-vwp8o1cbNqUuSTuMPIfzzU9SRd1N8Cy5Uh1MIUjB+x4="
   },
   "akonadi-contacts": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/akonadi-contacts-24.08.3.tar.xz",
-    "hash": "sha256-eoKrHa74XPjS0g82n5mwj4eP0blwYdDyEH05Ai8FMco="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/akonadi-contacts-24.12.0.tar.xz",
+    "hash": "sha256-APLHZevrjEcvIJN9r/NlTh11WwFfDb0a+YF5IMR/gck="
   },
   "akonadi-import-wizard": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/akonadi-import-wizard-24.08.3.tar.xz",
-    "hash": "sha256-EB8UKYWqdqd9g/JR8+1gm+PuqCemnmybQdUNANwaOGs="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/akonadi-import-wizard-24.12.0.tar.xz",
+    "hash": "sha256-5ava/3Iqs101r+9j4SzNyMo31GTbP3Pzg8+DlVf2Qag="
   },
   "akonadi-mime": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/akonadi-mime-24.08.3.tar.xz",
-    "hash": "sha256-S3hE3erZj/Pmhbg15J2+p2AGY4knmyF2DJwjn208ePo="
-  },
-  "akonadi-notes": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/akonadi-notes-24.08.3.tar.xz",
-    "hash": "sha256-eHd7hGiXTmYDGknBY/6QhAW2fg8LrOAwf5Hw9CRv794="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/akonadi-mime-24.12.0.tar.xz",
+    "hash": "sha256-pDV3adau7bFbNWZbO1gbYLnN1bKY4ULToLnTGNa00Mk="
   },
   "akonadi-search": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/akonadi-search-24.08.3.tar.xz",
-    "hash": "sha256-Y5mKH/aV876BZ7/mwmGeEXZfiSJIJS4Fp7zwor3pYGg="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/akonadi-search-24.12.0.tar.xz",
+    "hash": "sha256-FF65scfzI862KBe0ipo6B/om0n49k6Qh1nZ3F7wVf6Q="
   },
   "akregator": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/akregator-24.08.3.tar.xz",
-    "hash": "sha256-eOb4cCubMr+ti6FnUavcrECshtx3Gl9rfpeQZ51c8Bs="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/akregator-24.12.0.tar.xz",
+    "hash": "sha256-SChWX3ikyUOdQZQ+h6s0FUaKYOxJOIOjWWubzXAjDB4="
   },
   "alligator": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/alligator-24.08.3.tar.xz",
-    "hash": "sha256-VD8XpKJgQjeUkICbJqk93b56kk9zPKzzkb2OsbXuirA="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/alligator-24.12.0.tar.xz",
+    "hash": "sha256-sqcDIg8MQWEuK5p7uh+iIVeFm2PJylW8YZllw0HHXiQ="
   },
   "analitza": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/analitza-24.08.3.tar.xz",
-    "hash": "sha256-nwtwY+pfXXwhMdSm3MzTJ10xpJaLpusJIKcMp/yQ1o4="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/analitza-24.12.0.tar.xz",
+    "hash": "sha256-griukUfOoP3hxH91M4tJkoTic80q4qWQK6A2anCXpXU="
   },
   "angelfish": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/angelfish-24.08.3.tar.xz",
-    "hash": "sha256-jh20relCN9mA/ILlPdZNGduZYwHVzfGn9gELKtj+rfQ="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/angelfish-24.12.0.tar.xz",
+    "hash": "sha256-gb6CPswjE4jmbtyD2lBZxdT+WrahOUphaCrjUx0uZco="
   },
   "arianna": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/arianna-24.08.3.tar.xz",
-    "hash": "sha256-d2vSAS0NZlR8VxDhChzXTUsq2rq9/Dd+arsQ8g2xG3w="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/arianna-24.12.0.tar.xz",
+    "hash": "sha256-NsGEW4nnzZO5VB3Hy+TEXNP6W3YyQorkX7qOUYYkXZo="
   },
   "ark": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/ark-24.08.3.tar.xz",
-    "hash": "sha256-PGoQD7uFErj4kXJidGWMUc4Q+TGNTBTbsjgKLGAvMhs="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/ark-24.12.0.tar.xz",
+    "hash": "sha256-qejlClzC5WmHy8F9cV6cKVgVfInMqMIfo7DS+oAtBxI="
   },
   "artikulate": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/artikulate-24.08.3.tar.xz",
-    "hash": "sha256-F5y9OYkvXchRMwEJXXkKFvNceVal0lrYQUlj2UPdjdI="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/artikulate-24.12.0.tar.xz",
+    "hash": "sha256-3A7MYp6mAJJy1uzaEtO6ZKEm9M8wXeaVBfgl62RxWxs="
   },
   "audex": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/audex-24.08.3.tar.xz",
-    "hash": "sha256-3WBag9yPArnelb0m3q7DPkYqhu29obwm1s9PW+xiZZg="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/audex-24.12.0.tar.xz",
+    "hash": "sha256-hoKgeM8nSeubX7rMQ/qhcWZqvVMc8LmNr94ZpxVm7q8="
   },
   "audiocd-kio": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/audiocd-kio-24.08.3.tar.xz",
-    "hash": "sha256-PigOXpnXBT4S4eZfaMfuc4i0H4VWlwn4pXNk/4+4588="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/audiocd-kio-24.12.0.tar.xz",
+    "hash": "sha256-M/KwyVCB8xAvVu3m0LBtD0BfgPc+zrCpFdojoqBLydg="
   },
   "audiotube": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/audiotube-24.08.3.tar.xz",
-    "hash": "sha256-1OciNBLW8+lYzfaLEBqaHTAwOMuTHVlOZmOvcjcFRwc="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/audiotube-24.12.0.tar.xz",
+    "hash": "sha256-MLqSN73QdpRwpQn2QuBIdPBlw5USSvX3Vf/NCc8ilQc="
   },
   "baloo-widgets": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/baloo-widgets-24.08.3.tar.xz",
-    "hash": "sha256-eKVurIpI9FypqfZF+3C1G0s99qdQDMhEP0h0vGvJCd4="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/baloo-widgets-24.12.0.tar.xz",
+    "hash": "sha256-mIkykFKMLYLYUcXHQ+ZKS31Eo4Bc04ozsMXkYuPuthY="
   },
   "blinken": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/blinken-24.08.3.tar.xz",
-    "hash": "sha256-BItKlEQqZ8p2oEEtsPbPf5YoxNWvxDhdfmxoEJrvrrY="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/blinken-24.12.0.tar.xz",
+    "hash": "sha256-wu4lHHthKySrSIeToBb3KoatO0v+9vg30NGCxTVj2ro="
   },
   "bomber": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/bomber-24.08.3.tar.xz",
-    "hash": "sha256-2sEpSqH49Cq6ibXPDBenkQTfr7p/XJFyNWfJBiWDRb8="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/bomber-24.12.0.tar.xz",
+    "hash": "sha256-0LEswhvOGgHIQrZjiXipQoiM4FaU082qOPGoXS3axPo="
   },
   "bovo": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/bovo-24.08.3.tar.xz",
-    "hash": "sha256-4x6+Kc1NRWCncf8tb6NofXIge1BQv4Agzbsrq0bG7Oc="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/bovo-24.12.0.tar.xz",
+    "hash": "sha256-+U3Tudd0l8PwBlWI1e+Wr/6ybefLsfheECEUD86u6Us="
   },
   "calendarsupport": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/calendarsupport-24.08.3.tar.xz",
-    "hash": "sha256-KldhJSpAEx1asGhGf4C+7Z0Scvs4UoMJZijkNvqBsLQ="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/calendarsupport-24.12.0.tar.xz",
+    "hash": "sha256-KSAQXA1IBn7YvTK/0Sbnhoqb3TGrnJ6WrQAvCjZs8h4="
   },
   "calindori": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/calindori-24.08.3.tar.xz",
-    "hash": "sha256-fadB1lggM7SMS3tyRVGcgPko73CO6Xbbuu+3aWRJcqE="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/calindori-24.12.0.tar.xz",
+    "hash": "sha256-G6QD8wVT+McSz17rCUj66WvegK9dnnh13xpFu+WEwLs="
+  },
+  "calligra": {
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/calligra-24.12.0.tar.xz",
+    "hash": "sha256-cbifHoEhuPiO5DN2rPfLeojLbZoHjouj8QI4n5ofYJc="
   },
   "cantor": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/cantor-24.08.3.tar.xz",
-    "hash": "sha256-ViH2WmIHApxWlOH89IsfG/euazg3fqH/ESP51A9FyUw="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/cantor-24.12.0.tar.xz",
+    "hash": "sha256-PDJ6Mzd+DNaJWTa0OPszoc6idLo5S5l/sAAqgNJz8zc="
   },
   "cervisia": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/cervisia-24.08.3.tar.xz",
-    "hash": "sha256-NvYFCNEGtVy2zwxgIPOAybSUH1pdBv0oXud2vNMRuWk="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/cervisia-24.12.0.tar.xz",
+    "hash": "sha256-qInH2MQ0/wNC/FIsaZlD8tkwGIiqQOj+J6rML90jggs="
   },
   "colord-kde": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/colord-kde-24.08.3.tar.xz",
-    "hash": "sha256-roleXP3D53v4ikgsA0p3SNAKTOfXTVIsuUtovodqAtI="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/colord-kde-24.12.0.tar.xz",
+    "hash": "sha256-8DxiNzcvpAyHWmnfl4N1wIR48jn8veBI/bRkMbLn4OQ="
   },
   "dolphin": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/dolphin-24.08.3.tar.xz",
-    "hash": "sha256-lbvOh2AZ+wx8xspKX9jsH2JfcP1RH+iD3xJEalKFgG0="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/dolphin-24.12.0.tar.xz",
+    "hash": "sha256-Qh8C+WmbYJ1+ZuCq6fof1zW6CpKlb+vnWIDsvrjfxRM="
   },
   "dolphin-plugins": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/dolphin-plugins-24.08.3.tar.xz",
-    "hash": "sha256-pnJZMSt27y9G8drTxf5LPsFjIlF9sU3keGHWUZvl1jA="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/dolphin-plugins-24.12.0.tar.xz",
+    "hash": "sha256-7f0DkglgPvBGL8U8jeBnszMa/vvxBmO9RErhRaUsIW0="
   },
   "dragon": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/dragon-24.08.3.tar.xz",
-    "hash": "sha256-JK8QrQTxGzaPu7kKLuf8y6yJ8BZsVLS7C1WUDWy3a0w="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/dragon-24.12.0.tar.xz",
+    "hash": "sha256-HYf3H2lI7oPvCrcR3uMzl+OObELOlC0kBKehOIWgAwk="
   },
   "elisa": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/elisa-24.08.3.tar.xz",
-    "hash": "sha256-m2rr824F/FaCE/VDegQxqEpZX0uokYm7XgVB1R7M29c="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/elisa-24.12.0.tar.xz",
+    "hash": "sha256-dSAthUGqzqO6v4S9AhqK7/s+5CaPw4KwOgDWGd5z/40="
   },
   "eventviews": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/eventviews-24.08.3.tar.xz",
-    "hash": "sha256-2jKC6BGbQH6bBrJvlwZI2EJOxmVbVWX7TEpr86lCfgM="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/eventviews-24.12.0.tar.xz",
+    "hash": "sha256-uOnUc4Nsu0AfrA4cQeAQFrSFOmMjUwI3ET4/7ORAMIk="
   },
   "falkon": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/falkon-24.08.3.tar.xz",
-    "hash": "sha256-xUQP2jxZ+lk/9u32FNCAsF1lOh9D6DwzP25hCQiMm5c="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/falkon-24.12.0.tar.xz",
+    "hash": "sha256-KyhrOB/7pv9Ajcya0QTuauP6BbFe4tc770XNMVzq2Hc="
   },
   "ffmpegthumbs": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/ffmpegthumbs-24.08.3.tar.xz",
-    "hash": "sha256-GUU2DGjmc4gotxMPDXtbZOoSnt1YG76/ZlKW5KnDysQ="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/ffmpegthumbs-24.12.0.tar.xz",
+    "hash": "sha256-Fce+/fc0OgoOAyCROnMUoqTCK+R0iN0eWglIIYCJ1NA="
   },
   "filelight": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/filelight-24.08.3.tar.xz",
-    "hash": "sha256-kQ6msPGxZHS2NSPhw5BhKqw1gYVwXjeTaWDcI0u/zzc="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/filelight-24.12.0.tar.xz",
+    "hash": "sha256-+BAvDXT33DtvF5Bpk8vGNXD0mMbwFqOaE1A/2+bTtrA="
   },
   "francis": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/francis-24.08.3.tar.xz",
-    "hash": "sha256-Q2ZDZICCXOYZYS5JpacFRt6lDtHkEL5lFS4p3uFYuhk="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/francis-24.12.0.tar.xz",
+    "hash": "sha256-sWrpekLtIMSUPDITyRv+fGkVONIpMxvXsWJOcAEWo/M="
   },
   "ghostwriter": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/ghostwriter-24.08.3.tar.xz",
-    "hash": "sha256-5eT9LaBSXoLTVWpPu07BRvQCJ7V4Z6HN+U9ufTZVV6M="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/ghostwriter-24.12.0.tar.xz",
+    "hash": "sha256-YPZWQ6s0G2Lx9uaBaga5JFum3uTaBlVwQ+k+/Vp6NA4="
   },
   "granatier": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/granatier-24.08.3.tar.xz",
-    "hash": "sha256-VFqcc7EDIJtKSIBF7OKUhl+lvT9UiQzq+Z0X8rwyJMM="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/granatier-24.12.0.tar.xz",
+    "hash": "sha256-BqljDxLP+BhOIlfX0mCnnqkoearucVrlt7ZI0SSHWvY="
   },
   "grantlee-editor": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/grantlee-editor-24.08.3.tar.xz",
-    "hash": "sha256-OViwMRwfldeyRR49TFh/lnGPPFmTlv1fA2SqFgtgPCU="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/grantlee-editor-24.12.0.tar.xz",
+    "hash": "sha256-ZTV/79JGEDlbdkTFNZx1hgc5qDglvEcYiwDwB5KbC8c="
   },
   "grantleetheme": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/grantleetheme-24.08.3.tar.xz",
-    "hash": "sha256-l5JrjXEIMlOIBhW1RS/iDxevpYvdfXMJv1O9LgRbhuo="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/grantleetheme-24.12.0.tar.xz",
+    "hash": "sha256-IeVm4ZeC+IjWcCYUGZF0PLFE3tfRGy+cBg5EWp/OB/s="
   },
   "gwenview": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/gwenview-24.08.3.tar.xz",
-    "hash": "sha256-maUeVyrawmm/ky/JCyiXN2zAXm0i9TmjPD4Qwoerd0Y="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/gwenview-24.12.0.tar.xz",
+    "hash": "sha256-dJcQA5UtlmJS5bhNT45ZL+xHhOMvrS+5mKqjczhWStw="
   },
   "incidenceeditor": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/incidenceeditor-24.08.3.tar.xz",
-    "hash": "sha256-wsIGNENhan5KCwXO21jnESniYKrPWypCGclQc34dy4I="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/incidenceeditor-24.12.0.tar.xz",
+    "hash": "sha256-OKoL3vhAfyP67BM+fpHmBE5OYbVDdFCgxLW26/kP7x0="
   },
   "isoimagewriter": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/isoimagewriter-24.08.3.tar.xz",
-    "hash": "sha256-kaYuI94hSJA11TsJ7CLQLoSvBnaMt/qC26gVoFBoAkI="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/isoimagewriter-24.12.0.tar.xz",
+    "hash": "sha256-ixaH6WNmbh3o+M6mR3AswWjWYy6TYdQGLlsW+qemTGQ="
   },
   "itinerary": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/itinerary-24.08.3.tar.xz",
-    "hash": "sha256-Im8xyIfu09wQX1ApVmnBOsAY0bJ1h6ByKEccDUkTx18="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/itinerary-24.12.0.tar.xz",
+    "hash": "sha256-drs2ojWKAzPWwWp5eJpH5Fte3FZgeKnIkYt/iX4FLow="
   },
   "juk": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/juk-24.08.3.tar.xz",
-    "hash": "sha256-NFq0AnJgBPJxdd2bbyK3IjTvvkfr6iN0FVBgbGzoLKo="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/juk-24.12.0.tar.xz",
+    "hash": "sha256-ErXLmjdXLE1ksu2scc5WM6Nda+6L48TB620P/x21zqs="
   },
   "k3b": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/k3b-24.08.3.tar.xz",
-    "hash": "sha256-vJfDSvshOMofwlvV+nnnfRyi2+FFMyMXFZ7xr7yiwZ8="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/k3b-24.12.0.tar.xz",
+    "hash": "sha256-LyWu0mRadY2mp4Hf2ooOf8KaAH1H7fZs20q2SIc7SjE="
   },
   "kaccounts-integration": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kaccounts-integration-24.08.3.tar.xz",
-    "hash": "sha256-dq/JckZ3w0FajIa7+IDAj/rHhWLQ9fLGr9DOhyQv48Y="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kaccounts-integration-24.12.0.tar.xz",
+    "hash": "sha256-BOigC91FOQJ0l+3KvE18IZMqsA9DpRsRhDZXNfjTtDM="
   },
   "kaccounts-providers": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kaccounts-providers-24.08.3.tar.xz",
-    "hash": "sha256-r2EhrEdggNeGqQu5XXDsyLN1Bpbc0hV/05sIlh4iEOQ="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kaccounts-providers-24.12.0.tar.xz",
+    "hash": "sha256-HqKE0kw0wYr1rrIf2EmpzXoj/5RUkOByS+F+wme+eQo="
   },
   "kaddressbook": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kaddressbook-24.08.3.tar.xz",
-    "hash": "sha256-qUqRurguf6EViWXqcRx3i2Nw6Iu4yv5y1fhAky4T5Nc="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kaddressbook-24.12.0.tar.xz",
+    "hash": "sha256-RN51daWT5Hw30ja7i87kgGyFmypTo0pE81TWIHYPmlw="
   },
   "kajongg": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kajongg-24.08.3.tar.xz",
-    "hash": "sha256-G1xhRJ5KG7xWYSqgKPi0pzVPESNaCSW66tJOq1TDMuE="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kajongg-24.12.0.tar.xz",
+    "hash": "sha256-6BbJlGWWdZNBCb8IX5OCNXsu0tq2B6fjyNTOVF9ydyM="
   },
   "kalarm": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kalarm-24.08.3.tar.xz",
-    "hash": "sha256-4hKVMnS6rK4hmFvjMt01HzcFEFAiPf4/s0S4VXtcD2M="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kalarm-24.12.0.tar.xz",
+    "hash": "sha256-aZQ2xGGwsprsOTO2wbniY0WlMGD3VYUy2gaJWDc173I="
   },
   "kalgebra": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kalgebra-24.08.3.tar.xz",
-    "hash": "sha256-RA9YwyNIkGFOsEzIXEnMDEMVeKKAX8G+lNaGb9cBVdU="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kalgebra-24.12.0.tar.xz",
+    "hash": "sha256-pnztmI3hJu1XUx3EdKEY1rUtnVORjFyhJifF97At1ko="
   },
   "kalk": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kalk-24.08.3.tar.xz",
-    "hash": "sha256-N6io/ll2RnAMCcN5OC8I8upudVITGBwBIMMFkYedLRg="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kalk-24.12.0.tar.xz",
+    "hash": "sha256-mM15YOBfThD5LQdveTPbSuRpAL0b6lgHs9uUF5jl6pQ="
   },
   "kalm": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kalm-24.08.3.tar.xz",
-    "hash": "sha256-4cQ/8pPhH5Lkt3luSo+iqCwHtRSmAyR4VewMk7dZFRU="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kalm-24.12.0.tar.xz",
+    "hash": "sha256-g1n+2gCTsTEcyNBEV2cB65g5xQwCQzuae+K5RzdKqyw="
   },
   "kalzium": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kalzium-24.08.3.tar.xz",
-    "hash": "sha256-KAtY1MbdpzFjDtdtxKM+pCc35TTzKw2UtzqkrLcqxIM="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kalzium-24.12.0.tar.xz",
+    "hash": "sha256-md/2Qmwx5nxsbid0kp8jo5gKdVvgbGp5dyonB5sfm8k="
   },
   "kamera": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kamera-24.08.3.tar.xz",
-    "hash": "sha256-t5mSc4ifJ06xr/imng8eXzQsGuN7vUqYG9ie3FKYghw="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kamera-24.12.0.tar.xz",
+    "hash": "sha256-V3g9LN2q8CcxnVVtIgjX5lCM9JMYE+h+E+4MZ9j2HTA="
   },
   "kamoso": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kamoso-24.08.3.tar.xz",
-    "hash": "sha256-9/AwDp6OjfNFPeWm2eAJ1KZppwJVpjiY9cCaasCZa7A="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kamoso-24.12.0.tar.xz",
+    "hash": "sha256-GQ9taX2nE5YKhtZVvdPuePKMZYdGhVzj8slRspuCCiM="
   },
   "kanagram": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kanagram-24.08.3.tar.xz",
-    "hash": "sha256-l+YMa+ebiINqDyIU8o6Mobe3NBWoJE64BDgeFILYtPs="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kanagram-24.12.0.tar.xz",
+    "hash": "sha256-PaQ8uaf6z1igSB/MpIqUaRWoy2yfkj+hanRqY7XO57o="
   },
   "kapman": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kapman-24.08.3.tar.xz",
-    "hash": "sha256-bhejgqZQKMdjGpcTzK1iu4BW/1pQmo/Js8VdKOVG+Y8="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kapman-24.12.0.tar.xz",
+    "hash": "sha256-qDAqJw9Ny0JzFSejtqy3l6yKzmUCEp6Xi/m5aiHJMcA="
   },
   "kapptemplate": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kapptemplate-24.08.3.tar.xz",
-    "hash": "sha256-QF5fj5/lMiR16oQz03Ou1ey0Mc7SU5s3qpbf5tu3j4g="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kapptemplate-24.12.0.tar.xz",
+    "hash": "sha256-yZw/IR2GVyGPs9Ov6u0Uxny+bLfrwPUO2DYLEhkXFcs="
   },
   "kasts": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kasts-24.08.3.tar.xz",
-    "hash": "sha256-GFOh83hyg24llvRA8FM6meLYytaTsa1fJSJm56as/HY="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kasts-24.12.0.tar.xz",
+    "hash": "sha256-SGaO6BfGgWZ5X4nsXVETLuiK6z1m2hq7obVvhu11EaY="
   },
   "kate": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kate-24.08.3.tar.xz",
-    "hash": "sha256-zLZWQ178H94K5MLZNACiwFZgvymeZBFxS5BCQixQ1PI="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kate-24.12.0.tar.xz",
+    "hash": "sha256-pZJqDYXGnKLMNNh+VnUB55XpUFDhb4luOc2MrEztI0g="
   },
   "katomic": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/katomic-24.08.3.tar.xz",
-    "hash": "sha256-niVrZCF+R1fYxOVgSyAtBzmec6DVntgZtTCwlvXgEFE="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/katomic-24.12.0.tar.xz",
+    "hash": "sha256-OPgVi9XIWMqtQqS+X2UJ+LZ6YAarSo+0WyceZGtLd4E="
   },
   "kbackup": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kbackup-24.08.3.tar.xz",
-    "hash": "sha256-n/D5/rj/8tBaLel4t7qyS95sXaliG2SW6R1pMVLjL40="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kbackup-24.12.0.tar.xz",
+    "hash": "sha256-ItHFPnXywhZMmrG5TTt0FW804D66/bSGUhjdTceCWyo="
   },
   "kblackbox": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kblackbox-24.08.3.tar.xz",
-    "hash": "sha256-wVCeOV4tKmSOfyyaYwKwLV8uQzb+NQ46ET7wQoK8Vlk="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kblackbox-24.12.0.tar.xz",
+    "hash": "sha256-yLpE6uCK0VC61xitx6F8T5GO3y7Y3FyTOua3VAJh+KA="
   },
   "kblocks": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kblocks-24.08.3.tar.xz",
-    "hash": "sha256-nZJIP93dVkmBCv7hU325JwzFwBQgdGC/1L95G1huhhw="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kblocks-24.12.0.tar.xz",
+    "hash": "sha256-Jm0Ydkmc6VI8F/racVsSuCBN5WMJIf/4kkb8nUnUYaA="
   },
   "kbounce": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kbounce-24.08.3.tar.xz",
-    "hash": "sha256-yiXGShSBg/afGvzOdVG3Ore7ubIz4S9ESPY6o6qdKts="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kbounce-24.12.0.tar.xz",
+    "hash": "sha256-0kmDvtWpRWxjiuUaB9RS3Lb6aT9HpxAdyVl9G0JmCFM="
   },
   "kbreakout": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kbreakout-24.08.3.tar.xz",
-    "hash": "sha256-0lWebRFeCM4sCqoVBMLZhuLNMwguC98skSaSjoEBX9A="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kbreakout-24.12.0.tar.xz",
+    "hash": "sha256-CfR26vV6GU5mgoPeQP2rICUcxuGJiyV2R9YrlwxrjQc="
   },
   "kbruch": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kbruch-24.08.3.tar.xz",
-    "hash": "sha256-N0kAWFGoeBmQRxXmi+19vXFI0vIZn7bdizTBR6AvTYg="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kbruch-24.12.0.tar.xz",
+    "hash": "sha256-4GOoybSEVOkw0tbjAOg2lZ66Y6u23FiQDq32ai4cjL4="
   },
   "kcachegrind": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kcachegrind-24.08.3.tar.xz",
-    "hash": "sha256-b1GmDkSFWxd8TXly47VgGBwHS6V1LqQnWWJOA/u/Lhs="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kcachegrind-24.12.0.tar.xz",
+    "hash": "sha256-Fj4j4vGIdOkMuti0y4s7Jfv9BRPVrPGC8sDZLoo8SLo="
   },
   "kcalc": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kcalc-24.08.3.tar.xz",
-    "hash": "sha256-fsOZmdsy8uc3D2nhgOp9AkEMjhP6vFR1XAmOt0eLBCA="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kcalc-24.12.0.tar.xz",
+    "hash": "sha256-RnraZDY9u6BDQ1j2i9iFK4QX57+vwnmz43j4pynIOzA="
   },
   "kcalutils": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kcalutils-24.08.3.tar.xz",
-    "hash": "sha256-dofOLjEh0cOZ7F2bPaIsiUzQdAy/ziMs4uKy0s5j2CA="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kcalutils-24.12.0.tar.xz",
+    "hash": "sha256-nO+N4NXpNu5yQoMahv25pKmqS6VgEf8BUEfI4LS7cdU="
   },
   "kcharselect": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kcharselect-24.08.3.tar.xz",
-    "hash": "sha256-J1o3Pc6Dz54oGI5urQ2/he9yihZ8QYtCVQMJeH+7X5s="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kcharselect-24.12.0.tar.xz",
+    "hash": "sha256-0KdGAA8P+BC4n26borZc3OTyzZLM0+EIlA8qmvGE3j8="
   },
   "kclock": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kclock-24.08.3.tar.xz",
-    "hash": "sha256-ZGdRhoYbINKhcbMFzNX9yaYRcc0lTbrZ4O2VP86OLJ8="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kclock-24.12.0.tar.xz",
+    "hash": "sha256-fRuN4nGb+EMsL9lH6Jg+umqGKKIQm+NLM4FRk7qsJZ0="
   },
   "kcolorchooser": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kcolorchooser-24.08.3.tar.xz",
-    "hash": "sha256-l2O//RqSAUpueQdHEA4iEOghUZt+ugslZMObSf8WQTI="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kcolorchooser-24.12.0.tar.xz",
+    "hash": "sha256-r+VS3fCkx2pLgSUWSe7aFmKyoW3I66iMC+DsQAS0Z04="
   },
   "kcron": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kcron-24.08.3.tar.xz",
-    "hash": "sha256-XPQ6r17L90bVGawXKeE/WjDzh7eiYCjoQR05HVZxRds="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kcron-24.12.0.tar.xz",
+    "hash": "sha256-Fp/dY3aqygafPweGcWUekNRGdbsp47NwTeBns6BNyS8="
   },
   "kdebugsettings": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kdebugsettings-24.08.3.tar.xz",
-    "hash": "sha256-TvfMBjUONtubiwm1EuJVn35bPMSJsXFf9BIHsRwogcg="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kdebugsettings-24.12.0.tar.xz",
+    "hash": "sha256-Oq70KBSOkogusYSWe6c9kuBT01y4agFX6RYJCJqXqvk="
   },
   "kdeconnect-kde": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kdeconnect-kde-24.08.3.tar.xz",
-    "hash": "sha256-EOBeib2qAikdi20H7Br5AECofsK8Ab+WpoyKEUNP/2g="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kdeconnect-kde-24.12.0.tar.xz",
+    "hash": "sha256-M/QMUx+l0/U5jpAg/owfjkkhASfSgn/7zcP5QqEHdNQ="
   },
   "kde-dev-scripts": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kde-dev-scripts-24.08.3.tar.xz",
-    "hash": "sha256-VH/7Tp8HFTB1BcffHveFJvrFQ9/pJ89sY/VQLui859g="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kde-dev-scripts-24.12.0.tar.xz",
+    "hash": "sha256-TYq/kVzex9lz9A4pI+onW/6qd/hO3XyC/s7g4pGJ1m0="
   },
   "kde-dev-utils": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kde-dev-utils-24.08.3.tar.xz",
-    "hash": "sha256-nWu753flast8jBKbKKkYWvV5vN+LeZ6v5amk/WA0M+Q="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kde-dev-utils-24.12.0.tar.xz",
+    "hash": "sha256-X9YIxShDsvjCY8uau3f+sCwGVkZlTxMPUhIzanpkAhA="
   },
   "kdeedu-data": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kdeedu-data-24.08.3.tar.xz",
-    "hash": "sha256-HOF+tOcHDT/6fPquzS2XscUr3zw5GH2ID3CPby/6oo8="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kdeedu-data-24.12.0.tar.xz",
+    "hash": "sha256-Qv1NrKpdD0S0xNHFfD4xPXvz0ePabjGts6ys5n0kmDE="
   },
   "kdegraphics-mobipocket": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kdegraphics-mobipocket-24.08.3.tar.xz",
-    "hash": "sha256-7k6VmqbZdTs+cVuY2pIlHaQWIeOH/gZTHwpvrQV/o0o="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kdegraphics-mobipocket-24.12.0.tar.xz",
+    "hash": "sha256-d35Xf31gOu9/ANWEs6Ch4mWRlBNPN8AxWgJhcxgSifM="
   },
   "kdegraphics-thumbnailers": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kdegraphics-thumbnailers-24.08.3.tar.xz",
-    "hash": "sha256-tadDr5G6LOp3zetVFLFnu6aV02isLyN4WOGgdXnHO1g="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kdegraphics-thumbnailers-24.12.0.tar.xz",
+    "hash": "sha256-1N0qRhfbCHS8feexXk/VD3qtqlJJ+0b4iKsVGoSAscs="
   },
   "kde-inotify-survey": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kde-inotify-survey-24.08.3.tar.xz",
-    "hash": "sha256-t9lW4bD459WTOTGBJVse2cYOwvChyIsem2wFcPdQtTo="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kde-inotify-survey-24.12.0.tar.xz",
+    "hash": "sha256-Y9olWt68VNVHWI2HlLuWRTvblo9jm4vsYjXiOOXYrpg="
   },
   "kdenetwork-filesharing": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kdenetwork-filesharing-24.08.3.tar.xz",
-    "hash": "sha256-Tmkr7bYLRsOCCG4CEjJbhgZZPAefFnm4ui+dQ9xMXU4="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kdenetwork-filesharing-24.12.0.tar.xz",
+    "hash": "sha256-Qp4fsV6YgBG/i5GllldYXfsflWBuT3X3MAw8v6g3KQY="
   },
   "kdenlive": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kdenlive-24.08.3.tar.xz",
-    "hash": "sha256-thtgxTu9Flf+gWuzwIlU97n3x2pi0Jn6vTzZGQo7s50="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kdenlive-24.12.0.tar.xz",
+    "hash": "sha256-xh0DTc6cJanS+ees/5kLe6RvZk0flyrPq6OoTeHCKIo="
   },
   "kdepim-addons": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kdepim-addons-24.08.3.tar.xz",
-    "hash": "sha256-DbIDPDxnN2bDJnORtSiSDH7PZr8gM6imnG60/KWxpUk="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kdepim-addons-24.12.0.tar.xz",
+    "hash": "sha256-aPDI8RiGlfnrBTCVGqFeN0CrSeGvnEZTforxHwVWh+g="
   },
   "kdepim-runtime": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kdepim-runtime-24.08.3.tar.xz",
-    "hash": "sha256-bEGbV1+Hts9iul2gasKELoBagLmRi5KzfPu6Qob83m8="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kdepim-runtime-24.12.0.tar.xz",
+    "hash": "sha256-gPZDCbdasL5Ijv83SBQzaOxmGET4ke8os6kWrIAqWKI="
   },
   "kdesdk-kio": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kdesdk-kio-24.08.3.tar.xz",
-    "hash": "sha256-T7MAV9eVkrjD5BdAMTUItt2YTv+7rrVoE7Oqr1TZUvc="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kdesdk-kio-24.12.0.tar.xz",
+    "hash": "sha256-KY3U+qodkcpkNV2Ou4HyVY69FaIJN3TlGkzGOk7NWeg="
   },
   "kdesdk-thumbnailers": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kdesdk-thumbnailers-24.08.3.tar.xz",
-    "hash": "sha256-t+tEx/wnARSDaVmwWCBWh6VKM61+XOM6uQ+x+W0aLfM="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kdesdk-thumbnailers-24.12.0.tar.xz",
+    "hash": "sha256-qYFrxheIkf0KFg+0TwULYsDaoDsZFpNV6nl0cU8V1Dw="
   },
   "kdevelop": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kdevelop-24.08.3.tar.xz",
-    "hash": "sha256-oWkMlnLggGRRDk2cQiohS20RpUzqVlbinJRFcBr0z3E="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kdevelop-24.12.0.tar.xz",
+    "hash": "sha256-cqf9VyNgyZW1T+vwIMJXVeQti4TAZeRTpDZmMpi4IjE="
   },
   "kdev-php": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kdev-php-24.08.3.tar.xz",
-    "hash": "sha256-kicd/IWUD0N7UiLsVg3O1xZzXxQwLtFEo3Jg20BW6LY="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kdev-php-24.12.0.tar.xz",
+    "hash": "sha256-TYHxNlW2DfHfUEk+CiiVL5PrO/O1gzNtib2jw8TS/GQ="
   },
   "kdev-python": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kdev-python-24.08.3.tar.xz",
-    "hash": "sha256-BWRMMAML/VHLVB+APwWkIBTLXt+f9evCOFghGs4N3MI="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kdev-python-24.12.0.tar.xz",
+    "hash": "sha256-SetAvdV09iAmodZrogkvl4x89jJf6iOpFsQFE0Ccu+E="
   },
   "kdf": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kdf-24.08.3.tar.xz",
-    "hash": "sha256-tevZjeAKkeJpDhy6olihgi2EKQRvfCUuzPnnlwWGjso="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kdf-24.12.0.tar.xz",
+    "hash": "sha256-Lx0h14Z2qBmmDrtoJfDt468R1nAVoHtGv+apK3+mz7o="
   },
   "kdialog": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kdialog-24.08.3.tar.xz",
-    "hash": "sha256-eBoum0VlY/BtmiwNP+rFTxVra40NGAlKorehy0V5b8M="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kdialog-24.12.0.tar.xz",
+    "hash": "sha256-aSKqSQGbFKyz+z8iFR/3ECGqazHoqQWQw7hxeJhOVp8="
   },
   "kdiamond": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kdiamond-24.08.3.tar.xz",
-    "hash": "sha256-RRYTTaF73OyHfZELiZt+vuQLqW2H5YY0lWrqlKa2aK8="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kdiamond-24.12.0.tar.xz",
+    "hash": "sha256-HcyKwIFiwplMIhXutee+wowb99pS8OO26cCO81gIlg0="
   },
   "keditbookmarks": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/keditbookmarks-24.08.3.tar.xz",
-    "hash": "sha256-BjRlRPmHer9sInI/Nv7RLlMEJWj6+5DUel5OjsgqwqE="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/keditbookmarks-24.12.0.tar.xz",
+    "hash": "sha256-LFg9dqvkRPw4jLY8qfcoQs370BoRczeON/kDCOlbJb0="
   },
   "keysmith": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/keysmith-24.08.3.tar.xz",
-    "hash": "sha256-aXsnHd2zRWfkv7iL3MxAd/+4VRzoELFyYxV4/ZBtp7k="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/keysmith-24.12.0.tar.xz",
+    "hash": "sha256-5XuMDUF4PG3Z/vP17fmnjc9j8ZrLmItOx7Ww/SVIoyU="
   },
   "kfind": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kfind-24.08.3.tar.xz",
-    "hash": "sha256-km7kNllo1XcAzXXComV2pCNYqBVI97ap81vT990JeUM="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kfind-24.12.0.tar.xz",
+    "hash": "sha256-wanU2mZt/4v7ifPSK518ID6srV1TIItp9AAyyC5CGjk="
   },
   "kfourinline": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kfourinline-24.08.3.tar.xz",
-    "hash": "sha256-WUqlmEGwomWWJcxviWi1puzmcgwSGbNP6APfjhC0ZzQ="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kfourinline-24.12.0.tar.xz",
+    "hash": "sha256-Hi7ZZej0MKvu4jYvXqtdnSm4ndPgwuLqpyxj5uVJEV4="
   },
   "kgeography": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kgeography-24.08.3.tar.xz",
-    "hash": "sha256-zaGiscWjmQlobuybt4tM0icYTQJuhhd2dIca6GVRxjY="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kgeography-24.12.0.tar.xz",
+    "hash": "sha256-lluUwNRiwpjfzelD6ChUyfXwpanlzZsJaaCJvW8T4HU="
   },
   "kget": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kget-24.08.3.tar.xz",
-    "hash": "sha256-7IBCjXbtObp8YWRQUudHq6QRThVp7V1LW/HnaGZ32IA="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kget-24.12.0.tar.xz",
+    "hash": "sha256-Vb0PPsTyjkfMxuw1NQv/9ndvKE5mqsJlzPiFPpuuVPI="
   },
   "kgoldrunner": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kgoldrunner-24.08.3.tar.xz",
-    "hash": "sha256-DORIMWh28mqh9ZtNqt57BCoRvIfqPSMK8fnD0K7g6G8="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kgoldrunner-24.12.0.tar.xz",
+    "hash": "sha256-Dm0+5kAqEwxNWPoBLPnI3gyvRj5LferxLppkYrSLBQ4="
   },
   "kgpg": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kgpg-24.08.3.tar.xz",
-    "hash": "sha256-kLFLiBTDUYQ1yRmYrKF73ifBC/FMlOYhjhKruAuKaOo="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kgpg-24.12.0.tar.xz",
+    "hash": "sha256-pABcSrZQXIC30p4bUHFh6YuMQTQwC63aAO98EUrw68I="
   },
   "kgraphviewer": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kgraphviewer-24.08.3.tar.xz",
-    "hash": "sha256-IrgYex2hit2HCMgR02KQ/w0UQjgQe0tRjSUA7mPCdkc="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kgraphviewer-24.12.0.tar.xz",
+    "hash": "sha256-DOAteBgAGmtHkiarWYJCOQ8mldv4CqeyVmsxkJ3nlkU="
   },
   "khangman": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/khangman-24.08.3.tar.xz",
-    "hash": "sha256-re3ADkcnULCkOX1bq99XhxkBCY+ZjQRlc6l17ZXu/IQ="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/khangman-24.12.0.tar.xz",
+    "hash": "sha256-gAjpMh+9SthhB4yfK0Chy5zKFcXgbGhwxVR+uzgNYHM="
   },
   "khealthcertificate": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/khealthcertificate-24.08.3.tar.xz",
-    "hash": "sha256-NuffNA4ZvaLEzy2cQw4DJh0E38E4wEKldB8Uvs1iI+c="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/khealthcertificate-24.12.0.tar.xz",
+    "hash": "sha256-r1lY1g0mg16idjBUx1ZCrkuzKjzRfUX6uJkU2p8Kvsg="
   },
   "khelpcenter": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/khelpcenter-24.08.3.tar.xz",
-    "hash": "sha256-YLt1iVIVB81UMNaCyctcQQLOPYRIjZgJdeY2wu2+hsI="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/khelpcenter-24.12.0.tar.xz",
+    "hash": "sha256-L5hT1jx3Yndyse/wD1CMxTui+FP/q8px7ABMXCfjGzk="
   },
   "kidentitymanagement": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kidentitymanagement-24.08.3.tar.xz",
-    "hash": "sha256-judaWpDrdARnSXBKbCTz/xSuQSiv6Qke24toq0hfg00="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kidentitymanagement-24.12.0.tar.xz",
+    "hash": "sha256-e9Ot1M3xsMipmvB25MmKQfuTc3W5CVGNkwpFGhkrkhc="
   },
   "kig": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kig-24.08.3.tar.xz",
-    "hash": "sha256-yO7QkHaqCy8eBxKpCI9KpNCQGPJ0MGwsV1QCS96jzzg="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kig-24.12.0.tar.xz",
+    "hash": "sha256-mewkiknAwqDpQCDbb6BvH8nSgRs6RrX8PdzKGXq+s5c="
   },
   "kigo": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kigo-24.08.3.tar.xz",
-    "hash": "sha256-P0bgPd6dp01kHHIs75/F153m26G+rGLloJPYQhH1R5k="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kigo-24.12.0.tar.xz",
+    "hash": "sha256-yYrpP/MyGG4a2GN5g+MhawD4Bi2aVq1AzCSXaQtx720="
   },
   "killbots": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/killbots-24.08.3.tar.xz",
-    "hash": "sha256-OllWrbpBcE30BHXvvmD0L0czzju5b5YY/ZDEOsCbCzA="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/killbots-24.12.0.tar.xz",
+    "hash": "sha256-h+0cxoYT8GfO9ZhFb/1+DB1lDRlKfxRT3kYfo49X23w="
   },
   "kimagemapeditor": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kimagemapeditor-24.08.3.tar.xz",
-    "hash": "sha256-8opYtviM5Ju0hIhcftLnZg6P1ZO6bJHB30YjDTN+F8Q="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kimagemapeditor-24.12.0.tar.xz",
+    "hash": "sha256-Zxy+J/FB0jiAjiWuciz+xmZGhf+OZvLgEV61Bf10uso="
   },
   "kimap": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kimap-24.08.3.tar.xz",
-    "hash": "sha256-8pGbTQl+Ez/9dKkm9vI7HMioDzaJDr4nDftkDZiNOH8="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kimap-24.12.0.tar.xz",
+    "hash": "sha256-58D06zkk7PTFTKWM+7UafdSw6phw+WEwddB8vAU5ip0="
   },
   "kio-admin": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kio-admin-24.08.3.tar.xz",
-    "hash": "sha256-DnG+/5CBX2++usNrNoVQ+6WR56am2lBG+uCb80HkNHI="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kio-admin-24.12.0.tar.xz",
+    "hash": "sha256-DhWQEF2/xd2LeTQGEIK54hDSyPkL/FA7qWRvkIoQyUM="
   },
   "kio-extras": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kio-extras-24.08.3.tar.xz",
-    "hash": "sha256-9BdXF+Lypccwui9ycRPoEQw6KDxfZ2A9NpwqP1YaaKo="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kio-extras-24.12.0.tar.xz",
+    "hash": "sha256-UTHnfzdxMg1lzeQ872/T651Zv1UcrW6QdTs1T/Fd8sQ="
   },
   "kio-gdrive": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kio-gdrive-24.08.3.tar.xz",
-    "hash": "sha256-+GMMjTjzBwc2lphXRTDe4mvnknQJ5aVv+jfVmzTt5e0="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kio-gdrive-24.12.0.tar.xz",
+    "hash": "sha256-5ohVdIyhs3R9m1hI+JlJDUvNlWTdR9d6YT+T5FRY9HU="
   },
   "kio-zeroconf": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kio-zeroconf-24.08.3.tar.xz",
-    "hash": "sha256-zWKCD2yPwa1ZyHYSrPoHYsL/AuaZp+7JO37+IoKnoIQ="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kio-zeroconf-24.12.0.tar.xz",
+    "hash": "sha256-IIea0/f7bxy+6CdN6mhgtHRWb5umKa6EmReecbLxpDY="
   },
   "kirigami-gallery": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kirigami-gallery-24.08.3.tar.xz",
-    "hash": "sha256-USD7vpAZkhBduNXQ2rt2KX94YSKocA3BYEH34gzBfdg="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kirigami-gallery-24.12.0.tar.xz",
+    "hash": "sha256-4rZrNkj0t3PlyENe1h/7zhrteoB40vL8Na0hls/LR84="
   },
   "kiriki": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kiriki-24.08.3.tar.xz",
-    "hash": "sha256-CjWYO7yDaQuNQVIzvJawTfTwLgQSIaKlaab6Ut5dR3c="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kiriki-24.12.0.tar.xz",
+    "hash": "sha256-5UNdRnhdbb/UgijRySkAfN6y2aK9Yw+COuYpSEMMves="
   },
   "kiten": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kiten-24.08.3.tar.xz",
-    "hash": "sha256-QoMfFjzabHdT4j7vtt48Nt5m69jrMVAIrHFarEoeIyA="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kiten-24.12.0.tar.xz",
+    "hash": "sha256-gORzOCuaGxjmLe6/RMu7URp3vbjuL7sFApqDVAQ3qO4="
   },
   "kitinerary": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kitinerary-24.08.3.tar.xz",
-    "hash": "sha256-8P9NEDyT4kdw2UQyr9Cs9FbvynDgDUdJ1zSl/5jP0Us="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kitinerary-24.12.0.tar.xz",
+    "hash": "sha256-TBEzmlvOmAvQYaRDepQyAProLhBL2EcvOy99w2+Ctcc="
   },
   "kjournald": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kjournald-24.08.3.tar.xz",
-    "hash": "sha256-r3UIG9rrG8ODQBhi3o2wKYHnr03BlCyXdo9j/L/FDBs="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kjournald-24.12.0.tar.xz",
+    "hash": "sha256-ZNO2fBVoXArr7Cd3yD8z2t5HcfQsS70pmypcQoDq7ss="
   },
   "kjumpingcube": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kjumpingcube-24.08.3.tar.xz",
-    "hash": "sha256-o8SUexZqX7GUgsYQxCkd1hH08D8v4E8+rBXnw4IF2UU="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kjumpingcube-24.12.0.tar.xz",
+    "hash": "sha256-TDcQBMnKZx80pWjGiMrIL1kuwaEPE4uQiaEkFJ0swjA="
   },
   "kldap": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kldap-24.08.3.tar.xz",
-    "hash": "sha256-HgBc6Ber2HUosl5dd2N+N5L8LyLX2FzAS8C1lnoIJow="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kldap-24.12.0.tar.xz",
+    "hash": "sha256-ecARnqwhxC1/FusCHKepcGwpsmButhOICWXamrf5q5E="
   },
   "kleopatra": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kleopatra-24.08.3.tar.xz",
-    "hash": "sha256-Ts7GqwKG3ElXWoeI8jQEVPjs3/14AhQ3OdNqvhKZbxo="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kleopatra-24.12.0.tar.xz",
+    "hash": "sha256-NXwu4jMYEqnw0ARyVSZHkye6KT3MLrTOdS9m4TpeAEU="
   },
   "klettres": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/klettres-24.08.3.tar.xz",
-    "hash": "sha256-+qQwJ0tYlczTxRO5niYFwKi8RQ/Qucy4lTFSl8YKHp4="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/klettres-24.12.0.tar.xz",
+    "hash": "sha256-OAkpAHRvawub9YNX74YJJRv2dNorl7FQvv6XDJ/nGrs="
   },
   "klickety": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/klickety-24.08.3.tar.xz",
-    "hash": "sha256-ItY3y7IuzFBB9wj5VPBSbBTj6Y8ThoUVJya7T/5ZNAI="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/klickety-24.12.0.tar.xz",
+    "hash": "sha256-Hv7EsHnlTIB7vGMuiCO1jQp3MeTMIV+yWTltrWIlhsI="
   },
   "klines": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/klines-24.08.3.tar.xz",
-    "hash": "sha256-IzREToGJzTBGogKzUVK37pp7vmeYm0o3bbwVN7KneOM="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/klines-24.12.0.tar.xz",
+    "hash": "sha256-G7znLPV3XCVMDbvgf6b37oibxX88i1XAMElp1OmyOZQ="
   },
   "kmag": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kmag-24.08.3.tar.xz",
-    "hash": "sha256-ae5hNby9eNIm2V3t0dC4ZpWX2PlBTeg/zEFnNNaGnsY="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kmag-24.12.0.tar.xz",
+    "hash": "sha256-7tbVv9X9q7B9icfCqstQ02pJxFpLO6KBQ//7SaEzBLo="
   },
   "kmahjongg": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kmahjongg-24.08.3.tar.xz",
-    "hash": "sha256-HZFcM41OvIMNhWXSq/NvIy8CNnL9yprHPBirVnX7hlk="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kmahjongg-24.12.0.tar.xz",
+    "hash": "sha256-6xQqLTP1bPmq2iGBs+h2sx297ZCnxGGaZacC4UOKUGg="
   },
   "kmail": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kmail-24.08.3.tar.xz",
-    "hash": "sha256-VmIar1YuS0U6qyYxgDdu4gqZZK1XSys8HTbkKGBBRio="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kmail-24.12.0.tar.xz",
+    "hash": "sha256-Vcy4GNfyO5KLz8CpojbQRDZUazqwsOWprX5vdbSGAvo="
   },
   "kmail-account-wizard": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kmail-account-wizard-24.08.3.tar.xz",
-    "hash": "sha256-TpXWYUQ8m6SSgE2o0e9M4KRzPpxnEpnO6pN8VXZFhSE="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kmail-account-wizard-24.12.0.tar.xz",
+    "hash": "sha256-ePF3MNELQk0DnmDxO49WcBvMRteTD9V8RYL9GvtphXs="
   },
   "kmailtransport": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kmailtransport-24.08.3.tar.xz",
-    "hash": "sha256-uxr6At9Ed1Pu1EAmqpDDE9QkAWRK0QMsbJE3GpE2Lmk="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kmailtransport-24.12.0.tar.xz",
+    "hash": "sha256-f1QqN7RbhSzP773JqjkAbf4AvNZtrDhrmNqUgslpGEY="
   },
   "kmbox": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kmbox-24.08.3.tar.xz",
-    "hash": "sha256-Qq5ZGqMm+omcgNvXjrdAK6tlEco6R27X6cC/6B3jUSs="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kmbox-24.12.0.tar.xz",
+    "hash": "sha256-JGv3e5wfneDeJXIGnlQRV+ZeEcORZ/q9RskU6zH5znE="
   },
   "kmime": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kmime-24.08.3.tar.xz",
-    "hash": "sha256-F/IfPNOpT9Pgp0HlMgwU0vjbTFazkRHDL3sMNoFDfEc="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kmime-24.12.0.tar.xz",
+    "hash": "sha256-nya1+W5G5PgXkngrCNdI4s5oGymWdCQtSb0ynruXBM8="
   },
   "kmines": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kmines-24.08.3.tar.xz",
-    "hash": "sha256-eS44yUvBCp3FsgVbIGvYEfDVQXt/lVpOujeuJeacMbo="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kmines-24.12.0.tar.xz",
+    "hash": "sha256-bIDZr6rT1cigNhoPdY1Ku9fzhqpyjxRuItx2dNC1x1s="
   },
   "kmix": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kmix-24.08.3.tar.xz",
-    "hash": "sha256-pnF22uXTALak2jdbWk8+Ke1iv6OAoQVaWslauk8x73E="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kmix-24.12.0.tar.xz",
+    "hash": "sha256-EFeShRKndSwrwy2oPI7LbXuPIhWqcREb6YcEkFzPl7I="
   },
   "kmousetool": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kmousetool-24.08.3.tar.xz",
-    "hash": "sha256-3PZL9Zt1hMmIwLTYkbBF3TZbalRr1s+3GFoWID7tK5k="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kmousetool-24.12.0.tar.xz",
+    "hash": "sha256-EHhH5WormoF/rD2RSX233dqGD4Ks1t9Xsc3og8+Iudk="
   },
   "kmouth": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kmouth-24.08.3.tar.xz",
-    "hash": "sha256-0r7g2MmVU/PWTQ7FSHC5zY3msBh5rSFg4LzQ0gi4lE0="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kmouth-24.12.0.tar.xz",
+    "hash": "sha256-hRpFJtiGLe4CwzeiCJek4MibqN7tIN+Ozy3BaqzoFK8="
   },
   "kmplot": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kmplot-24.08.3.tar.xz",
-    "hash": "sha256-i4oJ1i78ChSG7ppNi4ZxHpFRczUHp+tfMyvlCwAW1Gk="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kmplot-24.12.0.tar.xz",
+    "hash": "sha256-rdLZ5vDxnH/xlaTVkbANx1quqTSWGwZKSKbUHAiRgYU="
   },
   "knavalbattle": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/knavalbattle-24.08.3.tar.xz",
-    "hash": "sha256-f/5oHCZW0+RLUIKj3z3IsB3BgGIgJYGTrOYC1CuzvgQ="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/knavalbattle-24.12.0.tar.xz",
+    "hash": "sha256-HjsihTLPbmbqMCB85KF7fSyqVWyBAyuYqszWP3i3ows="
   },
   "knetwalk": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/knetwalk-24.08.3.tar.xz",
-    "hash": "sha256-4Uc/eURmbg9Ljgz68s1gbZEcY0JPyKAmlv1yKRCL3D0="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/knetwalk-24.12.0.tar.xz",
+    "hash": "sha256-uTPPH2e5F6YY4qrWqvJqrj2WXwh5Emt5kbZPEk1TYBQ="
   },
   "knights": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/knights-24.08.3.tar.xz",
-    "hash": "sha256-3t/8wMM4jlxVxM4lK4v5kPevpHXdqCG2gOXeiNHi24s="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/knights-24.12.0.tar.xz",
+    "hash": "sha256-r9JTzneotxOV36/6zUGAu6sheHHD2mzKzOcZf60YE5s="
   },
   "koko": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/koko-24.08.3.tar.xz",
-    "hash": "sha256-f6pseD1xVRQBBATmYY/1STCWjlIh+cQ6LS//VpQn4Kw="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/koko-24.12.0.tar.xz",
+    "hash": "sha256-q7W56d4zVgiusCo34YLrjLA765SO2fRhKcCJyweUZHo="
   },
   "kolf": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kolf-24.08.3.tar.xz",
-    "hash": "sha256-XSnLSa+iZw+qSzeLJXRPVUf2koY3j5Cumu4cl9sU9dQ="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kolf-24.12.0.tar.xz",
+    "hash": "sha256-dufKw+WkWhJ3TpdvV2xlViIEFicYtZ/xE/BE34TJl68="
   },
   "kollision": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kollision-24.08.3.tar.xz",
-    "hash": "sha256-JZK0jQGkD0gXLCJJgBUaMjy5ChHBeQzddxwHMsZLCro="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kollision-24.12.0.tar.xz",
+    "hash": "sha256-r1wZAVjfF7SGuKK/px7jxDXwF816XGMyQGmU4qU+54k="
   },
   "kolourpaint": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kolourpaint-24.08.3.tar.xz",
-    "hash": "sha256-Ds/4+T4Qa+z5LGU/FV0GMWfBuhRvkuypPLKhuTa68Vs="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kolourpaint-24.12.0.tar.xz",
+    "hash": "sha256-cnVwnZTcB1WKI8WzBZr0hvvSgFkcYGLRasmg0kU8WBw="
   },
   "kompare": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kompare-24.08.3.tar.xz",
-    "hash": "sha256-X5dnD25FOdVSGreQEUd039R+BF5FqJ83f77dz8WcKC4="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kompare-24.12.0.tar.xz",
+    "hash": "sha256-Iy01jBYh+WONCLNwFymMOghIpY5AUFbioDTPU/WeOXY="
   },
   "kongress": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kongress-24.08.3.tar.xz",
-    "hash": "sha256-R/RF5/kaML9vXHaCD864w1SQYrT9/8KldenmsLFdY+I="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kongress-24.12.0.tar.xz",
+    "hash": "sha256-/7PTu5UOvOvBBzPWLTaDfGljtgnkYnZ/gM9BewNQaVc="
   },
   "konqueror": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/konqueror-24.08.3.tar.xz",
-    "hash": "sha256-jeov+AcIMKUNrv07hIgs77QRU6ieJRB/4sYh+NYpBdA="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/konqueror-24.12.0.tar.xz",
+    "hash": "sha256-sMjRezKlWEAyGIGc8dL+s6CbBsapGtxAb4iixdLJnmg="
   },
   "konquest": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/konquest-24.08.3.tar.xz",
-    "hash": "sha256-/w4x/0J3j+DlhBZtkTottUgecW2Q7ziiU4oZevbJh40="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/konquest-24.12.0.tar.xz",
+    "hash": "sha256-Ur+j8ABDCFKxFrcX0ndGYetjrizX4N/ZEBi1gItfP+k="
   },
   "konsole": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/konsole-24.08.3.tar.xz",
-    "hash": "sha256-aHSYp+uAUFSf2aW8lCEvHMfzO4H+5Aa2Sh72t8ZQWNo="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/konsole-24.12.0.tar.xz",
+    "hash": "sha256-JV80TW/+M43+r9YQv21j7Rv5rfMGlI1YNRg4wFeyGlQ="
   },
   "kontact": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kontact-24.08.3.tar.xz",
-    "hash": "sha256-CiJXCHUnRWgbx7pdbH5pTdFkwBVCr9HQVzt7IMewWIY="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kontact-24.12.0.tar.xz",
+    "hash": "sha256-PBSpUz/nloxkgYg+tqgeT+jvcP8MUohRRROxdaCkFzM="
   },
   "kontactinterface": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kontactinterface-24.08.3.tar.xz",
-    "hash": "sha256-urEcK9nw9wCOLwRM6FY7Pffs6hBmoGBZD/AmdsC1AiU="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kontactinterface-24.12.0.tar.xz",
+    "hash": "sha256-uiQC1gg8Qg+8MfzHo6f0xX7iHrE3+/+8qSfSC9g3mbg="
   },
   "kontrast": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kontrast-24.08.3.tar.xz",
-    "hash": "sha256-wz1UlXbSMPn0ohKL+KJWf8A2bqjgQye6YbqUYsJM+cE="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kontrast-24.12.0.tar.xz",
+    "hash": "sha256-NSgTjtVaCjSF7cfOJfCOQcKd/gAUNi1c62EcTmJ84wQ="
   },
   "konversation": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/konversation-24.08.3.tar.xz",
-    "hash": "sha256-dfWmSJDP6JUhTf77CHBa+US2PqmBbGKDke8TygR8s1s="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/konversation-24.12.0.tar.xz",
+    "hash": "sha256-HoCAp4NyvAnoEsknhVB2O4Mo96p4/LPJPwTkkqWjzYg="
   },
   "kopeninghours": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kopeninghours-24.08.3.tar.xz",
-    "hash": "sha256-hHiA1K6Yh+CrUCypypNKYCWeO0aF3lDUpysAie2crrQ="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kopeninghours-24.12.0.tar.xz",
+    "hash": "sha256-FtKduMJAMGeU71k4zo74vqBZdMgfTr4634KKFOtsBlY="
   },
   "korganizer": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/korganizer-24.08.3.tar.xz",
-    "hash": "sha256-q+pQKP7oiNP046e44sLDG2eGdgCLsU/BDuaJBJjWn2A="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/korganizer-24.12.0.tar.xz",
+    "hash": "sha256-o0DKW0aewHBpR9OyPbh6SQrpeoVSS5B7DF2wUk2PV0Y="
   },
   "kosmindoormap": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kosmindoormap-24.08.3.tar.xz",
-    "hash": "sha256-N+hZzMUl8PWCj32MneAqNDkoUzrCC0h5XosXkZFKcvk="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kosmindoormap-24.12.0.tar.xz",
+    "hash": "sha256-8qZI2Nq45WhEj93N3SvMdjh7YjHNaso1UDBJGqajNsE="
   },
   "kpat": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kpat-24.08.3.tar.xz",
-    "hash": "sha256-fg9eCn0O+OnWxhY0yDDxnwfUHRJTAw4B1a5gEngojBs="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kpat-24.12.0.tar.xz",
+    "hash": "sha256-S+Pr5i0nd7f1PWBltUDSvlKutBlpQns8qp1cqxUTiwI="
   },
   "kpimtextedit": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kpimtextedit-24.08.3.tar.xz",
-    "hash": "sha256-fSTukD/dIj69KBegeiGuewKkT3AJO4D6NCHn+rbBD5Q="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kpimtextedit-24.12.0.tar.xz",
+    "hash": "sha256-P/hlpjGa8wF+8Hv/7WvNOb4CbJVSIUrq2QIa2XLvf1U="
   },
   "kpkpass": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kpkpass-24.08.3.tar.xz",
-    "hash": "sha256-us4qnRHXEtWlufHmHBOzOuRQop23MN6AdZfkzOxD6kg="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kpkpass-24.12.0.tar.xz",
+    "hash": "sha256-gD8qIi6ETwmzrGjw7ixAMtKjaUxgsRiKnFUn5k4mwks="
   },
   "kpmcore": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kpmcore-24.08.3.tar.xz",
-    "hash": "sha256-OioQrUeXa1lu+KVhKXu0OfC5AnGU1EwRNeg/os8+wiU="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kpmcore-24.12.0.tar.xz",
+    "hash": "sha256-z8wmWQJoDxUDHpZvhtXSpOfKEkq8u0QoGZQiqyBUYes="
   },
   "kpublictransport": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kpublictransport-24.08.3.tar.xz",
-    "hash": "sha256-Y1i418bcGQCO6eWF05PbjxQcbV93z8GPPTDnpNa8ZP0="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kpublictransport-24.12.0.tar.xz",
+    "hash": "sha256-seD5SYIZ5XM9R9LItgCCIB6ihSFeOSgxpYcmfixoMlA="
   },
   "kqtquickcharts": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kqtquickcharts-24.08.3.tar.xz",
-    "hash": "sha256-Q9hZNNgHAsmvpLM3KPPwqjPTC4shwfybgZwZ31gYd/s="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kqtquickcharts-24.12.0.tar.xz",
+    "hash": "sha256-Hi+5ZZsSWF0+111MBax+CwD2jL/mvFKuTg3xb+hQMOk="
   },
   "krdc": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/krdc-24.08.3.tar.xz",
-    "hash": "sha256-LwSkCENHAq7knK+cAZPDRxoEnzQbDoo2p3Pn7ZOBCvA="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/krdc-24.12.0.tar.xz",
+    "hash": "sha256-cXRgSlATS7I72nfpBJhrFw+eNeQdg84i6iRXYIKQwpY="
   },
   "krecorder": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/krecorder-24.08.3.tar.xz",
-    "hash": "sha256-U2l3kWk7wvpzgbJ6KnBgoLkPcksFKznWy0S5lTz+03g="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/krecorder-24.12.0.tar.xz",
+    "hash": "sha256-q0ycxv+V/XUDkHUmq6APr5f0s/ocvfAg3yt7nYDMqvI="
   },
   "kreversi": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kreversi-24.08.3.tar.xz",
-    "hash": "sha256-hDbTC/prjMrOAgrTTuWL9quJ9t0+QTe9KV3T3RBVf3A="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kreversi-24.12.0.tar.xz",
+    "hash": "sha256-8DGfixTsM4mE3COMNm9yYwSaJAH6WHSBqPl3bEYTHT4="
   },
   "krfb": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/krfb-24.08.3.tar.xz",
-    "hash": "sha256-S2IThzVr22wwZAXjDivUhZoXDHgZOasKEg+yBuKajH4="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/krfb-24.12.0.tar.xz",
+    "hash": "sha256-VZF+tRP9xM10XE+wttjn3PzziOVMbV6lKuvIjbptSfQ="
   },
   "kross-interpreters": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kross-interpreters-24.08.3.tar.xz",
-    "hash": "sha256-GRA08Sav8dWi8DgUMSgeXD7lKICyiY5rlP4PtaoSsPI="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kross-interpreters-24.12.0.tar.xz",
+    "hash": "sha256-GiUVzHm/A2zfRCgcGuLiCNgtoYacrjePd8qC1+ncNSk="
   },
   "kruler": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kruler-24.08.3.tar.xz",
-    "hash": "sha256-BcaIHNn96y797CXKDjDywRNel3U95gt3mQZ+yETs1cY="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kruler-24.12.0.tar.xz",
+    "hash": "sha256-1SLVt8lkjKhLjxef4+6oyceGqcwWQdpVZbEUDcocfFw="
   },
   "ksanecore": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/ksanecore-24.08.3.tar.xz",
-    "hash": "sha256-ebJB7naKv2aHIeLczJRFBBoolxYgivqngylArlj+7/o="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/ksanecore-24.12.0.tar.xz",
+    "hash": "sha256-PVJ10YK+m4aesmaIGVq+N73HxV2sZpN3qbzn2EdECCk="
   },
   "kshisen": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kshisen-24.08.3.tar.xz",
-    "hash": "sha256-+91uYtsfwGCkBe0Vk8nhFEm/TjNwtbNe/Cc/AoARJUY="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kshisen-24.12.0.tar.xz",
+    "hash": "sha256-xQ6ZFKBXPG3KuOvqLRgVIs9ncFnqo0Ghkj1FKcN8Jns="
   },
   "ksirk": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/ksirk-24.08.3.tar.xz",
-    "hash": "sha256-RJsgK3QzWbzkxYn6sNpLF5EtrBLNygp/hdXK5sDwKKY="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/ksirk-24.12.0.tar.xz",
+    "hash": "sha256-CwzzCKXvOwkczJqIx1wdFIRp1tT7ouR/vcENVbriCXw="
   },
   "ksmtp": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/ksmtp-24.08.3.tar.xz",
-    "hash": "sha256-VpdWxuAAwSzWqeBHW7PcBbIuu4KteeqVpfB425YOQbU="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/ksmtp-24.12.0.tar.xz",
+    "hash": "sha256-f7lJbt1XGZsq66PvqOelhOgJOmepHBFDE0YO/HiMRXA="
   },
   "ksnakeduel": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/ksnakeduel-24.08.3.tar.xz",
-    "hash": "sha256-9Ho1I7EpUvUj5MLjEroh3bGt5UbK/i8IsgAKZlnX3ts="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/ksnakeduel-24.12.0.tar.xz",
+    "hash": "sha256-onTxvanZE2oUHQelMqSLg9o8ikicp023lwAP0ENrcYg="
   },
   "kspaceduel": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kspaceduel-24.08.3.tar.xz",
-    "hash": "sha256-WTQVrzvHqe8WDHouOMPcWVNT9b3DNy+3CAXhgaHaj08="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kspaceduel-24.12.0.tar.xz",
+    "hash": "sha256-nSNuSfkg9qgqSA1Zw2jQQiEQioIO0tZEEd7wFO8WgEs="
   },
   "ksquares": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/ksquares-24.08.3.tar.xz",
-    "hash": "sha256-Nfkh8DFgTl1z+6MycQB3e+85Rzq+DdKh/y0PqHSNLog="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/ksquares-24.12.0.tar.xz",
+    "hash": "sha256-NRCAoHpvn5Xje2towDQSRMCqXWBlbz208jyRPntTyZw="
   },
   "ksudoku": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/ksudoku-24.08.3.tar.xz",
-    "hash": "sha256-AjEMlxORG9KQrpa9FfZKr+G2F0hhpiC1H/hwUw5qlik="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/ksudoku-24.12.0.tar.xz",
+    "hash": "sha256-PKt0gAGy/zrtADvq+BCifyPL90Fi0whTF22GhPKtElk="
   },
   "ksystemlog": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/ksystemlog-24.08.3.tar.xz",
-    "hash": "sha256-PlhOgGUOVExZQerMWH2w8YP+IaGIKsKg7n2J2cm7WfI="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/ksystemlog-24.12.0.tar.xz",
+    "hash": "sha256-GzHu+0x2qJLZpsClJJCz6dQszgAEDT6lM6iQ8vvzmDo="
   },
   "kteatime": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kteatime-24.08.3.tar.xz",
-    "hash": "sha256-xcHNEXMKmLtU6T0GmWimngFtzkRfWb8yK2FUGIUDjCE="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kteatime-24.12.0.tar.xz",
+    "hash": "sha256-63fBqwKMxyjxhagC1xzNbQxLe1AWH5pDX7cxb3l37cE="
   },
   "ktimer": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/ktimer-24.08.3.tar.xz",
-    "hash": "sha256-8t4QOabmVfH5l3jClvCB1e8wdMorqpEZbL22paKpIPU="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/ktimer-24.12.0.tar.xz",
+    "hash": "sha256-I1jR3lGt1B9hcHjlm+Z/SbcUoDKdG7E6MrBmrOORS/8="
   },
   "ktnef": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/ktnef-24.08.3.tar.xz",
-    "hash": "sha256-BgEjZXvjmr9X7yYpdLTpce5J3c5Qi44846J+PvyAyFg="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/ktnef-24.12.0.tar.xz",
+    "hash": "sha256-CnZ30qz34l9RmeGs2aNCI3Dv+aMJ3dJ3QGV3aMvdBmA="
   },
   "ktorrent": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/ktorrent-24.08.3.tar.xz",
-    "hash": "sha256-NwW5vb1dpR2ooNAGuaem2wMub3Bh4icJwRRqpdF8rUA="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/ktorrent-24.12.0.tar.xz",
+    "hash": "sha256-H2GnrRnqywvH3fXQYMHf3nbbZee9vCSnpBp4+QGYKZM="
   },
   "ktouch": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/ktouch-24.08.3.tar.xz",
-    "hash": "sha256-/6hbLejUVLQfyKntkgMuHEVoSZCHLKlYYZulNB4SfuA="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/ktouch-24.12.0.tar.xz",
+    "hash": "sha256-1XHvv0yGcZz4HLmlfuCDN+JSqiJOJD/r50JNIG4t23k="
   },
   "ktrip": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/ktrip-24.08.3.tar.xz",
-    "hash": "sha256-t/hrYOMwqSxIBCPxJYfarw0/tqPKU6HFa7VGioMhVLY="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/ktrip-24.12.0.tar.xz",
+    "hash": "sha256-zCY75koOumioH23bwMG1qL0AfMK6D25vBUeui2cW6qo="
   },
   "ktuberling": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/ktuberling-24.08.3.tar.xz",
-    "hash": "sha256-jiqTClaZmCccVR1TUg68Kyf7piJm43Sm1z175Eql0/U="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/ktuberling-24.12.0.tar.xz",
+    "hash": "sha256-b0/r3NZdjLA6FTLGAS3se0Vh7UjPlafq3pLNkOcf+rE="
   },
   "kturtle": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kturtle-24.08.3.tar.xz",
-    "hash": "sha256-Atg243ethCjZFJpfVJbwxsIt3zYvkicxMOSfS4Zkdbk="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kturtle-24.12.0.tar.xz",
+    "hash": "sha256-4MIxD7zXa65N0z41dz8dfVW5cRfmu/eIe1IIgAqpR0w="
   },
   "kubrick": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kubrick-24.08.3.tar.xz",
-    "hash": "sha256-JSCj+3ss0ZbrFk1i4RPxcK7CJdtIaAkaD9XLWPaDVBw="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kubrick-24.12.0.tar.xz",
+    "hash": "sha256-tY+qJbOygEi+3f3ezBmlVGnl0SDjqQuikEE9Zm2q3V8="
+  },
+  "kunifiedpush": {
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kunifiedpush-24.12.0.tar.xz",
+    "hash": "sha256-uplRb+cjdq+jBzCn5/4y7xj4BUt+gfUDdymeoJwJ5E8="
   },
   "kwalletmanager": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kwalletmanager-24.08.3.tar.xz",
-    "hash": "sha256-rr0MDZMnZhd0oTfxpXX0uJXv8AhfPIOyH7EAi3uxpL8="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kwalletmanager-24.12.0.tar.xz",
+    "hash": "sha256-XCvuqtue+8u56/+JRaV9WAbMytjnioUU9XglOHFElZY="
   },
   "kwave": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kwave-24.08.3.tar.xz",
-    "hash": "sha256-ij0Ys8OkBFHGC0mJuqsWIgK/qoQuACZeqzABPekZCIU="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kwave-24.12.0.tar.xz",
+    "hash": "sha256-cR6sa+r079+7PbusX/CDi81lW3OPzjtbSk8r+rH0wT4="
   },
   "kweather": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kweather-24.08.3.tar.xz",
-    "hash": "sha256-N6CgnUlTz0wnnRcQ7K5zdiFm2O1UuLuAHMF3BJe1vU0="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kweather-24.12.0.tar.xz",
+    "hash": "sha256-msuJjwgqW2/DGHNmwS1R3edci1CteFAF8+rfjC6hmjQ="
   },
   "kweathercore": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kweathercore-24.08.3.tar.xz",
-    "hash": "sha256-nIBnOFXLf6Z7VVJ1P/uAOWcqNmIPt5BpDEC7HAb9Pf0="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kweathercore-24.12.0.tar.xz",
+    "hash": "sha256-80cPr0QI4OeoyNGpE9P3vP9LsEMHljAZz5jSelIvdVk="
   },
   "kwordquiz": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/kwordquiz-24.08.3.tar.xz",
-    "hash": "sha256-4vsCwjjW9nt6z8jT3E5+vUZEvmqeMMh6nsPLRTogqho="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/kwordquiz-24.12.0.tar.xz",
+    "hash": "sha256-pmiHbWiur+b+kNh0LXYTFoelIhaTIfwEZZimnhpw9Io="
   },
   "libgravatar": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/libgravatar-24.08.3.tar.xz",
-    "hash": "sha256-FjahE3Sx7zC69Xdku/cahT6CBTgMQU2SbuWp8GqcieM="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/libgravatar-24.12.0.tar.xz",
+    "hash": "sha256-7VDtN15DWyP5DoqdY51q1Vp032gAVZ1TjK4W7DhaPWw="
   },
   "libkcddb": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/libkcddb-24.08.3.tar.xz",
-    "hash": "sha256-xCddlKTLhkzeUGEBe1I6IgypU6Y2updVvWNdne+UGxk="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/libkcddb-24.12.0.tar.xz",
+    "hash": "sha256-a+7xsH2+KXDBtWE/jpj/+gCLjiydN6YBFhRDTOt3GUQ="
   },
   "libkcompactdisc": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/libkcompactdisc-24.08.3.tar.xz",
-    "hash": "sha256-jVRIC/JWigt5nGYxRZv20RE+IVPB1WSu/z5G/SwIQUU="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/libkcompactdisc-24.12.0.tar.xz",
+    "hash": "sha256-m+qFgrz2Os/rx7ZwGO3GhJsy8wa8akXtuQ8zBI1PvI4="
   },
   "libkdcraw": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/libkdcraw-24.08.3.tar.xz",
-    "hash": "sha256-8QbAgaNtwTlcNs6VBBG3YOvZFWsAK8eOEnHuHmItAFU="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/libkdcraw-24.12.0.tar.xz",
+    "hash": "sha256-C0tgZ/02LSGPbuCIxmHEKy9VzZ46i9+4Lv7Za9aCYlw="
   },
   "libkdegames": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/libkdegames-24.08.3.tar.xz",
-    "hash": "sha256-a8suDGc3+bipRunQuXQWT7BbQWVjK7WXQ/sZ4E2/lO4="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/libkdegames-24.12.0.tar.xz",
+    "hash": "sha256-2RnoI1slB2Z9AuIbaHH1Vth6t06rbApaZdMTzM1oh2U="
   },
   "libkdepim": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/libkdepim-24.08.3.tar.xz",
-    "hash": "sha256-D4M0bjeTTt9ci+Jdr4Lj9pKh67KRL3B9LlXYl3dg/QU="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/libkdepim-24.12.0.tar.xz",
+    "hash": "sha256-e7sD13eAI5n1DVH02wbkmNPvXiw8+HhwIk9tXnuCxPc="
   },
   "libkeduvocdocument": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/libkeduvocdocument-24.08.3.tar.xz",
-    "hash": "sha256-2b/U5/Z7FZNSpebBL+7yuR6uRESVFUMvtyw0WjfE8cQ="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/libkeduvocdocument-24.12.0.tar.xz",
+    "hash": "sha256-+FXqwKsfo8rxd3SE7yHqDmb/ZA5amPfe0pqC0Cqi4Ww="
   },
   "libkexiv2": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/libkexiv2-24.08.3.tar.xz",
-    "hash": "sha256-nzhlQRr7WUrS2p8pB+USQnf2Yr4/TGFL1NXMw2z7iQY="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/libkexiv2-24.12.0.tar.xz",
+    "hash": "sha256-J8eRnROrfUgcBk8RWDH9TidjVL8bYa30g1Dij6tnMPY="
   },
   "libkgapi": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/libkgapi-24.08.3.tar.xz",
-    "hash": "sha256-txNb+l/g3qQ5H4EtSqGNCK3BFgZ0YWjwq7weUPq6TEc="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/libkgapi-24.12.0.tar.xz",
+    "hash": "sha256-PtPiNwzdvGr0gwQf/FQC8WZfrgpC5xjDg3eSSkPULdY="
   },
   "libkleo": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/libkleo-24.08.3.tar.xz",
-    "hash": "sha256-vnCyeQu3+MRuHiil0oAC+5Z/EC9Bavvuc4gS28T9f+o="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/libkleo-24.12.0.tar.xz",
+    "hash": "sha256-+RZ4U4boe8k4HMmk/3UCp0/H4w6x1ugvnETtS66fEHc="
   },
   "libkmahjongg": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/libkmahjongg-24.08.3.tar.xz",
-    "hash": "sha256-9bcW9cvNpNzhYdkP2al95JF++XJUBLIOJi3hs4+Xb7c="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/libkmahjongg-24.12.0.tar.xz",
+    "hash": "sha256-5iAo3wEUsXjsii/Ak/nmhQY/qYfJIqHKDGTp2QU4DLA="
   },
   "libkomparediff2": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/libkomparediff2-24.08.3.tar.xz",
-    "hash": "sha256-7ZCY7HfVbh7o4ogUwo9tA0rz8XI+q1sn3+cVJmnpemc="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/libkomparediff2-24.12.0.tar.xz",
+    "hash": "sha256-+nKdXo3MPUWqBBKSshmJMUwtPsc/AMpDb+J/WAALbnk="
   },
   "libksane": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/libksane-24.08.3.tar.xz",
-    "hash": "sha256-Z4VepFisnTeSXwn1gWyIE6HbBPScEIA7wSZbnVZt4a8="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/libksane-24.12.0.tar.xz",
+    "hash": "sha256-NeB5JnoGmQZiejulMpfxgb4NKO9IOAbQ++JJIHQeHBQ="
   },
   "libksieve": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/libksieve-24.08.3.tar.xz",
-    "hash": "sha256-e6J0yy3amx2+U5tLSrddChQCZ1R9gRT3sPVjxUfTrpk="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/libksieve-24.12.0.tar.xz",
+    "hash": "sha256-xIaZ6q/gTQmgrNE06MPRDz247zoBeSOSNJmyXRIDUnI="
   },
   "libktorrent": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/libktorrent-24.08.3.tar.xz",
-    "hash": "sha256-WCQyh+eKhqISr0AMw8/E3tGgg3ouu/aJjutntbsC1Pw="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/libktorrent-24.12.0.tar.xz",
+    "hash": "sha256-jUXrzrkASykF0BU4PlwM2ioV2GlSfzuwEPOoN9TzL1E="
   },
   "lokalize": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/lokalize-24.08.3.tar.xz",
-    "hash": "sha256-5Lh1/0pUlLV8CzjkHEDxkSwOiBh9ikDoOKEYd0ZNltI="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/lokalize-24.12.0.tar.xz",
+    "hash": "sha256-tTxpQagOgNecyjTf8Bq/IyKYyEdJCc9P05AokJjQxaw="
   },
   "lskat": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/lskat-24.08.3.tar.xz",
-    "hash": "sha256-LowGxV6auDlei7Tz4ZRlVkf5/+ZV4xZZOGJ9QSd+xVQ="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/lskat-24.12.0.tar.xz",
+    "hash": "sha256-evLaPwO9/RiUiZaD5uBYtYJOvvsZwvNRRx5oXdIH+ss="
   },
   "mailcommon": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/mailcommon-24.08.3.tar.xz",
-    "hash": "sha256-2Dp3eMKniqgGGAZRhrBOLkEYU6WX73EM2s7LMHCpZwo="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/mailcommon-24.12.0.tar.xz",
+    "hash": "sha256-QJ6PwhiDkumuFFLUQ+7TPsP7wBerp+fgrgLdB1jPHh0="
   },
   "mailimporter": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/mailimporter-24.08.3.tar.xz",
-    "hash": "sha256-yBswt2RNMVpmfRWPb1GekUSo+zNT9HTldvQdOVZDWM0="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/mailimporter-24.12.0.tar.xz",
+    "hash": "sha256-mO+CdaPrvSoj2uuGEd5ut3HI9lDSMMo3F28Yww8AGZM="
   },
   "marble": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/marble-24.08.3.tar.xz",
-    "hash": "sha256-xTwfqnQeG0JFlMICH6TtxiBSjoYs7/KAyzyVLRryA3E="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/marble-24.12.0.tar.xz",
+    "hash": "sha256-o0fxNNFCi9RriGu0GikqL+xK6k3idL/3PNi4mU+SBXY="
   },
   "markdownpart": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/markdownpart-24.08.3.tar.xz",
-    "hash": "sha256-/ieShY/VIHxv5w9b30sOvDAAH49ysIBm1htmjSMWs0c="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/markdownpart-24.12.0.tar.xz",
+    "hash": "sha256-ekcCBfo5tg2BRy8WF+sf5MhpmgYfqtCQ4UoF0jt7+PA="
   },
   "massif-visualizer": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/massif-visualizer-24.08.3.tar.xz",
-    "hash": "sha256-Bb+axo5XxJy9OfSAMoamfTiem7oU9suH7vpT7BO2cts="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/massif-visualizer-24.12.0.tar.xz",
+    "hash": "sha256-c4q4X4XTkctUGiJmK4JWgrHB2ZpoUbZtXGXHE1Ud1S4="
   },
   "mbox-importer": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/mbox-importer-24.08.3.tar.xz",
-    "hash": "sha256-sf/6sawemXbXdfkZrJmeTC3L3uRniHAPzD8uVJw7c8Y="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/mbox-importer-24.12.0.tar.xz",
+    "hash": "sha256-7O6krnWpSsdYSGp6Od/AnE1jo6jfjgN5/cTxuP6LJ3M="
   },
   "merkuro": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/merkuro-24.08.3.tar.xz",
-    "hash": "sha256-IFe0hLbClA9UMKTGz6+RzfJ/e7Hfd4B/BBQ6lDMflyI="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/merkuro-24.12.0.tar.xz",
+    "hash": "sha256-M1VAxOxHRB9/Cd8iTT3Ur/V1jDd+QcII/KMf3vzyDqs="
   },
   "messagelib": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/messagelib-24.08.3.tar.xz",
-    "hash": "sha256-5nzoHyJ8n61MQYGGO1Zi8tGHyIQq2OXYLFHu6ycv290="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/messagelib-24.12.0.tar.xz",
+    "hash": "sha256-nv95W14S0wujMXFELeOjvWZ3IDnxkhTlU4TpWW/IL/Y="
   },
   "mimetreeparser": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/mimetreeparser-24.08.3.tar.xz",
-    "hash": "sha256-enTQiEyI0+0N2rD2qzNwn4qDTJHXoZ1Btmwj46lPI4Q="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/mimetreeparser-24.12.0.tar.xz",
+    "hash": "sha256-GZTOsHBLsS7/CKWFCnmGrNmZeeJIiJyWMauo+C5C2rY="
   },
   "minuet": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/minuet-24.08.3.tar.xz",
-    "hash": "sha256-b88vWb5tkHniaKcKlpceuZHMrCkQDfz9l+cPpBqgX6A="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/minuet-24.12.0.tar.xz",
+    "hash": "sha256-qgCXzyqv29x2xyO2uUeiUam5uW8GZgNnw4h6A5LR7dk="
   },
   "neochat": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/neochat-24.08.3.tar.xz",
-    "hash": "sha256-8omI9o6/QFsMRIq5+OTdrOgZ4I6G+tnWshSbuY59Dwk="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/neochat-24.12.0.tar.xz",
+    "hash": "sha256-yI+CkldbcpjK1/Qm3sJq7zPNPabdG+ZUhENlB7Rh7rY="
   },
   "okular": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/okular-24.08.3.tar.xz",
-    "hash": "sha256-s5irMwLt1UDFbd2CbzHYOiRumlPIalLgMzR6uUf+3Js="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/okular-24.12.0.tar.xz",
+    "hash": "sha256-glgFjEAlSuiIo/hbKFY7KbEWSWryNbM1RJMjpfJeV9E="
   },
   "palapeli": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/palapeli-24.08.3.tar.xz",
-    "hash": "sha256-2jllu4rBF9ldlHQ0lY1b9AkkfD7JFrdH2mhWmO1exfk="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/palapeli-24.12.0.tar.xz",
+    "hash": "sha256-lRw5mTgrdUa8KYEyqv/iq0IE3MnNOMMfstitxgm1p1U="
   },
   "parley": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/parley-24.08.3.tar.xz",
-    "hash": "sha256-M2UVyaZ8h2xMSIcf5i3IDSYbJS9tvhp4ixJ8mIsJ1i0="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/parley-24.12.0.tar.xz",
+    "hash": "sha256-ndoDcvho9w2vNjQ/vqRYyY837/valyinoGb50mE5tn8="
   },
   "partitionmanager": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/partitionmanager-24.08.3.tar.xz",
-    "hash": "sha256-ej2bp6wWA6TEAkJw3mQOCansrnYVnrynD2QCumB9+c0="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/partitionmanager-24.12.0.tar.xz",
+    "hash": "sha256-8kUTK9TntFg7o78EZoTlFtLyOnUrTq1A14iHACH+F3s="
   },
   "picmi": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/picmi-24.08.3.tar.xz",
-    "hash": "sha256-Ow5JOxfZE7+32AR7s0WIBWgWr/2s7fVwqn0P9VruWsA="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/picmi-24.12.0.tar.xz",
+    "hash": "sha256-W4TwsHcGFtx+/d5vLFrqfdb4+3bDbhvNhJNM37mfFUk="
   },
   "pimcommon": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/pimcommon-24.08.3.tar.xz",
-    "hash": "sha256-zMJHB39dS1NPS6viAhtoLoxXGdV0M06Fn9pEAFcvOy0="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/pimcommon-24.12.0.tar.xz",
+    "hash": "sha256-vMqYYHJhIjSmJ8FXd6UwA5kEYVKIuc4NDSD5dcCt7CQ="
   },
   "pim-data-exporter": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/pim-data-exporter-24.08.3.tar.xz",
-    "hash": "sha256-K6h8ZA7xNtT4J4GVL8AXvuUM4ZGcWUpmWcTxLMr6GXc="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/pim-data-exporter-24.12.0.tar.xz",
+    "hash": "sha256-1UQDTzpeoptb1FvXV9JXFi+xDSr/rf9SoAu/HvH44G8="
   },
   "pim-sieve-editor": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/pim-sieve-editor-24.08.3.tar.xz",
-    "hash": "sha256-ANFvMOzfcw+EowDW3HkPVvr5AaxlkSgsOJvcBwfdbrc="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/pim-sieve-editor-24.12.0.tar.xz",
+    "hash": "sha256-Gzes+TywfQZvenVC5BBL7xsXBiWEeL7Aa03CSwPYzdg="
   },
   "plasmatube": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/plasmatube-24.08.3.tar.xz",
-    "hash": "sha256-4BvTTMUVixK6qmZSVthQVo7mnVVWpDul47l4OloqvDw="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/plasmatube-24.12.0.tar.xz",
+    "hash": "sha256-NmVNK27BuM4oIlP6eFadrPfZGJGfllvZWb9ZJKCLdI4="
   },
   "poxml": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/poxml-24.08.3.tar.xz",
-    "hash": "sha256-2AucL394qkNnngQHGc94vQWCPFMV1pp2GtknA5dWBvY="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/poxml-24.12.0.tar.xz",
+    "hash": "sha256-NFfR7uBV3Wmt9sqX8eDbTTfJmPEjRhYK1vae9mQA/qU="
   },
   "qmlkonsole": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/qmlkonsole-24.08.3.tar.xz",
-    "hash": "sha256-teDdQaSF1nKQjq/2LKHOff4xEvohjf/6z1+K72TcgCo="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/qmlkonsole-24.12.0.tar.xz",
+    "hash": "sha256-u6mopW42ZalfgY6cxtlS7svvi1H1A4ymw/3qX4nRrwM="
   },
   "rocs": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/rocs-24.08.3.tar.xz",
-    "hash": "sha256-JWW8s5KIXPCeQCyKPLsz7jKGVIVynIbABPFfcDsDwtE="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/rocs-24.12.0.tar.xz",
+    "hash": "sha256-3Ls/rCAFfqP8Zb7jpUxafZBBTGI0NUwOkYFOKd5OvXo="
   },
   "signon-kwallet-extension": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/signon-kwallet-extension-24.08.3.tar.xz",
-    "hash": "sha256-saRfaA3oClP876twfbrt11DDwfxjjZm9nGplwRoL/I4="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/signon-kwallet-extension-24.12.0.tar.xz",
+    "hash": "sha256-qvDKm0KGfCoDf9mDy0JyCzqHJDIm1dbtjNp9DORm5Dg="
   },
   "skanlite": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/skanlite-24.08.3.tar.xz",
-    "hash": "sha256-DnJ1elBP5zrdtBZXMrjJ3Uek2GsW8BPr6xOeWcKKxeM="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/skanlite-24.12.0.tar.xz",
+    "hash": "sha256-5PmFD8m5zs0E1pWr6Hy/kaMrDuWL9WzN8TRwcnqzIuY="
   },
   "skanpage": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/skanpage-24.08.3.tar.xz",
-    "hash": "sha256-J3Rqaw69+ZeHtNsutHb4IgH/deYC6cJPqcdwLX0/Dyo="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/skanpage-24.12.0.tar.xz",
+    "hash": "sha256-n6F2sq39ahAx+YXOcnt9RDQcVueTPQawQ5wPx26eMXQ="
   },
   "skladnik": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/skladnik-24.08.3.tar.xz",
-    "hash": "sha256-yX6LSDsAkxPUGl6f+TvCNAEYKi7aBrGS+bwRIRgKDu4="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/skladnik-24.12.0.tar.xz",
+    "hash": "sha256-GlxLiRAJ0y/1TNQmyjCz1I9fzMZDCb+HkwjYoHEM8is="
   },
   "spectacle": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/spectacle-24.08.3.tar.xz",
-    "hash": "sha256-RHq0YqB+zVg8q4ec5xGPv8RjWzcKAPEOFJeLH5umbfs="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/spectacle-24.12.0.tar.xz",
+    "hash": "sha256-CRIQtrYapyX4CKDAtw3hZLisft5Syj9WoBIZGi/N8OI="
   },
   "step": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/step-24.08.3.tar.xz",
-    "hash": "sha256-Eawo5Sfrhm3lFc3+NXFg7No1OCozkS+VJHkdKEhxZEg="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/step-24.12.0.tar.xz",
+    "hash": "sha256-ZZSg4Ctfl3XDQGOMEyCS52x9jxb72U1upjA/pwqV/lo="
   },
   "svgpart": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/svgpart-24.08.3.tar.xz",
-    "hash": "sha256-GknQkQ/g7Hf7vuLGQTpdBnrryKPbp1dHxiCHwpNgkd0="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/svgpart-24.12.0.tar.xz",
+    "hash": "sha256-rB0kVk9YKzbSaytKsGZLOUNorREjUJ2bB16Oa95oTEE="
   },
   "sweeper": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/sweeper-24.08.3.tar.xz",
-    "hash": "sha256-pemnfrmYazZV6LZZFOZlfbZgMvIO0vmdgNPFQjrbCB8="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/sweeper-24.12.0.tar.xz",
+    "hash": "sha256-MlSIfFc0K9/LsF0xYPXK4cy7keSktWh2cmsWzm4gkaI="
   },
   "telly-skout": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/telly-skout-24.08.3.tar.xz",
-    "hash": "sha256-oKtz34mLc93/GIq3yfhgMsnzpCsJ9MEYwXrCi7JeYio="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/telly-skout-24.12.0.tar.xz",
+    "hash": "sha256-ZZcW8oeVsyC4Mr5D40ciGDdg3QqkMFZzr8Bl+F/alWA="
   },
   "tokodon": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/tokodon-24.08.3.tar.xz",
-    "hash": "sha256-4lBf0eCcEZAPQj+bkg5Ap4qPBy9TGSRZynz5EEDZh7g="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/tokodon-24.12.0.tar.xz",
+    "hash": "sha256-3rwGDxyFc9W5N62hygQykLs39Y9CDvSpyDJ2g+IfpTc="
   },
   "umbrello": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/umbrello-24.08.3.tar.xz",
-    "hash": "sha256-FtaGosz6yX8RmE3+c6PELXbqFiHMJavCJYIBeEs/nE8="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/umbrello-24.12.0.tar.xz",
+    "hash": "sha256-uXKtXxoYhwR6Axg53Jn7JwZ+ur2ybIDuXgd1DyuT8OU="
   },
   "yakuake": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/yakuake-24.08.3.tar.xz",
-    "hash": "sha256-pIevCty4BZJsptHDF6nscOPzq0tFUYshvLGgXdz5uRQ="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/yakuake-24.12.0.tar.xz",
+    "hash": "sha256-xIXGdkXzEuU+PiMr6am7cr4DPmu12v4BwZqj634ChGY="
   },
   "zanshin": {
-    "version": "24.08.3",
-    "url": "mirror://kde/stable/release-service/24.08.3/src/zanshin-24.08.3.tar.xz",
-    "hash": "sha256-g9Iv4sC+mP7f4bpJ7lDwgFlkDJOjSUwSVlYJDbyv5to="
+    "version": "24.12.0",
+    "url": "mirror://kde/stable/release-service/24.12.0/src/zanshin-24.12.0.tar.xz",
+    "hash": "sha256-aoSCX8deWwzgSuyN7NgGKYn1Rjq5T3b41ApfXMv2z5A="
   }
 }
\ No newline at end of file
diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
index 37921f442173..e1a734211cdb 100644
--- a/pkgs/kde/lib/mk-kde-derivation.nix
+++ b/pkgs/kde/lib/mk-kde-derivation.nix
@@ -55,6 +55,7 @@ let
       # FIXME: typo lol
       "ICS" = lib.licenses.isc;
       "BSD-3-clause" = lib.licenses.bsd3;
+      "BSD-3-Clauses" = lib.licenses.bsd3;
 
       # These are only relevant to Qt commercial users
       "Qt-Commercial-exception-1.0" = null;
diff --git a/pkgs/kde/misc/calligra/default.nix b/pkgs/kde/misc/calligra/default.nix
deleted file mode 100644
index ff407e1a142f..000000000000
--- a/pkgs/kde/misc/calligra/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  mkKdeDerivation,
-  lib,
-  fetchurl,
-  boost,
-  eigen,
-  imath,
-  libetonyek,
-  libgit2,
-  libodfgen,
-  librevenge,
-  libvisio,
-  libwpd,
-  libwpg,
-  libwps,
-  okular,
-  perl,
-  pkg-config,
-  poppler,
-  qtkeychain,
-  qtsvg,
-}:
-
-mkKdeDerivation rec {
-  pname = "calligra";
-  version = "4.0.1";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/calligra/calligra-${version}.tar.xz";
-    hash = "sha256-1AH15z9PG9wLNUjqGlCwrBd4we3jCmozWUTtf72I2V8=";
-  };
-
-  extraBuildInputs = [
-    boost
-    eigen
-    imath
-    libetonyek
-    libgit2
-    libodfgen
-    librevenge
-    libvisio
-    libwpd
-    libwpg
-    libwps
-    okular
-    poppler
-    qtkeychain
-    qtsvg
-  ];
-
-  extraNativeBuildInputs = [
-    perl
-    pkg-config
-  ];
-
-  # Recommended by the upstream packaging instructions. RELEASE_BUILD disables
-  # unmaintained components, like Braindump, from being built, and KDE_NO_DEBUG_OUTPUT
-  # is supposed to improve performance in the finished package.
-  extraCmakeFlags = [
-    (lib.cmakeBool "RELEASE_BUILD" true)
-    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-DKDE_NO_DEBUG_OUTPUT")
-  ];
-
-  meta = {
-    maintainers = with lib.maintainers; [
-      ebzzry
-      zraexy
-      sigmasquadron
-    ];
-    license = with lib.licenses; [
-      gpl2
-      lgpl2
-    ];
-    mainProgram = "calligralauncher";
-  };
-}
diff --git a/pkgs/kde/misc/kunifiedpush/default.nix b/pkgs/kde/misc/kunifiedpush/default.nix
deleted file mode 100644
index 6585f47b6680..000000000000
--- a/pkgs/kde/misc/kunifiedpush/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  mkKdeDerivation,
-  fetchurl,
-  qtwebsockets,
-  kdeclarative,
-  kpackage,
-}:
-mkKdeDerivation rec {
-  pname = "kunifiedpush";
-  version = "1.0.0";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/kunifiedpush/kunifiedpush-${version}.tar.xz";
-    sha256 = "sha256-Ld66ITBtAwcRTsUKLDgVnsYjWfn8bN1Y2jCjafvVUM8=";
-  };
-
-  extraBuildInputs = [
-    qtwebsockets
-    kdeclarative
-    kpackage
-  ];
-
-  meta.license = with lib.licenses; [
-    bsd2
-    bsd3
-    cc0
-    lgpl2Plus
-  ];
-  meta.mainProgram = "kunifiedpush-distributor";
-}
