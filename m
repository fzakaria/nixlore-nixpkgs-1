From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kdePackages: Gear 24.05.2 -> 24.08.0
Date: Thu, 22 Aug 2024 14:15:32 +0000
Message-ID: <336548.patch.65f5cbb5f294@nixpkgs.nixlore.dev>
In-Reply-To: <336548@nixpkgs.nixlore.dev>
References: <336548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336548/commits/65f5cbb5f29450dc32a2835aeb8cabfca2fedc09
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- kweathercore to gear
- kipi removed
- knotes removed
- kgraphviewer and massif-visualizer added
- kdevelop and friends to qt6
---
 .../scripts/kde/collect-missing-deps.py       |    6 +
 pkgs/kde/default.nix                          |    6 +-
 pkgs/kde/gear/akonadi-search/default.nix      |    2 +-
 pkgs/kde/gear/angelfish/default.nix           |    2 +-
 pkgs/kde/gear/ark/default.nix                 |   10 -
 pkgs/kde/gear/default.nix                     |    6 +-
 pkgs/kde/gear/francis/default.nix             |   10 -
 pkgs/kde/gear/kalarm/default.nix              |    3 +-
 pkgs/kde/gear/kdeconnect-kde/default.nix      |    4 -
 .../gear/kdeconnect-kde/remove-ssh-dss.patch  |   13 -
 pkgs/kde/gear/kdepim-addons/default.nix       |    2 +-
 pkgs/kde/gear/kdesdk-kio/default.nix          |    7 +-
 pkgs/kde/gear/kdev-php/default.nix            |    9 +-
 pkgs/kde/gear/kdev-python/default.nix         |    2 -
 pkgs/kde/gear/kdevelop/default.nix            |   43 +-
 pkgs/kde/gear/kgraphviewer/default.nix        |   14 +
 pkgs/kde/gear/kio-extras/default.nix          |    2 +-
 pkgs/kde/gear/kipi-plugins/default.nix        |    6 -
 pkgs/kde/gear/kirigami-gallery/default.nix    |    5 +-
 pkgs/kde/gear/kmime/default.nix               |    2 +
 pkgs/kde/gear/knotes/default.nix              |    9 -
 pkgs/kde/gear/kompare/default.nix             |    5 +-
 pkgs/kde/gear/konqueror/default.nix           |    3 +-
 pkgs/kde/gear/kontact/default.nix             |    2 -
 pkgs/kde/gear/kosmindoormap/default.nix       |    2 +
 pkgs/kde/gear/krdc/default.nix                |    6 +-
 pkgs/kde/gear/kweathercore/default.nix        |    9 +
 pkgs/kde/gear/libkipi/default.nix             |    6 -
 pkgs/kde/gear/libkomparediff2/default.nix     |    2 -
 pkgs/kde/gear/lokalize/default.nix            |   11 +-
 pkgs/kde/gear/massif-visualizer/default.nix   |   12 +
 pkgs/kde/gear/poxml/default.nix               |    2 -
 pkgs/kde/generated/dependencies.json          |    6 +-
 pkgs/kde/generated/licenses.json              |   81 +-
 pkgs/kde/generated/projects.json              |    2 +-
 pkgs/kde/generated/sources/gear.json          | 1512 ++++++++---------
 pkgs/kde/lib/mk-kde-derivation.nix            |    3 +
 pkgs/kde/misc/kdevelop-pg-qt/default.nix      |   30 +
 pkgs/kde/misc/kweathercore/default.nix        |   19 -
 39 files changed, 962 insertions(+), 914 deletions(-)
 delete mode 100644 pkgs/kde/gear/kdeconnect-kde/remove-ssh-dss.patch
 create mode 100644 pkgs/kde/gear/kgraphviewer/default.nix
 delete mode 100644 pkgs/kde/gear/kipi-plugins/default.nix
 delete mode 100644 pkgs/kde/gear/knotes/default.nix
 create mode 100644 pkgs/kde/gear/kweathercore/default.nix
 delete mode 100644 pkgs/kde/gear/libkipi/default.nix
 create mode 100644 pkgs/kde/gear/massif-visualizer/default.nix
 create mode 100644 pkgs/kde/misc/kdevelop-pg-qt/default.nix
 delete mode 100644 pkgs/kde/misc/kweathercore/default.nix

diff --git a/maintainers/scripts/kde/collect-missing-deps.py b/maintainers/scripts/kde/collect-missing-deps.py
index 3ec1411986c8..aec2c29588f0 100755
--- a/maintainers/scripts/kde/collect-missing-deps.py
+++ b/maintainers/scripts/kde/collect-missing-deps.py
@@ -73,6 +73,9 @@ OK_MISSING_BY_PACKAGE = {
     "kwin": {
         "display-info",  # newer versions identify as libdisplay-info
     },
+    "libksysguard": {
+        "Libcap",  # used to call setcap at build time and nothing else
+    },
     "mlt": {
         "Qt5",  # intentionally disabled
         "SWIG",
@@ -88,6 +91,9 @@ OK_MISSING_BY_PACKAGE = {
     "powerdevil": {
         "DDCUtil",  # cursed, intentionally disabled
     },
+    "print-manager": {
+        "PackageKitQt6",  # used for auto-installing drivers which does not work for obvious reasons
+    },
     "pulseaudio-qt": {
         "Qt6Qml",  # tests only
         "Qt6Quick",
diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 607b54d17c23..f16f625c7c64 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -55,13 +55,10 @@
       plasma-wayland-protocols = libsForQt5.plasma-wayland-protocols;
 
       selenium-webdriver-at-spi = null; # Used for integration tests that we don't run, stub
-      # Not ported to Qt6 yet
-      kdevelop-pg-qt = null;
-      okteta = null;
-      libmediawiki = null;
 
       alpaka = self.callPackage ./misc/alpaka {};
       kdiagram = self.callPackage ./misc/kdiagram {};
+      kdevelop-pg-qt = self.callPackage ./misc/kdevelop-pg-qt {};
       kdsoap-ws-discovery-client = self.callPackage ./misc/kdsoap-ws-discovery-client {};
       kirigami-addons = self.callPackage ./misc/kirigami-addons {};
       kio-extras-kf5 = self.callPackage ./misc/kio-extras-kf5 {};
@@ -69,7 +66,6 @@
       ktextaddons = self.callPackage ./misc/ktextaddons {};
       kunifiedpush = self.callPackage ./misc/kunifiedpush {};
       kup = self.callPackage ./misc/kup {};
-      kweathercore = self.callPackage ./misc/kweathercore {};
       marknote = self.callPackage ./misc/marknote {};
       mpvqt = self.callPackage ./misc/mpvqt {};
       oxygen-icons = self.callPackage ./misc/oxygen-icons {};
diff --git a/pkgs/kde/gear/akonadi-search/default.nix b/pkgs/kde/gear/akonadi-search/default.nix
index b71c82f4b2f7..fcc4b9d2c807 100644
--- a/pkgs/kde/gear/akonadi-search/default.nix
+++ b/pkgs/kde/gear/akonadi-search/default.nix
@@ -7,7 +7,7 @@
   cargo,
   rustc,
   # provided as callPackage input to enable easier overrides through overlays
-  cargoHash ? "sha256-po8ykNdP0+8gVUcebxqpo+p3Jm4DzZlskmgfBwzVc5s=",
+  cargoHash ? "sha256-XZ40qGBPRz7xyem3EP4+hzTliryxxDyGtvfjbNNVDQo=",
 }:
 mkKdeDerivation rec {
   pname = "akonadi-search";
diff --git a/pkgs/kde/gear/angelfish/default.nix b/pkgs/kde/gear/angelfish/default.nix
index 140bba4a1a0e..74a05ba11455 100644
--- a/pkgs/kde/gear/angelfish/default.nix
+++ b/pkgs/kde/gear/angelfish/default.nix
@@ -8,7 +8,7 @@
   cargo,
   rustc,
   # provided as callPackage input to enable easier overrides through overlays
-  cargoHash ? "sha256-GHXZKP4K5+ii2RyG9phllRSms4gRAl7kbFUyTUO59s0=",
+  cargoHash ? "sha256-y7iJGN3ATK3IT8ko64puGlFXBM9OZw9u8JenrOBDuFA=",
   qcoro,
 }:
 mkKdeDerivation rec {
diff --git a/pkgs/kde/gear/ark/default.nix b/pkgs/kde/gear/ark/default.nix
index 897d0c499a36..fb9c3d8e596f 100644
--- a/pkgs/kde/gear/ark/default.nix
+++ b/pkgs/kde/gear/ark/default.nix
@@ -1,21 +1,11 @@
 {
   mkKdeDerivation,
-  fetchpatch,
   libarchive,
   libzip,
 }:
 mkKdeDerivation {
   pname = "ark";
 
-  # Backport fix to clean up temporary folders with Qt 6.7
-  # FIXME: remove in next update
-  patches = [
-    (fetchpatch {
-      url = "https://invent.kde.org/utilities/ark/-/commit/85c5e26f581cf011638a53e62b92e1da8fd55fcd.patch";
-      hash = "sha256-ZjVdKgFoGE0Jme8JhGVn7+PODJqdwHQhglrHzsxePf8=";
-    })
-  ];
-
   extraBuildInputs = [libarchive libzip];
   meta.mainProgram = "ark";
 }
diff --git a/pkgs/kde/gear/default.nix b/pkgs/kde/gear/default.nix
index b0560b868ee3..303e3dde5da5 100644
--- a/pkgs/kde/gear/default.nix
+++ b/pkgs/kde/gear/default.nix
@@ -105,6 +105,7 @@
   kget = callPackage ./kget {};
   kgoldrunner = callPackage ./kgoldrunner {};
   kgpg = callPackage ./kgpg {};
+  kgraphviewer = callPackage ./kgraphviewer {};
   khangman = callPackage ./khangman {};
   khealthcertificate = callPackage ./khealthcertificate {};
   khelpcenter = callPackage ./khelpcenter {};
@@ -118,7 +119,6 @@
   kio-extras = callPackage ./kio-extras {};
   kio-gdrive = callPackage ./kio-gdrive {};
   kio-zeroconf = callPackage ./kio-zeroconf {};
-  kipi-plugins = callPackage ./kipi-plugins {};
   kirigami-gallery = callPackage ./kirigami-gallery {};
   kiriki = callPackage ./kiriki {};
   kiten = callPackage ./kiten {};
@@ -145,7 +145,6 @@
   knavalbattle = callPackage ./knavalbattle {};
   knetwalk = callPackage ./knetwalk {};
   knights = callPackage ./knights {};
-  knotes = callPackage ./knotes {};
   koko = callPackage ./koko {};
   kolf = callPackage ./kolf {};
   kollision = callPackage ./kollision {};
@@ -195,6 +194,7 @@
   kwalletmanager = callPackage ./kwalletmanager {};
   kwave = callPackage ./kwave {};
   kweather = callPackage ./kweather {};
+  kweathercore = callPackage ./kweathercore {};
   kwordquiz = callPackage ./kwordquiz {};
   libgravatar = callPackage ./libgravatar {};
   libkcddb = callPackage ./libkcddb {};
@@ -205,7 +205,6 @@
   libkeduvocdocument = callPackage ./libkeduvocdocument {};
   libkexiv2 = callPackage ./libkexiv2 {};
   libkgapi = callPackage ./libkgapi {};
-  libkipi = callPackage ./libkipi {};
   libkleo = callPackage ./libkleo {};
   libkmahjongg = callPackage ./libkmahjongg {};
   libkomparediff2 = callPackage ./libkomparediff2 {};
@@ -218,6 +217,7 @@
   mailimporter = callPackage ./mailimporter {};
   marble = callPackage ./marble {};
   markdownpart = callPackage ./markdownpart {};
+  massif-visualizer = callPackage ./massif-visualizer {};
   mbox-importer = callPackage ./mbox-importer {};
   merkuro = callPackage ./merkuro {};
   messagelib = callPackage ./messagelib {};
diff --git a/pkgs/kde/gear/francis/default.nix b/pkgs/kde/gear/francis/default.nix
index 66dd02f7d112..8e2494b65fe1 100644
--- a/pkgs/kde/gear/francis/default.nix
+++ b/pkgs/kde/gear/francis/default.nix
@@ -1,20 +1,10 @@
 {
   mkKdeDerivation,
-  fetchpatch,
   qtsvg,
   knotifications,
 }:
 mkKdeDerivation {
   pname = "francis";
 
-  patches = [
-    # Fix linking issue
-    # FIXME: remove in next update
-    (fetchpatch {
-      url = "https://invent.kde.org/utilities/francis/-/commit/4d5407a42e4871d66f4de4522fbbf83c35604550.patch";
-      hash = "sha256-p9DVc92e8QBDHwZybVLNzSH8dr0XmRzrnIT45YD9t/Q=";
-    })
-  ];
-
   extraBuildInputs = [qtsvg knotifications];
 }
diff --git a/pkgs/kde/gear/kalarm/default.nix b/pkgs/kde/gear/kalarm/default.nix
index abc93984456f..f795cd3bf68e 100644
--- a/pkgs/kde/gear/kalarm/default.nix
+++ b/pkgs/kde/gear/kalarm/default.nix
@@ -1,9 +1,10 @@
 {
   mkKdeDerivation,
   libcanberra,
+  libvlc,
 }:
 mkKdeDerivation {
   pname = "kalarm";
 
-  extraBuildInputs = [libcanberra];
+  extraBuildInputs = [libcanberra libvlc];
 }
diff --git a/pkgs/kde/gear/kdeconnect-kde/default.nix b/pkgs/kde/gear/kdeconnect-kde/default.nix
index 2381dd58c868..c8575ee51ea6 100644
--- a/pkgs/kde/gear/kdeconnect-kde/default.nix
+++ b/pkgs/kde/gear/kdeconnect-kde/default.nix
@@ -19,10 +19,6 @@ mkKdeDerivation {
       src = ./hardcode-sshfs-path.patch;
       sshfs = lib.getExe sshfs;
     })
-    # We build OpenSSH without ssh-dss support, so sshfs explodes at runtime.
-    # See: https://github.com/NixOS/nixpkgs/commit/6ee4b8c8bf815567f7d0fa131576d2b8c0a18167
-    # FIXME: upstream?
-    ./remove-ssh-dss.patch
   ];
 
   # Hardcoded as a QString, which is UTF-16 so Nix can't pick it up automatically
diff --git a/pkgs/kde/gear/kdeconnect-kde/remove-ssh-dss.patch b/pkgs/kde/gear/kdeconnect-kde/remove-ssh-dss.patch
deleted file mode 100644
index b404132f4e97..000000000000
--- a/pkgs/kde/gear/kdeconnect-kde/remove-ssh-dss.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/plugins/sftp/mounter.cpp b/plugins/sftp/mounter.cpp
-index 29e94f3b..0f300c63 100644
---- a/plugins/sftp/mounter.cpp
-+++ b/plugins/sftp/mounter.cpp
-@@ -122,7 +122,7 @@ void Mounter::onPacketReceived(const NetworkPacket &np)
-                       << QStringLiteral("-o") << QStringLiteral("IdentityFile=") + KdeConnectConfig::instance().privateKeyPath()
-                       << QStringLiteral("-o") << QStringLiteral("StrictHostKeyChecking=no") // Do not ask for confirmation because it is not a known host
-                       << QStringLiteral("-o") << QStringLiteral("UserKnownHostsFile=/dev/null") // Prevent storing as a known host
--                      << QStringLiteral("-o") << QStringLiteral("HostKeyAlgorithms=+ssh-dss\\,ssh-rsa") // https://bugs.kde.org/show_bug.cgi?id=351725
-+                      << QStringLiteral("-o") << QStringLiteral("HostKeyAlgorithms=+ssh-rsa") // https://bugs.kde.org/show_bug.cgi?id=351725
-                       << QStringLiteral("-o") << QStringLiteral("PubkeyAcceptedKeyTypes=+ssh-rsa") // https://bugs.kde.org/show_bug.cgi?id=443155
-                       << QStringLiteral("-o") << QStringLiteral("uid=") + QString::number(getuid())
-                       << QStringLiteral("-o") << QStringLiteral("gid=") + QString::number(getgid())
diff --git a/pkgs/kde/gear/kdepim-addons/default.nix b/pkgs/kde/gear/kdepim-addons/default.nix
index 20dfeeeba33d..d8cde9a4f896 100644
--- a/pkgs/kde/gear/kdepim-addons/default.nix
+++ b/pkgs/kde/gear/kdepim-addons/default.nix
@@ -8,7 +8,7 @@
   corrosion,
   alpaka,
   # provided as callPackage input to enable easier overrides through overlays
-  cargoHash ? "sha256-NygCWuhwODsmUxwsMZNChVYUMI7Ryu+0MxBIsZaelC8=",
+  cargoHash ? "sha256-ZKLoX6sMKc6o7cnmxPYXL0d+Lmh8+n6Ko6VR/CzfZGs=",
 }:
 mkKdeDerivation rec {
   pname = "kdepim-addons";
diff --git a/pkgs/kde/gear/kdesdk-kio/default.nix b/pkgs/kde/gear/kdesdk-kio/default.nix
index 24715d90f6c9..1ec970a818f6 100644
--- a/pkgs/kde/gear/kdesdk-kio/default.nix
+++ b/pkgs/kde/gear/kdesdk-kio/default.nix
@@ -1,4 +1,9 @@
-{mkKdeDerivation}:
+{
+  mkKdeDerivation,
+  perl,
+}:
 mkKdeDerivation {
   pname = "kdesdk-kio";
+
+  extraNativeBuildInputs = [perl];
 }
diff --git a/pkgs/kde/gear/kdev-php/default.nix b/pkgs/kde/gear/kdev-php/default.nix
index 79e34ab94b46..861bc9615b1c 100644
--- a/pkgs/kde/gear/kdev-php/default.nix
+++ b/pkgs/kde/gear/kdev-php/default.nix
@@ -1,6 +1,9 @@
-{mkKdeDerivation}:
+{
+  mkKdeDerivation,
+  kdevelop-pg-qt,
+}:
 mkKdeDerivation {
   pname = "kdev-php";
-  # FIXME(qt5)
-  meta.broken = true;
+
+  extraNativeBuildInputs = [kdevelop-pg-qt];
 }
diff --git a/pkgs/kde/gear/kdev-python/default.nix b/pkgs/kde/gear/kdev-python/default.nix
index 91a52fc7226c..6ddeff1b5850 100644
--- a/pkgs/kde/gear/kdev-python/default.nix
+++ b/pkgs/kde/gear/kdev-python/default.nix
@@ -1,6 +1,4 @@
 {mkKdeDerivation}:
 mkKdeDerivation {
   pname = "kdev-python";
-  # FIXME(qt5)
-  meta.broken = true;
 }
diff --git a/pkgs/kde/gear/kdevelop/default.nix b/pkgs/kde/gear/kdevelop/default.nix
index c38d6f93681b..cf506b1f91cc 100644
--- a/pkgs/kde/gear/kdevelop/default.nix
+++ b/pkgs/kde/gear/kdevelop/default.nix
@@ -1,11 +1,46 @@
 {
+  lib,
   mkKdeDerivation,
-  extra-cmake-modules,
+  qtwebengine,
+  qttools,
+  kdevelop-pg-qt,
+  pkg-config,
+  shared-mime-info,
+  apr,
+  aprutil,
+  boost,
+  libastyle,
+  libclang,
+  libllvm,
+  subversion,
 }:
 mkKdeDerivation {
   pname = "kdevelop";
 
-  extraBuildInputs = [extra-cmake-modules];
-  # FIXME(qt5)
-  meta.broken = true;
+  extraNativeBuildInputs = [
+    kdevelop-pg-qt
+    pkg-config
+    shared-mime-info
+  ];
+
+  extraPropagatedBuildInputs = [
+    qtwebengine
+  ];
+
+  extraBuildInputs = [
+    qttools
+    apr
+    aprutil
+    boost
+    libastyle
+    libclang
+    libllvm
+    subversion
+  ];
+
+  extraCmakeFlags = [
+    "-DCLANG_BUILTIN_DIR=${libclang.lib}/lib/clang/${lib.versions.major libclang.version}/include"
+    "-DAPR_CONFIG_PATH=${apr.dev}/bin"
+    "-DAPU_CONFIG_PATH=${aprutil.dev}/bin"
+  ];
 }
diff --git a/pkgs/kde/gear/kgraphviewer/default.nix b/pkgs/kde/gear/kgraphviewer/default.nix
new file mode 100644
index 000000000000..de47a29cb6a1
--- /dev/null
+++ b/pkgs/kde/gear/kgraphviewer/default.nix
@@ -0,0 +1,14 @@
+{
+  mkKdeDerivation,
+  pkg-config,
+  qt5compat,
+  qtsvg,
+  boost,
+  graphviz,
+}:
+mkKdeDerivation {
+  pname = "kgraphviewer";
+
+  extraNativeBuildInputs = [ pkg-config ];
+  extraBuildInputs = [ qt5compat qtsvg boost graphviz ];
+}
diff --git a/pkgs/kde/gear/kio-extras/default.nix b/pkgs/kde/gear/kio-extras/default.nix
index 18cf46294137..79a5cb405ae4 100644
--- a/pkgs/kde/gear/kio-extras/default.nix
+++ b/pkgs/kde/gear/kio-extras/default.nix
@@ -19,7 +19,7 @@
 mkKdeDerivation {
   pname = "kio-extras";
 
-  extraNativeBuildInputs = [pkg-config shared-mime-info];
+  extraNativeBuildInputs = [pkg-config gperf shared-mime-info];
   extraBuildInputs = [
     qt5compat
     qtsvg
diff --git a/pkgs/kde/gear/kipi-plugins/default.nix b/pkgs/kde/gear/kipi-plugins/default.nix
deleted file mode 100644
index a0a074b86a97..000000000000
--- a/pkgs/kde/gear/kipi-plugins/default.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{mkKdeDerivation}:
-mkKdeDerivation {
-  pname = "kipi-plugins";
-  # FIXME(qt5)
-  meta.broken = true;
-}
diff --git a/pkgs/kde/gear/kirigami-gallery/default.nix b/pkgs/kde/gear/kirigami-gallery/default.nix
index e3ff036ad5e8..d9e1e12367a2 100644
--- a/pkgs/kde/gear/kirigami-gallery/default.nix
+++ b/pkgs/kde/gear/kirigami-gallery/default.nix
@@ -1,11 +1,10 @@
 {
   mkKdeDerivation,
   qtsvg,
+  qttools,
 }:
 mkKdeDerivation {
   pname = "kirigami-gallery";
 
-  extraBuildInputs = [qtsvg];
-  # FIXME(qt5)
-  meta.broken = true;
+  extraNativeBuildInputs = [qtsvg qttools];
 }
diff --git a/pkgs/kde/gear/kmime/default.nix b/pkgs/kde/gear/kmime/default.nix
index b816e462775b..a2beb4fdf58f 100644
--- a/pkgs/kde/gear/kmime/default.nix
+++ b/pkgs/kde/gear/kmime/default.nix
@@ -1,9 +1,11 @@
 {
   mkKdeDerivation,
+  qttools,
   ki18n,
 }:
 mkKdeDerivation {
   pname = "kmime";
 
+  extraNativeBuildInputs = [qttools];
   extraBuildInputs = [ki18n];
 }
diff --git a/pkgs/kde/gear/knotes/default.nix b/pkgs/kde/gear/knotes/default.nix
deleted file mode 100644
index 913e7a8b85b4..000000000000
--- a/pkgs/kde/gear/knotes/default.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  mkKdeDerivation,
-  libxslt,
-}:
-mkKdeDerivation {
-  pname = "knotes";
-
-  extraNativeBuildInputs = [libxslt];
-}
diff --git a/pkgs/kde/gear/kompare/default.nix b/pkgs/kde/gear/kompare/default.nix
index 1607d88ad905..32bcaf2401d9 100644
--- a/pkgs/kde/gear/kompare/default.nix
+++ b/pkgs/kde/gear/kompare/default.nix
@@ -1,8 +1,5 @@
 {mkKdeDerivation}:
 mkKdeDerivation {
   pname = "kompare";
-  meta = {
-    mainProgram = "kompare";
-    broken = true; # Qt5
-  };
+  meta.mainProgram = "kompare";
 }
diff --git a/pkgs/kde/gear/konqueror/default.nix b/pkgs/kde/gear/konqueror/default.nix
index 09093db5f358..9ae274fc84c3 100644
--- a/pkgs/kde/gear/konqueror/default.nix
+++ b/pkgs/kde/gear/konqueror/default.nix
@@ -6,7 +6,8 @@
 mkKdeDerivation {
   pname = "konqueror";
 
-  extraBuildInputs = [qtwebengine hunspell];
+  extraNativeBuildInputs = [hunspell];
+  extraBuildInputs = [qtwebengine];
 
   extraCmakeFlags = [
     "-DWebEngineDictConverter_EXECUTABLE=${qtwebengine}/libexec/qwebengine_convert_dict"
diff --git a/pkgs/kde/gear/kontact/default.nix b/pkgs/kde/gear/kontact/default.nix
index 7d6dc5cbb2ba..4a79abe9d19a 100644
--- a/pkgs/kde/gear/kontact/default.nix
+++ b/pkgs/kde/gear/kontact/default.nix
@@ -4,7 +4,6 @@
   akregator,
   kaddressbook,
   kmail,
-  knotes,
   korganizer,
   zanshin,
 }:
@@ -16,7 +15,6 @@ mkKdeDerivation {
     akregator
     kaddressbook
     kmail
-    knotes
     korganizer
     zanshin
   ];
diff --git a/pkgs/kde/gear/kosmindoormap/default.nix b/pkgs/kde/gear/kosmindoormap/default.nix
index 11b5c5cef398..37f991a7adeb 100644
--- a/pkgs/kde/gear/kosmindoormap/default.nix
+++ b/pkgs/kde/gear/kosmindoormap/default.nix
@@ -2,9 +2,11 @@
   mkKdeDerivation,
   bison,
   flex,
+  recastnavigation,
 }:
 mkKdeDerivation {
   pname = "kosmindoormap";
 
   extraNativeBuildInputs = [bison flex];
+  extraBuildInputs = [recastnavigation];
 }
diff --git a/pkgs/kde/gear/krdc/default.nix b/pkgs/kde/gear/krdc/default.nix
index 3707c0abc794..e589de328b82 100644
--- a/pkgs/kde/gear/krdc/default.nix
+++ b/pkgs/kde/gear/krdc/default.nix
@@ -1,5 +1,7 @@
 {
   mkKdeDerivation,
+  pkg-config,
+  qtwayland,
   libssh,
   libvncserver,
   freerdp,
@@ -7,6 +9,8 @@
 mkKdeDerivation {
   pname = "krdc";
 
-  extraBuildInputs = [libssh libvncserver freerdp];
+  extraNativeBuildInputs = [pkg-config];
+  extraBuildInputs = [qtwayland libssh libvncserver freerdp];
+
   meta.mainProgram = "krdc";
 }
diff --git a/pkgs/kde/gear/kweathercore/default.nix b/pkgs/kde/gear/kweathercore/default.nix
new file mode 100644
index 000000000000..ca45515dfdb8
--- /dev/null
+++ b/pkgs/kde/gear/kweathercore/default.nix
@@ -0,0 +1,9 @@
+{
+  mkKdeDerivation,
+  qtpositioning,
+}:
+mkKdeDerivation {
+  pname = "kweathercore";
+
+  extraBuildInputs = [ qtpositioning ];
+}
diff --git a/pkgs/kde/gear/libkipi/default.nix b/pkgs/kde/gear/libkipi/default.nix
deleted file mode 100644
index 965cf158a3dc..000000000000
--- a/pkgs/kde/gear/libkipi/default.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{mkKdeDerivation}:
-mkKdeDerivation {
-  pname = "libkipi";
-  # FIXME(qt5)
-  meta.broken = true;
-}
diff --git a/pkgs/kde/gear/libkomparediff2/default.nix b/pkgs/kde/gear/libkomparediff2/default.nix
index eca12887d94b..43cccc19603f 100644
--- a/pkgs/kde/gear/libkomparediff2/default.nix
+++ b/pkgs/kde/gear/libkomparediff2/default.nix
@@ -6,6 +6,4 @@ mkKdeDerivation {
   pname = "libkomparediff2";
 
   extraBuildInputs = [qt5compat];
-
-  meta.broken = true; # Qt5
 }
diff --git a/pkgs/kde/gear/lokalize/default.nix b/pkgs/kde/gear/lokalize/default.nix
index a50845f258bb..b92c8e9fb5e8 100644
--- a/pkgs/kde/gear/lokalize/default.nix
+++ b/pkgs/kde/gear/lokalize/default.nix
@@ -1,6 +1,11 @@
-{mkKdeDerivation}:
+{
+  mkKdeDerivation,
+  pkg-config,
+  hunspell,
+}:
 mkKdeDerivation {
   pname = "lokalize";
-  # FIXME(qt5)
-  meta.broken = true;
+
+  extraNativeBuildInputs = [pkg-config];
+  extraBuildInputs = [hunspell];
 }
diff --git a/pkgs/kde/gear/massif-visualizer/default.nix b/pkgs/kde/gear/massif-visualizer/default.nix
new file mode 100644
index 000000000000..27eb0515ee64
--- /dev/null
+++ b/pkgs/kde/gear/massif-visualizer/default.nix
@@ -0,0 +1,12 @@
+{
+  mkKdeDerivation,
+  shared-mime-info,
+  qt5compat,
+  qtsvg,
+}:
+mkKdeDerivation {
+  pname = "massif-visualizer";
+
+  extraBuildInputs = [ qt5compat qtsvg ];
+  extraNativeBuildInputs = [ shared-mime-info ];
+}
diff --git a/pkgs/kde/gear/poxml/default.nix b/pkgs/kde/gear/poxml/default.nix
index 3c22e5e4b1e9..963f0502964a 100644
--- a/pkgs/kde/gear/poxml/default.nix
+++ b/pkgs/kde/gear/poxml/default.nix
@@ -1,6 +1,4 @@
 {mkKdeDerivation}:
 mkKdeDerivation {
   pname = "poxml";
-  # FIXME(qt5)
-  meta.broken = true;
 }
diff --git a/pkgs/kde/generated/dependencies.json b/pkgs/kde/generated/dependencies.json
index 0c0dae6d585a..4a330afb00f7 100644
--- a/pkgs/kde/generated/dependencies.json
+++ b/pkgs/kde/generated/dependencies.json
@@ -618,10 +618,6 @@
     "croutons": [
       "extra-cmake-modules"
     ],
-    "crow-translate": [
-      "extra-cmake-modules",
-      "kwayland"
-    ],
     "daykountdown": [
       "extra-cmake-modules",
       "kcoreaddons",
@@ -6238,5 +6234,5 @@
       "kwindowsystem"
     ]
   },
-  "version": "65b48b30"
+  "version": "55fdd899"
 }
\ No newline at end of file
diff --git a/pkgs/kde/generated/licenses.json b/pkgs/kde/generated/licenses.json
index c0890c5a7ed0..1b7f74fce5cb 100644
--- a/pkgs/kde/generated/licenses.json
+++ b/pkgs/kde/generated/licenses.json
@@ -110,6 +110,7 @@
     "GPL-2.0-or-later"
   ],
   "angelfish": [
+    "BSD-2-Clause",
     "BSD-3-Clause",
     "CC0-1.0",
     "GPL-2.0-only",
@@ -343,7 +344,8 @@
     "LGPL-2.1-only",
     "LGPL-3.0-only",
     "LicenseRef-KDE-Accepted-GPL",
-    "LicenseRef-KDE-Accepted-LGPL"
+    "LicenseRef-KDE-Accepted-LGPL",
+    "MIT"
   ],
   "dolphin-plugins": [
     "CC0-1.0",
@@ -398,7 +400,8 @@
     "MIT"
   ],
   "falkon": [
-    "CC0-1.0"
+    "CC0-1.0",
+    "GPL-3.0-or-later"
   ],
   "ffmpegthumbs": [
     "BSD-3-Clause",
@@ -409,7 +412,10 @@
     "CC0-1.0",
     "GPL-2.0-only",
     "GPL-3.0-only",
-    "LicenseRef-KDE-Accepted-GPL"
+    "LGPL-2.1-only",
+    "LGPL-3.0-only",
+    "LicenseRef-KDE-Accepted-GPL",
+    "LicenseRef-KDE-Accepted-LGPL"
   ],
   "flatpak-kcm": [
     "BSD-2-Clause",
@@ -524,6 +530,7 @@
   "kaddressbook": [
     "BSD-3-Clause",
     "CC0-1.0",
+    "GPL-2.0-only",
     "GPL-2.0-or-later",
     "LGPL-2.0-or-later",
     "Qt-Commercial-exception-1.0"
@@ -676,7 +683,8 @@
   "kcalc": [
     "BSD-3-Clause",
     "CC0-1.0",
-    "GPL-2.0-or-later"
+    "GPL-2.0-or-later",
+    "MIT"
   ],
   "kcalendarcore": [
     "BSD-3-Clause",
@@ -909,7 +917,6 @@
     "GPL-2.0-only",
     "GPL-3.0-only",
     "GPL-3.0-or-later",
-    "LGPL-2.1-only",
     "LGPL-3.0-only",
     "LicenseRef-KDE-Accepted-GPL",
     "LicenseRef-KDE-Accepted-LGPL",
@@ -987,7 +994,8 @@
     "GPL-3.0-only",
     "LGPL-2.0-only",
     "LGPL-2.0-or-later",
-    "LicenseRef-KDE-Accepted-GPL"
+    "LicenseRef-KDE-Accepted-GPL",
+    "MIT"
   ],
   "kdev-python": [
     "CC0-1.0",
@@ -1050,10 +1058,15 @@
     "LicenseRef-KDE-Accepted-LGPL"
   ],
   "keditbookmarks": [
+    "BSD-2-Clause",
     "BSD-3-Clause",
     "CC0-1.0",
+    "GPL-2.0-only",
+    "GPL-2.0-or-later",
+    "GPL-3.0-only",
     "LGPL-2.0-only",
-    "LGPL-2.0-or-later"
+    "LGPL-2.0-or-later",
+    "LicenseRef-KDE-Accepted-GPL"
   ],
   "keysmith": [
     "BSD-2-Clause",
@@ -1118,6 +1131,9 @@
     "GPL-3.0-only",
     "LicenseRef-KDE-Accepted-GPL"
   ],
+  "kgraphviewer": [
+    "CC0-1.0"
+  ],
   "kguiaddons": [
     "BSD-2-Clause",
     "CC0-1.0",
@@ -1163,6 +1179,7 @@
   ],
   "ki18n": [
     "BSD-3-Clause",
+    "BSD-3-clause",
     "CC0-1.0",
     "LGPL-2.0-or-later",
     "LGPL-2.1-only",
@@ -1309,9 +1326,6 @@
     "GPL-2.0-or-later",
     "LGPL-2.0-only"
   ],
-  "kipi-plugins": [
-    "CC0-1.0"
-  ],
   "kirigami": [
     "BSD-2-Clause",
     "BSD-3-Clause",
@@ -1328,7 +1342,8 @@
   "kirigami-gallery": [
     "BSD-3-Clause",
     "CC0-1.0",
-    "LGPL-2.0"
+    "LGPL-2.0",
+    "LGPL-2.0-or-later"
   ],
   "kiriki": [
     "BSD-3-Clause",
@@ -1343,7 +1358,6 @@
   "kitemviews": [
     "CC0-1.0",
     "GPL-2.0-or-later",
-    "LGPL-2.0-only",
     "LGPL-2.0-or-later"
   ],
   "kiten": [
@@ -1380,6 +1394,9 @@
     "BSD-3-Clause",
     "CC0-1.0",
     "LGPL-2.0-or-later",
+    "LGPL-2.1-only",
+    "LGPL-3.0-only",
+    "LicenseRef-KDE-Accepted-LGPL",
     "MIT"
   ],
   "kleopatra": [
@@ -1514,17 +1531,6 @@
     "GPL-3.0-only",
     "LicenseRef-KDE-Accepted-GPL"
   ],
-  "knotes": [
-    "BSD-3-Clause",
-    "CC0-1.0",
-    "GPL-2.0-or-later",
-    "LGPL-2.0-only",
-    "LGPL-2.0-or-later",
-    "LGPL-2.1-only",
-    "LGPL-3.0-only",
-    "LicenseRef-KDE-Accepted-LGPL",
-    "Qt-Commercial-exception-1.0"
-  ],
   "knotifications": [
     "BSD-3-Clause",
     "CC0-1.0",
@@ -1572,7 +1578,8 @@
     "BSD-3-Clause",
     "CC-BY-SA-4.0",
     "CC0-1.0",
-    "GPL-3.0-or-later"
+    "GPL-3.0-or-later",
+    "LGPL-3.0-or-later"
   ],
   "konqueror": [
     "BSD-2-Clause",
@@ -1646,6 +1653,7 @@
   "korganizer": [
     "BSD-3-Clause",
     "CC0-1.0",
+    "GPL-2.0-only",
     "GPL-2.0-or-later",
     "LGPL-2.0-only",
     "LGPL-2.0-or-later",
@@ -1753,7 +1761,10 @@
   "krdc": [
     "BSD-3-Clause",
     "CC0-1.0",
-    "GPL-2.0-or-later"
+    "GPL-2.0-or-later",
+    "LGPL-2.1-only",
+    "LGPL-3.0-only",
+    "LicenseRef-KDE-Accepted-LGPL"
   ],
   "krdp": [
     "BSD-2-Clause",
@@ -2026,6 +2037,10 @@
     "GPL-2.0-or-later",
     "LGPL-2.1-or-later"
   ],
+  "kweathercore": [
+    "CC0-1.0",
+    "LGPL-2.0-or-later"
+  ],
   "kwidgetsaddons": [
     "CC0-1.0",
     "GPL-2.0-or-later",
@@ -2141,11 +2156,6 @@
     "LGPL-3.0-only",
     "LicenseRef-KDE-Accepted-LGPL"
   ],
-  "libkipi": [
-    "BSD-3-Clause",
-    "CC0-1.0",
-    "GPL-2.0-or-later"
-  ],
   "libkleo": [
     "BSD-3-Clause",
     "CC0-1.0",
@@ -2276,6 +2286,9 @@
     "CC0-1.0",
     "LGPL-2.1-or-later"
   ],
+  "massif-visualizer": [
+    "CC0-1.0"
+  ],
   "mbox-importer": [
     "BSD-3-Clause",
     "CC0-1.0",
@@ -2334,6 +2347,7 @@
     "LGPL-2.0-only",
     "LGPL-2.0-or-later",
     "LGPL-2.1-only",
+    "LGPL-2.1-or-later",
     "LGPL-3.0-only",
     "LicenseRef-KDE-Accepted-GPL",
     "LicenseRef-KDE-Accepted-LGPL"
@@ -2456,11 +2470,8 @@
   "pimcommon": [
     "BSD-3-Clause",
     "CC0-1.0",
-    "GPL-2.0-only",
     "GPL-2.0-or-later",
-    "GPL-3.0-only",
-    "LGPL-2.0-or-later",
-    "LicenseRef-KDE-Accepted-GPL"
+    "LGPL-2.0-or-later"
   ],
   "plasma-activities": [
     "CC0-1.0",
@@ -2736,6 +2747,7 @@
     "LGPL-2.1-only",
     "LGPL-2.1-or-later",
     "LGPL-3.0-only",
+    "LicenseRef-KDE-Accepted-GPL",
     "LicenseRef-KDE-Accepted-LGPL",
     "LicenseRef-KFQF-Accepted-GPL",
     "LicenseRef-Qt-Commercial",
@@ -2838,6 +2850,7 @@
     "BSD-3-Clause",
     "CC0-1.0",
     "GPL-2.0-only",
+    "LGPL",
     "LGPL-2.0-or-later",
     "MIT"
   ],
diff --git a/pkgs/kde/generated/projects.json b/pkgs/kde/generated/projects.json
index cba5dd484f00..1074dd343aa4 100644
--- a/pkgs/kde/generated/projects.json
+++ b/pkgs/kde/generated/projects.json
@@ -764,7 +764,7 @@
   "crow-translate": {
     "description": "Application that allows you to translate and speak text",
     "name": "crow-translate",
-    "project_path": "playground/office/crow-translate",
+    "project_path": "kde/office/crow-translate",
     "repo_path": "office/crow-translate"
   },
   "cutehmi": {
diff --git a/pkgs/kde/generated/sources/gear.json b/pkgs/kde/generated/sources/gear.json
index 9fbad79485e1..1dd796ca9743 100644
--- a/pkgs/kde/generated/sources/gear.json
+++ b/pkgs/kde/generated/sources/gear.json
@@ -1,1252 +1,1252 @@
 {
   "accessibility-inspector": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/accessibility-inspector-24.05.2.tar.xz",
-    "hash": "sha256-1fd9wPGzO8koCXgpatIfxnZC0jTYzP5/nnJVqP86ULU="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/accessibility-inspector-24.08.0.tar.xz",
+    "hash": "sha256-wHUmoPdpH6tNEGj9rmtKcTKQjgshGuoRAvoLXmX8mFY="
   },
   "akonadi": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/akonadi-24.05.2.tar.xz",
-    "hash": "sha256-iHlm5GzoDJdO0nkCUx/784y2IcatQp5VduVRDaGQ/Xk="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/akonadi-24.08.0.tar.xz",
+    "hash": "sha256-4UD2ggqllupIzmIzWL31hJQtbioIUwubQ95oCAFWiUU="
   },
   "akonadi-calendar": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/akonadi-calendar-24.05.2.tar.xz",
-    "hash": "sha256-8Ntnq3nuvNHqV6oTfk/QhdK2D/yyxd58ChpifKwclFs="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/akonadi-calendar-24.08.0.tar.xz",
+    "hash": "sha256-yzVHlaaBdwyGVUT1sLJ4YEJnSzqfRCoNr/BOyRwiLZc="
   },
   "akonadi-calendar-tools": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/akonadi-calendar-tools-24.05.2.tar.xz",
-    "hash": "sha256-Y0gOBjttGLm/rS2X2bjKT0dgd5qc8rQOJ+8l2839VO4="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/akonadi-calendar-tools-24.08.0.tar.xz",
+    "hash": "sha256-RIY2J7y0TAZ/6tupNdpbNMI/G2bXUM6Y07GAAPHCM/k="
   },
   "akonadiconsole": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/akonadiconsole-24.05.2.tar.xz",
-    "hash": "sha256-D/N/vZRCjt7Kydb1243w2VDOawLafATwd9/Q0o3F6P0="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/akonadiconsole-24.08.0.tar.xz",
+    "hash": "sha256-gFmt6sz1jC/nGC8Pk74cpxkIQSZwyWgm0NkwLWRlu90="
   },
   "akonadi-contacts": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/akonadi-contacts-24.05.2.tar.xz",
-    "hash": "sha256-1gUgMEET2Qc9MxHOm7vAPleztudeTDfeWMSXTONrB4g="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/akonadi-contacts-24.08.0.tar.xz",
+    "hash": "sha256-Kw+FT4KQCqIC3F8WrAHv/WhyF7LRNf9RoIeN4HqvtFE="
   },
   "akonadi-import-wizard": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/akonadi-import-wizard-24.05.2.tar.xz",
-    "hash": "sha256-TEVpE66sBu148R3/TnF2toU47DW6Slz2DEdhSbp4Rm0="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/akonadi-import-wizard-24.08.0.tar.xz",
+    "hash": "sha256-Bv6u8HFjWi5YMzBwip8lWvzp1JGJl5RqfUwgqxOBWao="
   },
   "akonadi-mime": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/akonadi-mime-24.05.2.tar.xz",
-    "hash": "sha256-FX+IQa1bMjjJ5SVx7cyTbi/1wXa5XIZSOO8c7+Qo0Pg="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/akonadi-mime-24.08.0.tar.xz",
+    "hash": "sha256-6wgpRm9pTa8MTOBHBzwpn9PiS+ckR730B1YYIrzxAiw="
   },
   "akonadi-notes": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/akonadi-notes-24.05.2.tar.xz",
-    "hash": "sha256-qvN9SoQKSjol6VXre2DmUNK38qswv3fEh3R0TeWyYTE="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/akonadi-notes-24.08.0.tar.xz",
+    "hash": "sha256-EyeUSPsRhqNVP3ASkJuUP0z0dspbEeTtx+cL32lAt40="
   },
   "akonadi-search": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/akonadi-search-24.05.2.tar.xz",
-    "hash": "sha256-wVv9orRoqzUYDiWpbX6kAmOsgbXdX4SBPaMVU6PSioY="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/akonadi-search-24.08.0.tar.xz",
+    "hash": "sha256-iDwA8eHAeChgbQ/yDYWBnSSxAj6cv22f7vLKseKQnrc="
   },
   "akregator": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/akregator-24.05.2.tar.xz",
-    "hash": "sha256-OBz7Y+drTp+KuHFNeJKA4AXXo6bgJnFY4KnfE8xg1B0="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/akregator-24.08.0.tar.xz",
+    "hash": "sha256-twNbS2RP2n6VQX7VcG5EpzMadyi9UG2ZZQuhv7IwctA="
   },
   "alligator": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/alligator-24.05.2.tar.xz",
-    "hash": "sha256-TeQksoXKzVhB+bu/37EK1EDtN1b9KSUtUsNU5WE1uNk="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/alligator-24.08.0.tar.xz",
+    "hash": "sha256-gVKmuI/+7KNlwDjgYu145lqX3blquZiJddeE5Z3ONQ0="
   },
   "analitza": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/analitza-24.05.2.tar.xz",
-    "hash": "sha256-Y0F3+l+4QhhWmMUnUl24Ut9P+yA/RiyTOQeqUaz7MZ4="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/analitza-24.08.0.tar.xz",
+    "hash": "sha256-Pu3MwkoZOOnT29MiUiX+7LKukE55mrdQgIN1P1y+wsw="
   },
   "angelfish": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/angelfish-24.05.2.tar.xz",
-    "hash": "sha256-Yvfx8fI3UU/5tqhpFCiH8qxdEh2nJwFy3T25Sx7FluU="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/angelfish-24.08.0.tar.xz",
+    "hash": "sha256-jOUdW43AHcB1TOFTMeiKsbNElCoZxQgqLFSoCcBo7nQ="
   },
   "arianna": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/arianna-24.05.2.tar.xz",
-    "hash": "sha256-Y3/xWjsY3WtxS2iDxnWGYDGfjVj0c5y8c091+mN6920="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/arianna-24.08.0.tar.xz",
+    "hash": "sha256-DTrqfWrNSg7AdM16P4jGZQ1Y4CMGvjD6Q/CsO+7fLKs="
   },
   "ark": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/ark-24.05.2.tar.xz",
-    "hash": "sha256-Oo+LgzDrHOFRHO6MEt2CJcTvGtcqdknkDg3cV0z3DuA="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/ark-24.08.0.tar.xz",
+    "hash": "sha256-wYjDD3TIeRi5oQJHbhlFOYF23x7PnAfkt14RgyGLNK0="
   },
   "artikulate": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/artikulate-24.05.2.tar.xz",
-    "hash": "sha256-U89J2fDnr+JJb6bwAHGGYSNOFYCO9Ny/YHrd1i142xc="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/artikulate-24.08.0.tar.xz",
+    "hash": "sha256-daugK75a9OFdXFVIpW1HlnEbUZhBDAswNSMYo6SCuJE="
   },
   "audex": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/audex-24.05.2.tar.xz",
-    "hash": "sha256-1Pk/fcUS9oE+EilfsNSqmBXbnY6M0DESJnXNz8jdvf0="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/audex-24.08.0.tar.xz",
+    "hash": "sha256-aTpBCH6t8ttPaZL3hsui2y4eOmXagx6g3Hi+hzlzICM="
   },
   "audiocd-kio": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/audiocd-kio-24.05.2.tar.xz",
-    "hash": "sha256-5I3G7A6fP5ZNL7nQ4NJa5oSukDSMApUYmVATT3kovNE="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/audiocd-kio-24.08.0.tar.xz",
+    "hash": "sha256-5/LZs0l5ypXAHEylFrT4jmK2wbuRQ2/bGqH8DU8rLks="
   },
   "audiotube": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/audiotube-24.05.2.tar.xz",
-    "hash": "sha256-Wiux6XJvQZV6Yo8Io2TwQSLB2Bt7uNKP55DuTx89PEQ="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/audiotube-24.08.0.tar.xz",
+    "hash": "sha256-Bc1VI7o7MGfAXzGnY8gIH8ybRBsLEFTteJcENIvilwk="
   },
   "baloo-widgets": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/baloo-widgets-24.05.2.tar.xz",
-    "hash": "sha256-t8RoD72gLzN8d16N3pGtbwZbzfNhznfVQiEQsrZEQxg="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/baloo-widgets-24.08.0.tar.xz",
+    "hash": "sha256-oEfZEWBavn29HHR0Q75BO5n5VjOyPoDb1bcCKVV3Mys="
   },
   "blinken": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/blinken-24.05.2.tar.xz",
-    "hash": "sha256-2UqG1hq2tmlenhbRbGS3ug20ZFtYmJIqYSsIfCkrQTs="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/blinken-24.08.0.tar.xz",
+    "hash": "sha256-o9VY+esSjIAM4UdEV/FNx3A+tPN86rJpsBqjsaXbuDs="
   },
   "bomber": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/bomber-24.05.2.tar.xz",
-    "hash": "sha256-moVZC+WkDAURjLNTxyUiSr/S/41ggtFQPTgyvq1Qg+s="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/bomber-24.08.0.tar.xz",
+    "hash": "sha256-yJdnzh0KzRqfK7AhXTcjxnPT9FANC4Xfr80j4N7ait8="
   },
   "bovo": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/bovo-24.05.2.tar.xz",
-    "hash": "sha256-ssCaWz4wW8udL2x07jB0Lrp62uRSMzKXn6+DS/ZglmU="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/bovo-24.08.0.tar.xz",
+    "hash": "sha256-BqC3hLKdP2TBrVivjNIQ3ilnC+p0uzVzN1yPBTugp6E="
   },
   "calendarsupport": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/calendarsupport-24.05.2.tar.xz",
-    "hash": "sha256-2Gcg4LywGv6jy6eL0dYwLiuw89c+LRwbMChAENAtMGI="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/calendarsupport-24.08.0.tar.xz",
+    "hash": "sha256-SjBWE9JXDyeaKxC74N4uc3BSH87kqEd34JxeoDnnww0="
   },
   "calindori": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/calindori-24.05.2.tar.xz",
-    "hash": "sha256-8UCcW2tuaCCfaJOoDZyk7MHBYNFruHsN9BHKqCxIaPQ="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/calindori-24.08.0.tar.xz",
+    "hash": "sha256-RTuYVSlnPwWEc5EJk2FNJGfq7Vw6oesG/KCSj+N+yfg="
   },
   "cantor": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/cantor-24.05.2.tar.xz",
-    "hash": "sha256-QfubR6sZTTk+T/M/OvuiQme0CfMIAcCZNPBcUue6Uz8="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/cantor-24.08.0.tar.xz",
+    "hash": "sha256-UpKXfRqW4w1iARUyqmQtMHG3UfPJZWNxQB4O6NnnCS8="
   },
   "cervisia": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/cervisia-24.05.2.tar.xz",
-    "hash": "sha256-a6hSYUmAxUCGbjYtg0KR+Ebh4gXgcMNGEMK6YIfwP1M="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/cervisia-24.08.0.tar.xz",
+    "hash": "sha256-qmPG+HRzGjOw+ugr3Iuv2ymCgXgY7Qa5bMso9rbR1Wc="
   },
   "colord-kde": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/colord-kde-24.05.2.tar.xz",
-    "hash": "sha256-Zap4pKc1KfDWo6NaUY82hsIzWALg8jd7Ec6XeIWMgbY="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/colord-kde-24.08.0.tar.xz",
+    "hash": "sha256-9VW0QPIu9riqxxcDCxGhx52zgIt9HUZtyvTYOfOYJKs="
   },
   "dolphin": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/dolphin-24.05.2.tar.xz",
-    "hash": "sha256-X4UKT9f0Y/k+BcGxYr5V99Q2DMohibRG+ils7vNfNWc="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/dolphin-24.08.0.tar.xz",
+    "hash": "sha256-Sp1S3NZRPSGTwMNJRLJws5kVDx2k/zfaBqD4r4f22Nc="
   },
   "dolphin-plugins": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/dolphin-plugins-24.05.2.tar.xz",
-    "hash": "sha256-Of5QNO3/xCCe5Bb24LZfRPlICCtG5k4YswhkNrmUviM="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/dolphin-plugins-24.08.0.tar.xz",
+    "hash": "sha256-Ppwn9mfNswt7MmRVfhqj4/BGZGFVhdAkeXwspOdOAt8="
   },
   "dragon": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/dragon-24.05.2.tar.xz",
-    "hash": "sha256-XruKHeFdwKehW0H8nYUPldvxcyVCfx8GNrN2WhZAWPE="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/dragon-24.08.0.tar.xz",
+    "hash": "sha256-4+PLjZeemeTI6CMmOsdlLnhSVU/HoXzDG8ZeoG8LpKA="
   },
   "elisa": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/elisa-24.05.2.tar.xz",
-    "hash": "sha256-wBd+8JGADcNoFb/MfyaK3b1l07xaHFw4XxJMQomdGw4="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/elisa-24.08.0.tar.xz",
+    "hash": "sha256-fxzrmaSuV6G2Cf7k9JA7AkPzzISoVOHUHNIipCCF7oE="
   },
   "eventviews": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/eventviews-24.05.2.tar.xz",
-    "hash": "sha256-v2jVwR3lbBWvFDCE4/CpWjRljREoS/Vsr/QiiBtqE08="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/eventviews-24.08.0.tar.xz",
+    "hash": "sha256-8tbz1JCqp5GiuU7Sp1ZyXnVwK5/HsCpmBLO5uV2FKGI="
   },
   "falkon": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/falkon-24.05.2.tar.xz",
-    "hash": "sha256-A6VcdImIT6wiWtLD31B/pLBU5rIxIPQLuOG8bUUEI0k="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/falkon-24.08.0.tar.xz",
+    "hash": "sha256-jSO00NWK+vtofDi9jiqbjdWLVpxmNc58Eov21qdcpJ0="
   },
   "ffmpegthumbs": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/ffmpegthumbs-24.05.2.tar.xz",
-    "hash": "sha256-fBHr1Yl6arCH7Es0nDgip5zwLEYLrCHTNK/keqxU8qw="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/ffmpegthumbs-24.08.0.tar.xz",
+    "hash": "sha256-JcZcUnK7vtzavGlhhGgHFD1DZJpOPbZiwwvlJLUUh9M="
   },
   "filelight": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/filelight-24.05.2.tar.xz",
-    "hash": "sha256-M9O2H32TMvJQa1iz+lrAsqAwji8uIb6BjoudpSB+K1Y="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/filelight-24.08.0.tar.xz",
+    "hash": "sha256-cFmbzAZohw6C3iAv9bMd+2U22Bmdcxu5e+CYeopWYok="
   },
   "francis": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/francis-24.05.2.tar.xz",
-    "hash": "sha256-PhNQy0PmTojiageAxSLSi5nSCvrcGHiT2SBn5h7p6W0="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/francis-24.08.0.tar.xz",
+    "hash": "sha256-1maoSzfg5fhykFGGtPpuKAi5x2y6qF8hP5mboD4f2K8="
   },
   "ghostwriter": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/ghostwriter-24.05.2.tar.xz",
-    "hash": "sha256-IxSYnEDLSVL8JFdAsPbaGFuVtTcHwcPtpHxZnhr9MaA="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/ghostwriter-24.08.0.tar.xz",
+    "hash": "sha256-VKFqAvETmKli/RhDJ9I4wxyGypaK5/ENdQKjAcwXgrE="
   },
   "granatier": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/granatier-24.05.2.tar.xz",
-    "hash": "sha256-5fgXfefTjb9aB6vnjD7CO+O1Wu1oGTji1jGYTrrTaDw="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/granatier-24.08.0.tar.xz",
+    "hash": "sha256-DYHEXIxEdWoujT4V8gjJWQpt1+jCgIt8d9QGEHsQ41M="
   },
   "grantlee-editor": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/grantlee-editor-24.05.2.tar.xz",
-    "hash": "sha256-jw4TTGt4PV7m3I8kVblVbez1zp2cpax8vlF1EmLkg0U="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/grantlee-editor-24.08.0.tar.xz",
+    "hash": "sha256-OFN/abHSQ0fvgUPlxym6GDw6Dq9V1jp5KaT0MgTcjv4="
   },
   "grantleetheme": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/grantleetheme-24.05.2.tar.xz",
-    "hash": "sha256-Xsjgw4A0+sl+06THokNaPoFRzSnmOfrwKFBAjpJJVzs="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/grantleetheme-24.08.0.tar.xz",
+    "hash": "sha256-YjJmXo2igIS+GQVClO0hD4BAClqlTGxxDf3m1VjOe7E="
   },
   "gwenview": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/gwenview-24.05.2.tar.xz",
-    "hash": "sha256-LwHtyZTSuWmZJCxz26qQ2uXUxmdMB8RRewq2woTKenk="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/gwenview-24.08.0.tar.xz",
+    "hash": "sha256-GNEO2090khBaKMsd4RQzG3zr8SnOYmuHeeH9dRmedHY="
   },
   "incidenceeditor": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/incidenceeditor-24.05.2.tar.xz",
-    "hash": "sha256-gEynrYXTHSlQoVm04fG/fWx0pm2TPFHa7FSWJaDJmM8="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/incidenceeditor-24.08.0.tar.xz",
+    "hash": "sha256-p/csMc+xSA3e11r366g2uWdnXLO0MEJA8mi1iIzzSZc="
   },
   "isoimagewriter": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/isoimagewriter-24.05.2.tar.xz",
-    "hash": "sha256-xyXgl/Blpe9yEGDC3y0+NRpgQp9S0Ibjen7nPQNnktU="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/isoimagewriter-24.08.0.tar.xz",
+    "hash": "sha256-PfdDbVphmTNkWm2CtJdt6pQRSzsVT1eoq4zi2MTaSJw="
   },
   "itinerary": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/itinerary-24.05.2.tar.xz",
-    "hash": "sha256-qy6k3ExKWnqHKEf+7l7jhl179BMWqVltMSTeGHLaBdw="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/itinerary-24.08.0.tar.xz",
+    "hash": "sha256-Fmhk+wePToNzmzZyqCTvulC4fgjjZvfE7flFVfVNBDU="
   },
   "juk": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/juk-24.05.2.tar.xz",
-    "hash": "sha256-qj+nO92KeK382hA24JZkQbtgZtZ5HH1iqYfIpyhgZvo="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/juk-24.08.0.tar.xz",
+    "hash": "sha256-Z5twwl9AFOzc7ZVaQa0O+TKR4ZBdgqFfLMJsDXrPJoQ="
   },
   "k3b": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/k3b-24.05.2.tar.xz",
-    "hash": "sha256-km1oV4L2tjuB85us+HYtz6/AbrwrdY1CuknKNlSzJoc="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/k3b-24.08.0.tar.xz",
+    "hash": "sha256-YQYjZIQprodLu6pfZVm73weXKeMfBYVSfZ5kjLuh4K0="
   },
   "kaccounts-integration": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kaccounts-integration-24.05.2.tar.xz",
-    "hash": "sha256-0YVaxgZzeP/favmZprW/Og/Fqzt+1s+ofBlgbLYPezU="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kaccounts-integration-24.08.0.tar.xz",
+    "hash": "sha256-+yHSQ1sqqplg/tlmCpzVa3cCCAxOmfmiB+bBuo1Ss/Q="
   },
   "kaccounts-providers": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kaccounts-providers-24.05.2.tar.xz",
-    "hash": "sha256-YO6US+yHpg2juGBYT1xh0GmDRVFp2JtTVgNK5CFt0dU="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kaccounts-providers-24.08.0.tar.xz",
+    "hash": "sha256-7jZnTG6PD+H0glj/qJL3xtSUXOEzLp37iZQ8Knpx2VI="
   },
   "kaddressbook": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kaddressbook-24.05.2.tar.xz",
-    "hash": "sha256-aElOYskcL9ueP0NrOVqjfxZyPUppX48Ezli2U8ebuLw="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kaddressbook-24.08.0.tar.xz",
+    "hash": "sha256-flGfcrYtgbWI3FHTyEF+smQxNHzVUv9Ezf9xHecj9Vk="
   },
   "kajongg": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kajongg-24.05.2.tar.xz",
-    "hash": "sha256-+2ZGuEVJyVFYTgwQMXlSWxp7cONVqwMMnEZ+NI6Nlnc="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kajongg-24.08.0.tar.xz",
+    "hash": "sha256-Qd2RR9fWeP82OltD1i/tZva4gTBdcgC+JfVf18J2nvY="
   },
   "kalarm": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kalarm-24.05.2.tar.xz",
-    "hash": "sha256-INHRdXXXvNWIIRmapXfsa+rZQOjaJdAqUpsIGKZ8YQI="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kalarm-24.08.0.tar.xz",
+    "hash": "sha256-LoQrZtyepZhq3vmwSdcLajrpDj82AWILXnct6K64KQ0="
   },
   "kalgebra": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kalgebra-24.05.2.tar.xz",
-    "hash": "sha256-EKzArvvs79ou6/wRAC1r2UY4/odustxQFChMjU4HP4o="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kalgebra-24.08.0.tar.xz",
+    "hash": "sha256-AxHLFTWb2WNwdi3jHDxM1oSfsVUXKzmoypW+kAtF01M="
   },
   "kalk": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kalk-24.05.2.tar.xz",
-    "hash": "sha256-oHI0P09xoIZ39AwLEIfZHMPqVhS8gnqoHV7mWQ1YYH4="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kalk-24.08.0.tar.xz",
+    "hash": "sha256-7JeEWZIgGGspSbfkoa7a7r+0Xg65s+0y3YNjQ5kL24I="
   },
   "kalm": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kalm-24.05.2.tar.xz",
-    "hash": "sha256-sVyL1K0ZBww/MydduF3s5dA2SldQSs0GbItgmbbiYX8="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kalm-24.08.0.tar.xz",
+    "hash": "sha256-x1mB5cAVc7OhzyIItiZ4zHl+mxkhamktI1284J+HHDY="
   },
   "kalzium": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kalzium-24.05.2.tar.xz",
-    "hash": "sha256-Lx4dbMxEMXeRrRTUAGHevqVw+Nqu5tcHjSV7iIoi9CU="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kalzium-24.08.0.tar.xz",
+    "hash": "sha256-Xkwql1hSLW7SYSKnf55Fqus+glFlL3BSHWOk5ekSbDA="
   },
   "kamera": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kamera-24.05.2.tar.xz",
-    "hash": "sha256-FKYEYK9uVViS88kRmzIB09HH4D0TtpAO6B8VRPjXGTE="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kamera-24.08.0.tar.xz",
+    "hash": "sha256-2BnrTYHOUdl1s1ckI15CbgyyuWqcWLeFTI8Mhrum91A="
   },
   "kamoso": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kamoso-24.05.2.tar.xz",
-    "hash": "sha256-lNR9ah46wrZ0yfwOGZxpBaOLu/DMzwLIJThlRysTXMQ="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kamoso-24.08.0.tar.xz",
+    "hash": "sha256-FL/WlMMeRgzs0jXVNXWsmMGWvefP3iJex5SFmDL9PYM="
   },
   "kanagram": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kanagram-24.05.2.tar.xz",
-    "hash": "sha256-d2ezXBmJavtMv1O6lBW9f7onRWHqxYuJKAGkHolXOdE="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kanagram-24.08.0.tar.xz",
+    "hash": "sha256-44TpMTUd+a1vAy134AWjlUp4uFTNncLi0vXDduXYEl0="
   },
   "kapman": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kapman-24.05.2.tar.xz",
-    "hash": "sha256-HUL1RMR64OU7yb3UFsulJ+zOvfdXC/Jkz3MlP1HLndM="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kapman-24.08.0.tar.xz",
+    "hash": "sha256-Rkqxg82TQY2682vwJ9mR68eKgryvMf0bZl7phsG87Sg="
   },
   "kapptemplate": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kapptemplate-24.05.2.tar.xz",
-    "hash": "sha256-b1yMYALy6YqBgDBqshXzacbxtVnrtVX7hfm2dJCZ91U="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kapptemplate-24.08.0.tar.xz",
+    "hash": "sha256-m+Cr7W6izseuS109xVCbqjrKLPk6KcZghXXB4XAAyCM="
   },
   "kasts": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kasts-24.05.2.tar.xz",
-    "hash": "sha256-Qck15hluoP5OfcsIq7/E3+PNsyOWL4IFpz+f7NpB9sM="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kasts-24.08.0.tar.xz",
+    "hash": "sha256-VsXvgXH8gS1pIGASXJ7paOT0P7Dw05FedoCF++JrBsg="
   },
   "kate": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kate-24.05.2.tar.xz",
-    "hash": "sha256-d08It9U9sLKCFk6TCg4M1HCedZONy4s8tDD+3w1dsCA="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kate-24.08.0.tar.xz",
+    "hash": "sha256-hbICFePM/bseYVEIpwZz8eZEPOyhlIKQ7uOEGgYRc+k="
   },
   "katomic": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/katomic-24.05.2.tar.xz",
-    "hash": "sha256-8mWvjIWZZ4+kgxyHVJFGD3rLAmLGgpyu7cAa1xvQ8OA="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/katomic-24.08.0.tar.xz",
+    "hash": "sha256-hCs1mHINM4K4LphtnhWKSkk+Uduv+d0C32Cn9fhGupc="
   },
   "kbackup": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kbackup-24.05.2.tar.xz",
-    "hash": "sha256-lS/QEOceBdVaLIFz/rBBHtlAW0aUyiFr0yXpDgGN5Wg="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kbackup-24.08.0.tar.xz",
+    "hash": "sha256-3NkbYY+0Pl4NQpeGhvYbSJtCRHbVp4HxSe34CRmByIY="
   },
   "kblackbox": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kblackbox-24.05.2.tar.xz",
-    "hash": "sha256-GcXGfE07WOWh/Fox22bN1PigRL3DxdjKWdAinLljzSo="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kblackbox-24.08.0.tar.xz",
+    "hash": "sha256-v0KYakBsZjaa7N7L9TgZr5MeLBBbafmWvpuiXp5xqZU="
   },
   "kblocks": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kblocks-24.05.2.tar.xz",
-    "hash": "sha256-CHgHom/fguncqE6GvHmYzb3qMb0qP+7/PJben4N4ghY="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kblocks-24.08.0.tar.xz",
+    "hash": "sha256-pmlMQ12Yi31QKeM9Jo6vskND7saYiEChCSbAXFXyjK0="
   },
   "kbounce": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kbounce-24.05.2.tar.xz",
-    "hash": "sha256-wPQ0W80pNrouWtoBlyyoOfjXPEvoXE6JiM0BEnECIGk="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kbounce-24.08.0.tar.xz",
+    "hash": "sha256-vuipN4rVhIi5QVRsFk+xTQic6RFJZltjjzoBVFzq/+Q="
   },
   "kbreakout": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kbreakout-24.05.2.tar.xz",
-    "hash": "sha256-ePRjvW9itIajJvMZKA1YeLqMtRF5jPJI0ssHGmHd2mI="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kbreakout-24.08.0.tar.xz",
+    "hash": "sha256-4R3r0q0SlihSye3jmYx9m+ZurJBldrrnuUV5lT6mk/U="
   },
   "kbruch": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kbruch-24.05.2.tar.xz",
-    "hash": "sha256-QBlcdLmqOytjFM918opW0qwbufChpYEdBgRO5SjWxE0="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kbruch-24.08.0.tar.xz",
+    "hash": "sha256-qFfk09eHEHvg5tNxzDCGLkzyX6Nmobz4hzdpgj34my8="
   },
   "kcachegrind": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kcachegrind-24.05.2.tar.xz",
-    "hash": "sha256-KbAcadokbLiErgziRrWN7BoCastQMZAJHysI96JGEcg="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kcachegrind-24.08.0.tar.xz",
+    "hash": "sha256-M3jufmciFyBEF2yhwPB7hQuxzs6aFWSsSOy089v6cXA="
   },
   "kcalc": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kcalc-24.05.2.tar.xz",
-    "hash": "sha256-FvkDFp/hWBrWo2VFB54skV/e7h80hUnVr4I1UbYfNVw="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kcalc-24.08.0.tar.xz",
+    "hash": "sha256-7K+LK6U2n0qBCGdiUUqeaTWjQDz5gqdIL70FJbz/LTU="
   },
   "kcalutils": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kcalutils-24.05.2.tar.xz",
-    "hash": "sha256-eAOIT7yfS/ZMnBqdrTmgqBqgVVLfKHbP17jaxOF+PsI="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kcalutils-24.08.0.tar.xz",
+    "hash": "sha256-2jFk1tLOxETObXPcwhDghwsIGrgy2yeBaWb7HLMrCFY="
   },
   "kcharselect": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kcharselect-24.05.2.tar.xz",
-    "hash": "sha256-EQ5orn7hxbMkgSEpvkGXuHNI0QuSdc1iHhHPzrAc/Hs="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kcharselect-24.08.0.tar.xz",
+    "hash": "sha256-bdbujxGwdkhalBcyDA00lRiWtY0QfKIVG2LbTBVFPF4="
   },
   "kclock": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kclock-24.05.2.tar.xz",
-    "hash": "sha256-xEcOihXRM2B+EMPTCj1TPQ5rG6OZww/hDdO4Ax3o6xQ="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kclock-24.08.0.tar.xz",
+    "hash": "sha256-ntjb5IMjMynmYRewrkGuiBk3n4JkQjtu2CCVZye2jrk="
   },
   "kcolorchooser": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kcolorchooser-24.05.2.tar.xz",
-    "hash": "sha256-IUjqKwNchku2jKZv3hdpbpmPvIn14BD0xcVNlNwU1+E="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kcolorchooser-24.08.0.tar.xz",
+    "hash": "sha256-Tuj9iemf+0eqMiuKGFidDBpcoj5OsZhRmkPlXAzQp60="
   },
   "kcron": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kcron-24.05.2.tar.xz",
-    "hash": "sha256-moVvEp99Ap05bSIj47jcohPP0kGmftTGHlw/Zg9swhs="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kcron-24.08.0.tar.xz",
+    "hash": "sha256-UDngQRPRTLT4D5Mk4m3nIbQ2LXzfnufHNP5EFVcjjRI="
   },
   "kdebugsettings": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kdebugsettings-24.05.2.tar.xz",
-    "hash": "sha256-Z7MWulMxvh6XJmB4FWDROUMA04SKZl90xg8G5TmTicY="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kdebugsettings-24.08.0.tar.xz",
+    "hash": "sha256-r0doqSX7EXfFE1MNCcPBDOQqEKsfVEML846rOT9Eg20="
   },
   "kdeconnect-kde": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kdeconnect-kde-24.05.2.tar.xz",
-    "hash": "sha256-A9gnq+17BVK1NimJIM5YFeMh+RAbAgv86/W8qkzPBUo="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kdeconnect-kde-24.08.0.tar.xz",
+    "hash": "sha256-y9ECzzCD0sBD6HXMTvGsOjODdIT0QLLnN3vJwL0yEq4="
   },
   "kde-dev-scripts": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kde-dev-scripts-24.05.2.tar.xz",
-    "hash": "sha256-k7bAEWTjrIRFCtm07EmHFwvx+ImeKFsSj/nvztPs2k0="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kde-dev-scripts-24.08.0.tar.xz",
+    "hash": "sha256-ygk/61k6YMoqLxa6wHHc93mzKl5C+LRIX78RyeJWk9k="
   },
   "kde-dev-utils": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kde-dev-utils-24.05.2.tar.xz",
-    "hash": "sha256-5r6/iS3MHP0Uf9ljOcYWdE30dsgbv7pNPRiHe1hKPLc="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kde-dev-utils-24.08.0.tar.xz",
+    "hash": "sha256-22DPG18W5juVjbaIL/hP8gQGW86wc+UtsZ9FKhTF72o="
   },
   "kdeedu-data": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kdeedu-data-24.05.2.tar.xz",
-    "hash": "sha256-hRKCyPDFq6zW1yHer+ZT/eMw6up578tKccf1y6CMk1k="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kdeedu-data-24.08.0.tar.xz",
+    "hash": "sha256-zh1w45rNPDM6jmgZVzs42DqJ/NgPMpPIwxcH5gT0cEw="
   },
   "kdegraphics-mobipocket": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kdegraphics-mobipocket-24.05.2.tar.xz",
-    "hash": "sha256-BAjsVePfMXspdj9WZivzyghEylOKtEcfMWgywZelj8E="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kdegraphics-mobipocket-24.08.0.tar.xz",
+    "hash": "sha256-u3Lpg+/1z6TzcJ4YwseuR81CbgaPgA7k2yeqeHbwezU="
   },
   "kdegraphics-thumbnailers": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kdegraphics-thumbnailers-24.05.2.tar.xz",
-    "hash": "sha256-L1OYzhKcJqtOaMQ84VpcfLFGXWCOb7LiuYSQhCJwuvA="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kdegraphics-thumbnailers-24.08.0.tar.xz",
+    "hash": "sha256-DoMmhh3J2K/DeA7ytISOm7KoGU8hRLlZKOW8OZidcLI="
   },
   "kde-inotify-survey": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kde-inotify-survey-24.05.2.tar.xz",
-    "hash": "sha256-0YWuguMXZGF7IJaGFpGF1S48K1HoX0NkOpIszLhi7CA="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kde-inotify-survey-24.08.0.tar.xz",
+    "hash": "sha256-FQqKEdisDoSL5hBSi1Iu6jOuS42WLM4m0syF4OROr+I="
   },
   "kdenetwork-filesharing": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kdenetwork-filesharing-24.05.2.tar.xz",
-    "hash": "sha256-ekqjRuRtSj2lli3LuacDGW6hTjnk8XbRi3/zpDLCjcw="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kdenetwork-filesharing-24.08.0.tar.xz",
+    "hash": "sha256-zoNu04Nz01lW6LX9llfIKTJVD2E8sB+0AssfCv724QY="
   },
   "kdenlive": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kdenlive-24.05.2.tar.xz",
-    "hash": "sha256-BX8Swote7JcWODtQk/fKCjRcyQZt1cdhT+PZGIQppwg="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kdenlive-24.08.0.tar.xz",
+    "hash": "sha256-5DBqKqWnU1zqUK7/ST6p3otyktSZ1yBMQXgMsER1L5Y="
   },
   "kdepim-addons": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kdepim-addons-24.05.2.tar.xz",
-    "hash": "sha256-uQihXJJw8DtoLDEm4P/qpucokA2/lDt5Ct5Sfe2uD6U="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kdepim-addons-24.08.0.tar.xz",
+    "hash": "sha256-jQKVWmA7cFpsIucPmg0GaTBpPA/4ZS1IzfLyfSYfRSQ="
   },
   "kdepim-runtime": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kdepim-runtime-24.05.2.tar.xz",
-    "hash": "sha256-9HDyVlqms+qYZuWeShl5lHDEp7m6DOQcw4j6hWPd1cs="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kdepim-runtime-24.08.0.tar.xz",
+    "hash": "sha256-4gKNdItBdCbp4CgkksN+4xi1Ms1solb23PTTjnaX3Hc="
   },
   "kdesdk-kio": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kdesdk-kio-24.05.2.tar.xz",
-    "hash": "sha256-0sso6LLV8TiPJDnVK46ju/eXTwh+Sc54ROCmZ1nekMQ="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kdesdk-kio-24.08.0.tar.xz",
+    "hash": "sha256-SOoT8tyFW3Rp8Q5UtUIZftoEHGESDc2mUQRla/0iu4U="
   },
   "kdesdk-thumbnailers": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kdesdk-thumbnailers-24.05.2.tar.xz",
-    "hash": "sha256-qh3d+MmNHe2lOEyiiWlVOKjzix01fynUCgpJgVSy3Qs="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kdesdk-thumbnailers-24.08.0.tar.xz",
+    "hash": "sha256-EgoH+1dVr+OpD3WTniVLImkL6bTLt5aBWTmz0poUqoY="
   },
   "kdevelop": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kdevelop-24.05.2.tar.xz",
-    "hash": "sha256-APIojbB3Cqojyf3AJ3zKltH2qLskjbRZSmGNR2Ie5YM="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kdevelop-24.08.0.tar.xz",
+    "hash": "sha256-xSAdgUuCRcpqrJF18s9QTXvvf4Xxhnnm/Kdt/Q/4WRo="
   },
   "kdev-php": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kdev-php-24.05.2.tar.xz",
-    "hash": "sha256-dPPEqnJESmjR3Uwh4kjSRPElbGwohnMG52e1AQN6+2g="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kdev-php-24.08.0.tar.xz",
+    "hash": "sha256-OsOu6LFOcmIkVR1SSxtLaY4w1OWPUfIYfUM3emMtH80="
   },
   "kdev-python": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kdev-python-24.05.2.tar.xz",
-    "hash": "sha256-bGoM0a5xm7kN2w2NlS/GgSIEja4w0aMJQEnkV+VjsT8="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kdev-python-24.08.0.tar.xz",
+    "hash": "sha256-ID8iZ/nyTFfsQVSZaDiVSBdxGCMcfS2oyz8HIqCdXO4="
   },
   "kdf": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kdf-24.05.2.tar.xz",
-    "hash": "sha256-z8TcIh/1uL5cKx93oNTAa3NpvyDLH05dLvijIhvI4L4="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kdf-24.08.0.tar.xz",
+    "hash": "sha256-51Kq6FZDwuQIvodu2ky6wuj2Xzb+3AjdyIaYlbNlfTk="
   },
   "kdialog": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kdialog-24.05.2.tar.xz",
-    "hash": "sha256-rmy3YPnWFYHBqBGDStFZmNVniBfSj6R2B3ZGyGgTBBo="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kdialog-24.08.0.tar.xz",
+    "hash": "sha256-/nYoKZZXjxTnOwxczOybUCh0fR2WaB/aZPDPopX1CFQ="
   },
   "kdiamond": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kdiamond-24.05.2.tar.xz",
-    "hash": "sha256-EHH5ziFgSgLQNOfqCoygEn2vW4gSA4ljy1B5aqC+iOI="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kdiamond-24.08.0.tar.xz",
+    "hash": "sha256-xeSeUkHL1aNa0Eal+cIQM2YPmpqzDdzhWXIF54IvY7c="
   },
   "keditbookmarks": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/keditbookmarks-24.05.2.tar.xz",
-    "hash": "sha256-WUOUqkfmnOCXeWQXqfjkAizFV5yPoMov+1bcXNxM2U8="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/keditbookmarks-24.08.0.tar.xz",
+    "hash": "sha256-rmQGM6HjhfVwm9/B7DSd5vU3sICK6nzLg3wPyLaL8V0="
   },
   "keysmith": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/keysmith-24.05.2.tar.xz",
-    "hash": "sha256-ISTd4v0OXQZ59Wrnin4RDymKvpeZPq/eKPTCI1TTZNg="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/keysmith-24.08.0.tar.xz",
+    "hash": "sha256-rhyQhb1Ia2v/MjXi7WGzecFtvvUxH6LEQFjKbhnx45I="
   },
   "kfind": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kfind-24.05.2.tar.xz",
-    "hash": "sha256-axC+vVQ9JteIcwHCcMq844fzEnAvksSGoIHaVvZ0IKM="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kfind-24.08.0.tar.xz",
+    "hash": "sha256-WN3rs3ZUWnYaZlpXOam5htLzBN0jz0c87V56h+RtWd0="
   },
   "kfourinline": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kfourinline-24.05.2.tar.xz",
-    "hash": "sha256-FDVQbeHNqFwizLpb3F7ZAnKIFRwHKxvBvgMeNv5egZY="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kfourinline-24.08.0.tar.xz",
+    "hash": "sha256-aF4NkJXwfwMdEs4TW07Rdb+lDEBlyQMkSvBzBvl5/Ug="
   },
   "kgeography": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kgeography-24.05.2.tar.xz",
-    "hash": "sha256-LJqjqtIwFI8N7Lqt82t0a/WotQQQJdoFEMzPkzOlfPM="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kgeography-24.08.0.tar.xz",
+    "hash": "sha256-nvd1N4uYcs0hccyKm6ELrsXtXRHNzpeTjci0SpLvbKI="
   },
   "kget": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kget-24.05.2.tar.xz",
-    "hash": "sha256-tqKemGn/a+dekMimTHGvF+sCeXgsDny7D+uR2ddQo3Y="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kget-24.08.0.tar.xz",
+    "hash": "sha256-1zg/Kz9dmHI8lzRdL4ndO6VcRJzOTmQq3iHyN4C/TV0="
   },
   "kgoldrunner": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kgoldrunner-24.05.2.tar.xz",
-    "hash": "sha256-jMQK3P/qIMwuJ/2U/5HnTQgyGYQEDZUNHEC3gg5AYoM="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kgoldrunner-24.08.0.tar.xz",
+    "hash": "sha256-VEURZnimglPZ3X5axyUrE+mVVY5+z3l2DXUsX010QSE="
   },
   "kgpg": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kgpg-24.05.2.tar.xz",
-    "hash": "sha256-s99PQ2JhIrdhqjk8thvErqk0LkbVA4Khu8IuLeHs8IM="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kgpg-24.08.0.tar.xz",
+    "hash": "sha256-58HFYxPVl+m5PFQu1Af/4UMpq5glwaar1ZUNn0GoH1c="
+  },
+  "kgraphviewer": {
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kgraphviewer-24.08.0.tar.xz",
+    "hash": "sha256-8u/hWRvieU326yme1qsyYpv5EgjAl6Dipf6JyM5cjNE="
   },
   "khangman": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/khangman-24.05.2.tar.xz",
-    "hash": "sha256-r+HnvisnreaGLbTuCZkDyVa/xq3InFRYvzqZVK88JHw="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/khangman-24.08.0.tar.xz",
+    "hash": "sha256-/RFmhbPE1fad5v0PC1oiVRiLneHieIV/914HQXXOCpw="
   },
   "khealthcertificate": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/khealthcertificate-24.05.2.tar.xz",
-    "hash": "sha256-p/TbJKZf/mz8cG8WtR+pYA/IbI+eCSQ5P320Js7PABg="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/khealthcertificate-24.08.0.tar.xz",
+    "hash": "sha256-SXXahXZNTjYa+W+1zV+g9cXFyYXF/2hmrK/4Bm9GRfY="
   },
   "khelpcenter": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/khelpcenter-24.05.2.tar.xz",
-    "hash": "sha256-wT+dMJKPrNy31YSkq/8jjhLPQakBxlxG2bdXYliv2ng="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/khelpcenter-24.08.0.tar.xz",
+    "hash": "sha256-XZ+TuPWxFcK7uRT1pi228Yb9wNlKfjnF0yGPb9D5xUM="
   },
   "kidentitymanagement": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kidentitymanagement-24.05.2.tar.xz",
-    "hash": "sha256-BEB1YrqcnZAObtmfYG7OR1ZmBGTJfTrPSIBebeQJ0Qg="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kidentitymanagement-24.08.0.tar.xz",
+    "hash": "sha256-B+rz6mVT+id8NFqarZ4ZHHLjJXY3khHXHjtcrFhuR0I="
   },
   "kig": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kig-24.05.2.tar.xz",
-    "hash": "sha256-Z/tKfk2GztvaEzLlRIU06+SF0D0Y5Luffq4+lGVHhW0="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kig-24.08.0.tar.xz",
+    "hash": "sha256-13DKDWzVEdFlndLW1ABIEQCApxeeQIWqAK7W3Yvd4Hk="
   },
   "kigo": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kigo-24.05.2.tar.xz",
-    "hash": "sha256-Kny8vGWpt6sepsAgTvea6wZYUh/GNMRGHE77zhvYTaI="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kigo-24.08.0.tar.xz",
+    "hash": "sha256-1MVyIWdcRv/sNfXY2QtaeX7GbaNIg7wjTOzDBgEHfZE="
   },
   "killbots": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/killbots-24.05.2.tar.xz",
-    "hash": "sha256-ZwLPsD7Qrk8AhhWwpcjGW1j8Hx7ZLDVu+sZX6mC+RO8="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/killbots-24.08.0.tar.xz",
+    "hash": "sha256-fU945cgMIat5618KHaPKNuQ6gLSsQtV7p3jKDB8UeCM="
   },
   "kimagemapeditor": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kimagemapeditor-24.05.2.tar.xz",
-    "hash": "sha256-AXGfBV5GB1S3+rVtqPcsFIrUXg4U4v+izfIKRA6ZOVY="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kimagemapeditor-24.08.0.tar.xz",
+    "hash": "sha256-8jIsATQgf5cbrXjF+Tgz0W3uV36c5xbtcHx+jKfgI/k="
   },
   "kimap": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kimap-24.05.2.tar.xz",
-    "hash": "sha256-FnvtJ2hn+5U26G+OysNpEbUckLPxPhZxGLRKHUbrluA="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kimap-24.08.0.tar.xz",
+    "hash": "sha256-Bf6UlADAjxbYog1WnVrcJ8YZzVW3jnEmG1dbsvVGFe4="
   },
   "kio-admin": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kio-admin-24.05.2.tar.xz",
-    "hash": "sha256-UWQP0jIkBtBcR0xDqMrfDvuF4KWyLRalN/JP3Wg9qZQ="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kio-admin-24.08.0.tar.xz",
+    "hash": "sha256-AwTS2EjlFdTXLS1reF3rZMRk/2bG+7WsL0OQeA/YMxc="
   },
   "kio-extras": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kio-extras-24.05.2.tar.xz",
-    "hash": "sha256-GenG02JVEaf598DlyenmsMo2Wu7UkUx3gak3/RgH4kA="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kio-extras-24.08.0.tar.xz",
+    "hash": "sha256-dZD0iXliOIFJwP7CXn64tpFZfaz9Su3zNDu+60uYRFw="
   },
   "kio-gdrive": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kio-gdrive-24.05.2.tar.xz",
-    "hash": "sha256-NEgZa5SzNN2DamQuBxHFbMDL9YaL4C6TQYDrNZVzkeE="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kio-gdrive-24.08.0.tar.xz",
+    "hash": "sha256-H2FIcR89lazbxiV74lCuUDCe2Vw519j7zaACm0NFr74="
   },
   "kio-zeroconf": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kio-zeroconf-24.05.2.tar.xz",
-    "hash": "sha256-i5OeGm0irHiv7VlrL7pJRyz0YFb4SiwrYosifewZHBU="
-  },
-  "kipi-plugins": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kipi-plugins-24.05.2.tar.xz",
-    "hash": "sha256-fVI7BMUq0pnkn/DNLhwdYViyQjr6UOH/WNuhIj1xDaw="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kio-zeroconf-24.08.0.tar.xz",
+    "hash": "sha256-OnVSm+KvjFCoFlhtc0fRnZyL2cu/cJkudBs2paS6K7w="
   },
   "kirigami-gallery": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kirigami-gallery-24.05.2.tar.xz",
-    "hash": "sha256-cq4uv+ycYPZR7st2fABzfjJf8elVdAT+rLJfIMeIK9w="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kirigami-gallery-24.08.0.tar.xz",
+    "hash": "sha256-UpirQVaDP3+2X6Qh+g+fY7V4vc+Hw9OAIk6fs7EyxEo="
   },
   "kiriki": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kiriki-24.05.2.tar.xz",
-    "hash": "sha256-Xsuze6kEURy1nsKNG5osZKFlqrFqlla2hD9kpxLc2j8="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kiriki-24.08.0.tar.xz",
+    "hash": "sha256-4K81n7TZWSvon1n+W4qjDc852KsAbgDiu9cDt6SG0jM="
   },
   "kiten": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kiten-24.05.2.tar.xz",
-    "hash": "sha256-Yq7M/NP02fiX2SvpiCJLR8GUb6KNwhmYWvLKLGPBpeQ="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kiten-24.08.0.tar.xz",
+    "hash": "sha256-f5KffVA7B0eG+paT0YC5/9nC10BaM5Buka9yN+5xVLI="
   },
   "kitinerary": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kitinerary-24.05.2.tar.xz",
-    "hash": "sha256-UZo6vPFtL1b9KiHxTIx305QgGWRUut9gir6qYAtq7bA="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kitinerary-24.08.0.tar.xz",
+    "hash": "sha256-vvuV8WIODJuqgiZKq/ugzGdsnuQFg5OL4gkfElTyzaw="
   },
   "kjournald": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kjournald-24.05.2.tar.xz",
-    "hash": "sha256-Ir9F/yA4/WT+U2QCfnG9a4LV4axTafhYynJeE806YWU="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kjournald-24.08.0.tar.xz",
+    "hash": "sha256-mZPS5PxfkepzlknYXFMZfFSwuNSe4oy96437YlkAM8Y="
   },
   "kjumpingcube": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kjumpingcube-24.05.2.tar.xz",
-    "hash": "sha256-ZCiVgdaBuY2ugJS6fAtLcRQjtGtD8i7KMYfZeLqgFMY="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kjumpingcube-24.08.0.tar.xz",
+    "hash": "sha256-88TO/fByNQohsH85CQyPswVOU2DhqEAkoDiT5ZQnoBE="
   },
   "kldap": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kldap-24.05.2.tar.xz",
-    "hash": "sha256-31eWlQ5ooGFm+/MAH49F/Ozjp8eqPClNChUTdyAKGdo="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kldap-24.08.0.tar.xz",
+    "hash": "sha256-PkXm7KztC3IBi7mn/Nn2ipaCN+oMK5U2JwQL6QhkAJQ="
   },
   "kleopatra": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kleopatra-24.05.2.tar.xz",
-    "hash": "sha256-qzfPRdkkeoB3/1EVdOZsjSeGvMpVjyqYM9NV8cbpoMo="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kleopatra-24.08.0.tar.xz",
+    "hash": "sha256-1qiptQIBpBqRNQYzxs7shh+lf7DKBzAYJYV5QtReoys="
   },
   "klettres": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/klettres-24.05.2.tar.xz",
-    "hash": "sha256-gY3l/q1Mor0aTsa2cYg10iMtUpD0h7KIwC67ijJOMG8="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/klettres-24.08.0.tar.xz",
+    "hash": "sha256-HhXa6pJSePIoTS5QD4mnGwSMuGD6db3PqJnAevX/gbI="
   },
   "klickety": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/klickety-24.05.2.tar.xz",
-    "hash": "sha256-amrEEaqls7362fpK1Q17FWOZ8laGjo+gzsgkv0VYYyY="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/klickety-24.08.0.tar.xz",
+    "hash": "sha256-//ovtQu0Qwin6byVbqWDi233mjdXd+hFGPXPa3hLGU0="
   },
   "klines": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/klines-24.05.2.tar.xz",
-    "hash": "sha256-vat5ulsHtoe8SUEcqDbQQY9aaPC4MHbsGjtwAcMB3rA="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/klines-24.08.0.tar.xz",
+    "hash": "sha256-MMKL9cNmL3HuKQAlmW8PDeEYdx7L+D3Bw3TGN1vcOFg="
   },
   "kmag": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kmag-24.05.2.tar.xz",
-    "hash": "sha256-nOvTLQFAkq1TR3LpKpxuQ/CM23pcmxHqftxfDbJMdWk="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kmag-24.08.0.tar.xz",
+    "hash": "sha256-aftNNBPuoxufhF8fZZZ4DZKeZq/PvxNFrfqbIOxkuqc="
   },
   "kmahjongg": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kmahjongg-24.05.2.tar.xz",
-    "hash": "sha256-ZqUTzvtDPf9+H2Qrrf9+hpQfdi0nYr4WGuWPB3vPox8="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kmahjongg-24.08.0.tar.xz",
+    "hash": "sha256-FlC1LdiQMAcDUHvM0UI0rsVQY7Lhgw0q7Q02BJoQtmM="
   },
   "kmail": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kmail-24.05.2.tar.xz",
-    "hash": "sha256-Yl4m72qsggMn2ovzKFHFvvWErUzgWDpwz8ugds1QYDw="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kmail-24.08.0.tar.xz",
+    "hash": "sha256-lNyJElVy+BrCo/s4ffOyDfLglGLYr3NDhtavX8+fwdM="
   },
   "kmail-account-wizard": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kmail-account-wizard-24.05.2.tar.xz",
-    "hash": "sha256-LuhW6BFJY+ObWgGKda1XwUDvsBkhx6bXT0WxG6Vq8kc="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kmail-account-wizard-24.08.0.tar.xz",
+    "hash": "sha256-I4Qyfo0JEaxqB/WG6ZvSxqR5rt98zT0bVabW9s/g2tQ="
   },
   "kmailtransport": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kmailtransport-24.05.2.tar.xz",
-    "hash": "sha256-nyAjyyDDM4X2lp6iXdpY+9/C79HXOmcSU2Be9UOuZjI="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kmailtransport-24.08.0.tar.xz",
+    "hash": "sha256-llhyO/aSXTOdybQ5K22KHPZOG9FLi5aD5q5H+RhrP58="
   },
   "kmbox": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kmbox-24.05.2.tar.xz",
-    "hash": "sha256-OfdUVV5Jqqud+nuut1u+C8K2LzS/JrOdjbGeYQF6Vzw="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kmbox-24.08.0.tar.xz",
+    "hash": "sha256-UCNBTXAREwWVeHnZZX7abHnqpr3Q9ImVu7H0iTNBAuM="
   },
   "kmime": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kmime-24.05.2.tar.xz",
-    "hash": "sha256-2C843Pl8ZJHGtzZ9uLGKZay1lNfrdSVD3CPGXUq6tqU="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kmime-24.08.0.tar.xz",
+    "hash": "sha256-nlqpDYojFLX7wBXwZpIvLh+lKdqtO3bf01FWepVDU8I="
   },
   "kmines": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kmines-24.05.2.tar.xz",
-    "hash": "sha256-FXK7ahDMCy7f/9Lw0iIJbl4ifnI0D5TrPAoKfFRb4Nk="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kmines-24.08.0.tar.xz",
+    "hash": "sha256-B9KVW7Z3zpHjAaahj1NfIGtU8karg01dZ8N3C/s87Ao="
   },
   "kmix": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kmix-24.05.2.tar.xz",
-    "hash": "sha256-b8zu9eW4WcRGTAzl6095uZ1X5NkKTnm0f/uuLWjUQME="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kmix-24.08.0.tar.xz",
+    "hash": "sha256-8SG70thSZcxBeyL1wbcz0V/LkXuyZRO5DbvK3V/Zd/k="
   },
   "kmousetool": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kmousetool-24.05.2.tar.xz",
-    "hash": "sha256-F92s1N9LneihoSHnrxGw9NjUP5VdNeynijTGEDVfCu4="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kmousetool-24.08.0.tar.xz",
+    "hash": "sha256-Ug2uvGzeDTtzs7+VOJ2dFtK7t5Tpcamlwxx7XQQwemc="
   },
   "kmouth": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kmouth-24.05.2.tar.xz",
-    "hash": "sha256-fezYHe48UttTG46qxHq5OV7V0nL//RZN7L31pPgOpb0="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kmouth-24.08.0.tar.xz",
+    "hash": "sha256-kOK6mzqcrCFc/Ky2CSjtTgEbvUnPml/Pp+GF1lPR1Hw="
   },
   "kmplot": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kmplot-24.05.2.tar.xz",
-    "hash": "sha256-ZoDB5lRLuoIFlIWpBT2VZ1NoGLngl2Fm7HziLkZvqPY="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kmplot-24.08.0.tar.xz",
+    "hash": "sha256-T2ohqTUE31cS8PJ69yKM+HEpSTU2tiRQvM4e8LpfmRI="
   },
   "knavalbattle": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/knavalbattle-24.05.2.tar.xz",
-    "hash": "sha256-S81N9CIk3Itbwhj2MfbwNIAbk6cCG0X/Ox5Cc1wZuWo="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/knavalbattle-24.08.0.tar.xz",
+    "hash": "sha256-u5yXhhOw/AoXIueX6+/AD0dkkyu7R+HTFfYqluUw8dU="
   },
   "knetwalk": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/knetwalk-24.05.2.tar.xz",
-    "hash": "sha256-2PHdI26x0vDNOadxOtqCGf5NI9BE8ys9ngUaKegRzdw="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/knetwalk-24.08.0.tar.xz",
+    "hash": "sha256-UKtpU7G0dv2QtnsUNLX1T+QEsPMiL+cZvgrFPXqAbn8="
   },
   "knights": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/knights-24.05.2.tar.xz",
-    "hash": "sha256-E1ETV8gTflUcyvFYqH/07iBC6ppe/B/qY6MpcNNRuqc="
-  },
-  "knotes": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/knotes-24.05.2.tar.xz",
-    "hash": "sha256-Tm2mjhzP1aL8rwOKZDi+97ZxRGsFo+c5eHtjaJAW1ZI="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/knights-24.08.0.tar.xz",
+    "hash": "sha256-M9sCuZsxF55CIj/b66ISJ7Rz6aXj1xT8LRc/f4N0okc="
   },
   "koko": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/koko-24.05.2.tar.xz",
-    "hash": "sha256-wspf8GccmCRKJ5sQ4IPd7VpQ0IBOecjpEgoEDdIIWhY="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/koko-24.08.0.tar.xz",
+    "hash": "sha256-dUjbFz7b/8tC/vaT2NCWbb/E745kmoXaXADMqM9MmFU="
   },
   "kolf": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kolf-24.05.2.tar.xz",
-    "hash": "sha256-xrw/QOtmUS5TDS15WGkECEBlDWW1OtgMuUiCxNuAGUQ="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kolf-24.08.0.tar.xz",
+    "hash": "sha256-2QmZlBSK6WDyIxd8JcG8XDneuPMVFDdPeroI0/BB/Xg="
   },
   "kollision": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kollision-24.05.2.tar.xz",
-    "hash": "sha256-Rz8PU/mB2u88eCmSuXREhz17gCzpXA/Nf71wcdZecLs="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kollision-24.08.0.tar.xz",
+    "hash": "sha256-VVdbCbs6HOB6EtugyyyKeYeJVnGnS4hyeETFfJRuwj4="
   },
   "kolourpaint": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kolourpaint-24.05.2.tar.xz",
-    "hash": "sha256-ebF3173o9YA12G4r9VIAESdJY1ik+pRt69lSocnxIbo="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kolourpaint-24.08.0.tar.xz",
+    "hash": "sha256-DbzZL29Vv0SNVVe/bxX8pXeSWcfAXy1IRhKcbCAkbY8="
   },
   "kompare": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kompare-24.05.2.tar.xz",
-    "hash": "sha256-sG/v49Dhl8WiBTWbmYDLkylS//cbeRlNdOnCQofqe44="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kompare-24.08.0.tar.xz",
+    "hash": "sha256-Md7D7zjzylqVvCJRg1bnIwG/2UCYwmn6av95auuPCA0="
   },
   "kongress": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kongress-24.05.2.tar.xz",
-    "hash": "sha256-4snFpiSEG3aTjtpUU8EIi7xDmY9yp0zQY6moTZR2560="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kongress-24.08.0.tar.xz",
+    "hash": "sha256-lB1kZpcA/8ixQ0tU/j+78U1tjultXQ1pr1DlZiUqNDY="
   },
   "konqueror": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/konqueror-24.05.2.tar.xz",
-    "hash": "sha256-imHrwI2BTnEMr8FO5F/C0ErTs1JHxYVvCON4FOx4NPo="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/konqueror-24.08.0.tar.xz",
+    "hash": "sha256-0RwVPbGmPThQ4FCRNVaqiPg0uk3fcEWhpXaZ7BmLN+Q="
   },
   "konquest": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/konquest-24.05.2.tar.xz",
-    "hash": "sha256-JXEhGKzKtX8Viz3yCQnu2SGRHQwATfhnV3+/COOA0y8="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/konquest-24.08.0.tar.xz",
+    "hash": "sha256-AukocveKyFpoW4SVItpA2a3JrPZ2JgywUlsKIt94J3A="
   },
   "konsole": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/konsole-24.05.2.tar.xz",
-    "hash": "sha256-HQXvG/pTHkH5YlrLle6xjvVAn6UWDUuXbOaZd1lRiZQ="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/konsole-24.08.0.tar.xz",
+    "hash": "sha256-AJXxr8TkpM02oSopJ+CQ5i+w0BbTiRS8hYr1aLdBYQE="
   },
   "kontact": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kontact-24.05.2.tar.xz",
-    "hash": "sha256-QCeAqSh0LBvG4idkTPlYY9FwtZJJcxz0XsUOk8ibqsU="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kontact-24.08.0.tar.xz",
+    "hash": "sha256-UUPIrP5Dd5wLtQ+nrjtYjsEepg8SPascncQt6egxtA4="
   },
   "kontactinterface": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kontactinterface-24.05.2.tar.xz",
-    "hash": "sha256-bIVK5cvJN/Sbxjia0ueDvOCrY9sK9nrNKL/EmwSv6RU="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kontactinterface-24.08.0.tar.xz",
+    "hash": "sha256-9mOFH6UY2TXqhteBOHx5fyEpl93v8m95Il5lzYuUwrM="
   },
   "kontrast": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kontrast-24.05.2.tar.xz",
-    "hash": "sha256-lLdQGX8ocgr9jUNfR95LFOSEGt0/vGY6HOc0gwy3x2Y="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kontrast-24.08.0.tar.xz",
+    "hash": "sha256-0WPUA6144PQtoJa5mtu+DykJU8FwMs0MFw5tj1r910c="
   },
   "konversation": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/konversation-24.05.2.tar.xz",
-    "hash": "sha256-VPMPbdk1EEqpEyaJN26OpzFRK7jqQhmbiiSOJmhmL9Y="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/konversation-24.08.0.tar.xz",
+    "hash": "sha256-0WWH9QzGUZvo8Idv/M0/azyRQmUgRmN6OTzYInWJB6A="
   },
   "kopeninghours": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kopeninghours-24.05.2.tar.xz",
-    "hash": "sha256-ZI7NiyK08JCWdM46mR9zFn5mSLiuNeaJ+BbRsPWDUYw="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kopeninghours-24.08.0.tar.xz",
+    "hash": "sha256-2cl7PG/8bHEFvB+JB4hHWobke8Anh5FtrmRZvcw2WNY="
   },
   "korganizer": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/korganizer-24.05.2.tar.xz",
-    "hash": "sha256-BMWhZibiZRGdJOte/nweyTJH/1v+3nmZ85YFaIijioM="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/korganizer-24.08.0.tar.xz",
+    "hash": "sha256-J9Gt4vSOidseS7uufqcaVWHmZgBGbY4Sjx6M+Vsu6yA="
   },
   "kosmindoormap": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kosmindoormap-24.05.2.tar.xz",
-    "hash": "sha256-lW598R4olXhmye5N4NCLalns92mGJ5npXNQkaDeCzMY="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kosmindoormap-24.08.0.tar.xz",
+    "hash": "sha256-t0x46OIDj3UWXcmJmhZJjlJFgMmuaHJpo41sWlgqspk="
   },
   "kpat": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kpat-24.05.2.tar.xz",
-    "hash": "sha256-PntCbu4JBbyRqMNcNgMeinLvlv+LWY5SS2suguxeobA="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kpat-24.08.0.tar.xz",
+    "hash": "sha256-18llnfgpl+NTRdSsmaY8gbVXcyzRrL9n8pSyhLvBXj0="
   },
   "kpimtextedit": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kpimtextedit-24.05.2.tar.xz",
-    "hash": "sha256-Sggc8ZYxesW7nR0f2Vynl2Xs1WN01708MFHqGaWFIdU="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kpimtextedit-24.08.0.tar.xz",
+    "hash": "sha256-q8fVFwlnsBD6as4v92JnG1ISqd5FQvPaP8MdvnI1wKM="
   },
   "kpkpass": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kpkpass-24.05.2.tar.xz",
-    "hash": "sha256-nQNvYxMTv/DEx4sri2hw7tPU+Z4zh+UX+xYVO56qF7M="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kpkpass-24.08.0.tar.xz",
+    "hash": "sha256-D7bLVHoFAdT70B3UmYbpjUL/Sv4CpNzgrLt0HN/2sbs="
   },
   "kpmcore": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kpmcore-24.05.2.tar.xz",
-    "hash": "sha256-joZGv+mQg0rLvlYUkBWq7NMJnMLpEVrHQmotiHR3Nds="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kpmcore-24.08.0.tar.xz",
+    "hash": "sha256-rCX+KCl7oqMor6oDwOXYF63jcU13k6kKIE+baUsJDWc="
   },
   "kpublictransport": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kpublictransport-24.05.2.tar.xz",
-    "hash": "sha256-UgY8+Kh+MB0tg3dZ2F+5AzIBmiWLVnvarsSnh22d6Lw="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kpublictransport-24.08.0.tar.xz",
+    "hash": "sha256-6RRF031M4Pa7mqDAOepz8nCfZXEr0Rxy86g6rbwDjJY="
   },
   "kqtquickcharts": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kqtquickcharts-24.05.2.tar.xz",
-    "hash": "sha256-CJxiIMFQxh8cnhyH5vPU6ODn0vMka8eYMtx9es7DFiw="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kqtquickcharts-24.08.0.tar.xz",
+    "hash": "sha256-1B2Vg8ukbLNt407DVef3PPd+OAqP+yvTS/93nja+L2o="
   },
   "krdc": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/krdc-24.05.2.tar.xz",
-    "hash": "sha256-sIyU9zaqqMCCaJWuFVIwuaJcX0AwbK6tpaRSOoieiXc="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/krdc-24.08.0.tar.xz",
+    "hash": "sha256-tr/aXajvUu83rA1A8ddV+CrC5onzSG05nZu5tXruMwU="
   },
   "krecorder": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/krecorder-24.05.2.tar.xz",
-    "hash": "sha256-Xg2dryjji4SyQUbJHl9CQGGKYG2nsGgNBDCCyG06k/M="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/krecorder-24.08.0.tar.xz",
+    "hash": "sha256-LCpD9pzXvGj1hLIV++OmBl5wXR8JQZhpEECLqwYOZa8="
   },
   "kreversi": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kreversi-24.05.2.tar.xz",
-    "hash": "sha256-UBkxBTOiwpS7HIzmufFUWQLritx22FKNQANALOgMMO8="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kreversi-24.08.0.tar.xz",
+    "hash": "sha256-zhrjBv8EgbSwK27vIEBzRBW+XPTMUHTpxNcdTcrvsTQ="
   },
   "krfb": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/krfb-24.05.2.tar.xz",
-    "hash": "sha256-kTH8dnQtzagi+FIWpL2QLM2GfdXMcto4EC6zpuYmt4Y="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/krfb-24.08.0.tar.xz",
+    "hash": "sha256-0IwKqlT/oFWLBFBdplVjF2mVt1rBlKFLWG2lWZEGGMQ="
   },
   "kross-interpreters": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kross-interpreters-24.05.2.tar.xz",
-    "hash": "sha256-ON8vPrmU5UtfES2XGMZWNqR02nReDuR/m/HlXv5WNYs="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kross-interpreters-24.08.0.tar.xz",
+    "hash": "sha256-CiBDIPQQsRItXtCwuneAWN1yLeuf1NqZqdDDnmnwyMI="
   },
   "kruler": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kruler-24.05.2.tar.xz",
-    "hash": "sha256-mIX7BXqGoGqyX8To1lUE+mqcrRa9/FevkVWlvVSyhpc="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kruler-24.08.0.tar.xz",
+    "hash": "sha256-d6r/L2d+7TOGzZot+IZ5/c0ZQEwy2GFVazzE2+VOkb8="
   },
   "ksanecore": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/ksanecore-24.05.2.tar.xz",
-    "hash": "sha256-qUObb2hjY/oyxvSlKH6MXfhlRwFeZLiFh2kdZEkuyV0="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/ksanecore-24.08.0.tar.xz",
+    "hash": "sha256-jTe4HuWtzkNQ1s5RwEWyXf3uX+RQVv2Z6fKyHVPARy0="
   },
   "kshisen": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kshisen-24.05.2.tar.xz",
-    "hash": "sha256-wflOYeGHl5pDH3QmkmnSA+XCAo5TNL5zLtDxuqlEoq8="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kshisen-24.08.0.tar.xz",
+    "hash": "sha256-9fjZOUc4hngc+Sr3YwpK3wAKPRKFPNHQThzQ5qyV7Co="
   },
   "ksirk": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/ksirk-24.05.2.tar.xz",
-    "hash": "sha256-iWLom5Xy+UYHca/uODYInNyh+/RIeRh1PTpTRy76KU4="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/ksirk-24.08.0.tar.xz",
+    "hash": "sha256-aalvqmlVkqEohmpKHhXBAYropkc7/r5U/3kzwC8IISg="
   },
   "ksmtp": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/ksmtp-24.05.2.tar.xz",
-    "hash": "sha256-i0BLahRlrU8Nc4lYt5Lb1bZZ4wFzjiSOja8cF2JV8+w="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/ksmtp-24.08.0.tar.xz",
+    "hash": "sha256-QJ/8+W5D6LZcxJwVdtmiFOf7rGOJVPqehkPUYgzrzHQ="
   },
   "ksnakeduel": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/ksnakeduel-24.05.2.tar.xz",
-    "hash": "sha256-6yRBxuSowZREulIj2mhXmSCgcNkwm6NUbbChxVf+aIc="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/ksnakeduel-24.08.0.tar.xz",
+    "hash": "sha256-NAxI0GcmRqee2WNbFwhrQ4kXZuvghbTJ4oNRP/T+bkg="
   },
   "kspaceduel": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kspaceduel-24.05.2.tar.xz",
-    "hash": "sha256-QHExUXgS9rZRttNkXcp4XJqWaWfSuyo5TP9JssToUhM="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kspaceduel-24.08.0.tar.xz",
+    "hash": "sha256-gXjVRIdZ7Nvr8z/WvY2eXzfi5WI/V1e1A82/O0enYzA="
   },
   "ksquares": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/ksquares-24.05.2.tar.xz",
-    "hash": "sha256-O7w0Vs0hZDylCXofZtZkDXhrweMMSD8HgKPclyO2tNo="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/ksquares-24.08.0.tar.xz",
+    "hash": "sha256-q498N7qP1G+TonbahvY5+jIn08Sv9VBjCrnVdImIeLQ="
   },
   "ksudoku": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/ksudoku-24.05.2.tar.xz",
-    "hash": "sha256-YKHEJbehEYE4bL5Whf4RmDIlMju1opjqA5J6Iyqgz8M="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/ksudoku-24.08.0.tar.xz",
+    "hash": "sha256-o0h2qqZ1LF1hPYfT/1HSMwxMWXNmXv8DoZwIcivnUxE="
   },
   "ksystemlog": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/ksystemlog-24.05.2.tar.xz",
-    "hash": "sha256-8RnI75N7r3mUy0ftdKrfx+TpSL43e+bBI7airQv2n/4="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/ksystemlog-24.08.0.tar.xz",
+    "hash": "sha256-0EuV0VoqXvVbtQy/azpYXvgrFkkfw8mw2oIx3BeMbFI="
   },
   "kteatime": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kteatime-24.05.2.tar.xz",
-    "hash": "sha256-KsMatqKDwO+p0/IhDwTUaK415Pln2HzyiGw6yYImTsI="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kteatime-24.08.0.tar.xz",
+    "hash": "sha256-EYUaSftTq3Qx194iGAppByifLNGnL2jVFWEZOVSnV1M="
   },
   "ktimer": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/ktimer-24.05.2.tar.xz",
-    "hash": "sha256-1xbKNSIhkLmfOKGd4ZMK6zctWLlNB+BX15iw23rnbug="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/ktimer-24.08.0.tar.xz",
+    "hash": "sha256-oCxXlOyOSBeFqosFwOvN9U8JrOIY434XFRLPlSo8Fqc="
   },
   "ktnef": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/ktnef-24.05.2.tar.xz",
-    "hash": "sha256-CBVKFSJPY8ijE1lt3V5wL9SLzEM1BzBpjMZqC6MbIew="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/ktnef-24.08.0.tar.xz",
+    "hash": "sha256-Jero6cKN56hUEKsV11h07DK1ECrVZucZYZQRQuPVLGY="
   },
   "ktorrent": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/ktorrent-24.05.2.tar.xz",
-    "hash": "sha256-AE8JIXqhNTKtw+osrgTtcEPAbhxNnZYTz1ZmlwlkJtU="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/ktorrent-24.08.0.tar.xz",
+    "hash": "sha256-wK5GiaqT9QBZIIgFjefLFuuZVuSBKtPTo7p+upCOJ0E="
   },
   "ktouch": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/ktouch-24.05.2.tar.xz",
-    "hash": "sha256-hSHVh7NBgrgSpN6mmbNI5eZMsfjPUVkXP62+mFfQZpg="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/ktouch-24.08.0.tar.xz",
+    "hash": "sha256-bBsZBV/ga5msdoUttTWEbU1IKkF6jbwzv0iNwXK//BQ="
   },
   "ktrip": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/ktrip-24.05.2.tar.xz",
-    "hash": "sha256-TocRWzrVJVrvXsqkP0n3QyaNy+KY5OiZsTnDalDA08I="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/ktrip-24.08.0.tar.xz",
+    "hash": "sha256-Ya41l/Z/7HGteY+H7OwNqQpm1o3zK3bFUfeGyH8gQJE="
   },
   "ktuberling": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/ktuberling-24.05.2.tar.xz",
-    "hash": "sha256-WawPL1ycP56CX9GmEzloBaLnDuK+hsTKIdL44Aj80ZU="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/ktuberling-24.08.0.tar.xz",
+    "hash": "sha256-3U3xWYoZRKdzw3YKgcSnJl0e8UA8x3zbue5oZcmMV5A="
   },
   "kturtle": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kturtle-24.05.2.tar.xz",
-    "hash": "sha256-waZIrr37RX02a3FBxYTQARAAM9rJqURB/7kWTP8z+dM="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kturtle-24.08.0.tar.xz",
+    "hash": "sha256-W2ehCybNjs+rJD6wzSVIV9qLXibgCYgnfO89yvJxaTQ="
   },
   "kubrick": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kubrick-24.05.2.tar.xz",
-    "hash": "sha256-f+cd7s45HWrW+plwh2RPxX07M4Q4Ds4bbac+45bMrBY="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kubrick-24.08.0.tar.xz",
+    "hash": "sha256-zmklL8jYSVTSWhUZZc6QgzPFkIYdClcPKkEuTd/Imp0="
   },
   "kwalletmanager": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kwalletmanager-24.05.2.tar.xz",
-    "hash": "sha256-w1Sdsrwo/Pxtfit8nv3bFJeMB/fUvBCgKtOhxulbwvw="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kwalletmanager-24.08.0.tar.xz",
+    "hash": "sha256-CPkA+e93CyvJIIeB5dzbfgxD8MekehUVsYiPJHVlQvc="
   },
   "kwave": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kwave-24.05.2.tar.xz",
-    "hash": "sha256-DoG1DSGjnBqVfQzUH/IOAGgcCOUImL7/YclpyGpXb7w="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kwave-24.08.0.tar.xz",
+    "hash": "sha256-w6rlGXSpFDuzfFCcwSPABCTMUXNdwSsBVDDwg5v4RNo="
   },
   "kweather": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kweather-24.05.2.tar.xz",
-    "hash": "sha256-F423NaZKbPgwP0UCLooy2P+2psOQnEmI2LMBwhodDRY="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kweather-24.08.0.tar.xz",
+    "hash": "sha256-arQZYb9Xv+tCtnkWfzpC4livJkuRllTnD3gLgU0eA1Q="
+  },
+  "kweathercore": {
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kweathercore-24.08.0.tar.xz",
+    "hash": "sha256-raRpFE8s119wxtR0uWXj1c9JyAxPMnD602OZiJEmsbI="
   },
   "kwordquiz": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/kwordquiz-24.05.2.tar.xz",
-    "hash": "sha256-AJnkGl9Fdx0miCcqOnCMjlxbB4GlbNqaOL8AFfUScOo="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/kwordquiz-24.08.0.tar.xz",
+    "hash": "sha256-ebRx+Y4cuDbbxMleW33ClXOf2j9zYIc+hAVFgyTA5Bw="
   },
   "libgravatar": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/libgravatar-24.05.2.tar.xz",
-    "hash": "sha256-nm+FT360ZOp2q/54hgd40ibB4DjEdAjERQXCZnOIZnY="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/libgravatar-24.08.0.tar.xz",
+    "hash": "sha256-MY5VHQ66AT1rqh1SXgbdtU0e5rmoVAX438sFf9ZbHfs="
   },
   "libkcddb": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/libkcddb-24.05.2.tar.xz",
-    "hash": "sha256-NjEPZAFSTD8kf8ti5aWZauQ2PsBaUpBVJMzKUR2DUyw="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/libkcddb-24.08.0.tar.xz",
+    "hash": "sha256-Ystogr/0zidLxemHFd7Mi4lk+YCReCGe9Jy9N9CRlBo="
   },
   "libkcompactdisc": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/libkcompactdisc-24.05.2.tar.xz",
-    "hash": "sha256-Fb+UM/fws+I2mMED/UKrnkSyPu7cJoHPsptyrIrdBtI="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/libkcompactdisc-24.08.0.tar.xz",
+    "hash": "sha256-QL4OXtsFGqfejKfOIOdd6TXzTje2pSUbetHzCIpGazw="
   },
   "libkdcraw": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/libkdcraw-24.05.2.tar.xz",
-    "hash": "sha256-WevBY07M/FuaEMkuwqufPkkkXCBEaSxs+3FyOaKLiig="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/libkdcraw-24.08.0.tar.xz",
+    "hash": "sha256-tkt/CUKWvk5on0hGyNOsgvk9wwy9ksy/YrZVluiGJcI="
   },
   "libkdegames": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/libkdegames-24.05.2.tar.xz",
-    "hash": "sha256-6vIWt5MzMqDT4FU/11mIL+0i1Zs5gGduX26XZRWkEOs="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/libkdegames-24.08.0.tar.xz",
+    "hash": "sha256-IvnUIHbYlqjgpVuOALN5dBgOn2uGBrARA4247m9DV8U="
   },
   "libkdepim": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/libkdepim-24.05.2.tar.xz",
-    "hash": "sha256-A9NqVVUqwmXXuEwQjsc1OHUIMC5XfH8jkrqi6rrEQsw="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/libkdepim-24.08.0.tar.xz",
+    "hash": "sha256-NrdzUbmL3RLLKnA+s/TIe1akf4G84SQYxNZ0EkZey8o="
   },
   "libkeduvocdocument": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/libkeduvocdocument-24.05.2.tar.xz",
-    "hash": "sha256-MvJ6OZmpCjV4/AOTfs9D0xyX7w21/e25wKza3HAYshE="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/libkeduvocdocument-24.08.0.tar.xz",
+    "hash": "sha256-n/lNd8Zu9XS8UfU4T6M3CoVFJKgJurEKKSzNV9cjqMU="
   },
   "libkexiv2": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/libkexiv2-24.05.2.tar.xz",
-    "hash": "sha256-kFlfYeL03LPYsyywpKHH9PxeMQURGt1RTJnbJPc04xM="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/libkexiv2-24.08.0.tar.xz",
+    "hash": "sha256-YV+qaUmskGmDLTgcVqfIMRpCDF1CxNZ0utpiYFpVcpE="
   },
   "libkgapi": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/libkgapi-24.05.2.tar.xz",
-    "hash": "sha256-wxfJbJlnCP+Guy4N4N3NtUKFlIsTbjBzlpxgyfhfGUg="
-  },
-  "libkipi": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/libkipi-24.05.2.tar.xz",
-    "hash": "sha256-TAbakUqzvZUpdswTXSTDB+ly7wAHx1RzjzZE5WfbiLo="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/libkgapi-24.08.0.tar.xz",
+    "hash": "sha256-Hbnl4rG7VQs2eA+ateVx4Vt105fFVV4OGP2ONUHdyRU="
   },
   "libkleo": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/libkleo-24.05.2.tar.xz",
-    "hash": "sha256-QL5LcdUBVdWFsUNlXaksFLsgEpDmIgPaFs5XbfrXXoA="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/libkleo-24.08.0.tar.xz",
+    "hash": "sha256-lRZX62JWhvEzBf2uHVLgxeWhCOHzugPRCAI5oMD1MfE="
   },
   "libkmahjongg": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/libkmahjongg-24.05.2.tar.xz",
-    "hash": "sha256-w+zk0wT/kMqa2XKKLajuOzsZgnfQElwwSZzsyafNWq4="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/libkmahjongg-24.08.0.tar.xz",
+    "hash": "sha256-jg09iIjDgyg3+Y/+dUiz/W+WF8Ai/jxQz29A3hfp93s="
   },
   "libkomparediff2": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/libkomparediff2-24.05.2.tar.xz",
-    "hash": "sha256-Hg6CiG8xhqtA3rvaR18W1vGSKktVRlQLnMIm0pqWn7w="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/libkomparediff2-24.08.0.tar.xz",
+    "hash": "sha256-qfV+nxGzTdncFI+4XC/JBPbIqH3ZLmdsOH1bhQzQzGY="
   },
   "libksane": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/libksane-24.05.2.tar.xz",
-    "hash": "sha256-b9z22MOJY9xGxgxo7OTwcib9XVoO4WRMkIuveXq1Stk="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/libksane-24.08.0.tar.xz",
+    "hash": "sha256-S/vFYomxj8AggJ1cuJGFCUeDNwco4Ct83So4MrYJuz0="
   },
   "libksieve": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/libksieve-24.05.2.tar.xz",
-    "hash": "sha256-ZzyFr+WsZy03L+SYCEusLYTk6jzkteuR8Iv6TD1BTP8="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/libksieve-24.08.0.tar.xz",
+    "hash": "sha256-j0ISnmvWqDt1HwQ9DHsxbc6318Af1ZWpjXputlj56BQ="
   },
   "libktorrent": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/libktorrent-24.05.2.tar.xz",
-    "hash": "sha256-KP3EfzSP7lHHcWrIMlY7MFrL7FLJ0pvhbrN8mcAOI78="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/libktorrent-24.08.0.tar.xz",
+    "hash": "sha256-f16GYmQvhdbXav4A4cN98DD8Kk8z2UXWxuJ9JAGvs9E="
   },
   "lokalize": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/lokalize-24.05.2.tar.xz",
-    "hash": "sha256-uq7Y47kTpM5XJvZujzETp0gN/uCN17/X+0cJ8YeaCnA="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/lokalize-24.08.0.tar.xz",
+    "hash": "sha256-t4dEUvwUnTLv2o3ARxn3V4s/InPuqCJ7K/JXVGUKnKY="
   },
   "lskat": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/lskat-24.05.2.tar.xz",
-    "hash": "sha256-XN+pureJAoh9BWxMF6YAX5nkVIQ5Jsz0oWxkOT/Cr9w="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/lskat-24.08.0.tar.xz",
+    "hash": "sha256-OvVvW569ab/H/WQSvqmyiDbTf5K4QSygJNxDKs7V35c="
   },
   "mailcommon": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/mailcommon-24.05.2.tar.xz",
-    "hash": "sha256-2S39QeiLWna3oa5ZzZm3ZvWk2X94dn7bDqHbghF4Q2g="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/mailcommon-24.08.0.tar.xz",
+    "hash": "sha256-6Ud0WtcsS0uc80dC/Oz4TUVml4XQ3wgfXE5Z3gCQDhE="
   },
   "mailimporter": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/mailimporter-24.05.2.tar.xz",
-    "hash": "sha256-T5QeNcfQjKtHQLDnGrvG7CoG62HfKsEQNXEJ7cH5XEI="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/mailimporter-24.08.0.tar.xz",
+    "hash": "sha256-ZfxxidFpgoSgN2Nfx/tsZFc3xLxhqLI21npofra7YtM="
   },
   "marble": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/marble-24.05.2.tar.xz",
-    "hash": "sha256-gKcnu6L16Il13feLQdlpuwrJPPZEeSTbM2PM0uJaP4I="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/marble-24.08.0.tar.xz",
+    "hash": "sha256-vALHCcFVGPocan2v7yxQfhRXHU9yJIb6yhv44YvpMaU="
   },
   "markdownpart": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/markdownpart-24.05.2.tar.xz",
-    "hash": "sha256-XW1/MpBLVZtDBjSIlUf9FomFWqhvqLCLD4bc02wodRQ="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/markdownpart-24.08.0.tar.xz",
+    "hash": "sha256-L4O25JE3CZUxRLhzoBp5tugcp14zvq5D/DeIu9gP/Rc="
+  },
+  "massif-visualizer": {
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/massif-visualizer-24.08.0.tar.xz",
+    "hash": "sha256-3WBcRz9tLHfNKm66q1ZFp3hO9+QUplv/NXg26KJt9ZA="
   },
   "mbox-importer": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/mbox-importer-24.05.2.tar.xz",
-    "hash": "sha256-AijqERgF4zmXjPmgXJJjXxPkTDd/zAXknOulXy8KdAM="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/mbox-importer-24.08.0.tar.xz",
+    "hash": "sha256-VZoRLA28c8oVLR0jekFJ3qmM6X7LdVZvve82p+GyHDY="
   },
   "merkuro": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/merkuro-24.05.2.tar.xz",
-    "hash": "sha256-0NF0/Ap5RmyHuh/QozwiMOieeBxzA6+M6bSTZwBS1lg="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/merkuro-24.08.0.tar.xz",
+    "hash": "sha256-cmBwvvOEU+rdPe5oto+ylNwhUQe5jBqO20YbrRyfva4="
   },
   "messagelib": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/messagelib-24.05.2.tar.xz",
-    "hash": "sha256-9F1RYNR0bBfJKy6afA59dAjw5gDj0cDlyMk6/ANU9dQ="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/messagelib-24.08.0.tar.xz",
+    "hash": "sha256-xEwMTsMFa0eTCEb0TraFR52wYoHHnurXjt9XkDuKuKU="
   },
   "mimetreeparser": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/mimetreeparser-24.05.2.tar.xz",
-    "hash": "sha256-iSlXFXt2sJDUXDYgSw3fed5KpiI8LXznXrYrihWnWow="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/mimetreeparser-24.08.0.tar.xz",
+    "hash": "sha256-vAQBp9TbrksYzq19eItUvWsntGCFCymbAfB7RwadsF4="
   },
   "minuet": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/minuet-24.05.2.tar.xz",
-    "hash": "sha256-D35l8aJ9fEFH2pd4yQOu4DGpoLwu+9n98pStYZkhWnM="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/minuet-24.08.0.tar.xz",
+    "hash": "sha256-fpo9jvI7pJrKFi4XjTrGS+gxfPMoDS3v+adVS5d2RXM="
   },
   "neochat": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/neochat-24.05.2.tar.xz",
-    "hash": "sha256-z9QZqHy75f7L14MxiSVe4vWCtOH7D0+Ive9+YKkvvI8="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/neochat-24.08.0.tar.xz",
+    "hash": "sha256-a3LRhkzA2QcEMYyJcLncai2s1UH8W5XEbc67XGphcF8="
   },
   "okular": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/okular-24.05.2.tar.xz",
-    "hash": "sha256-5xjUiEtG+/QwAzwu0OgMtQ5tR252zP2koscdhABRA04="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/okular-24.08.0.tar.xz",
+    "hash": "sha256-PeFuJilLOGMnDfF2BAOmdro9cgRzi+vOigVWLZMsMYs="
   },
   "palapeli": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/palapeli-24.05.2.tar.xz",
-    "hash": "sha256-ZG9AY42SaexQTkdEKuHQVkJoFP9VpYvmOEvem93KZpA="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/palapeli-24.08.0.tar.xz",
+    "hash": "sha256-VyhEOYlURTtfjcUxa7D0uc4WCqBKCNs3OXqas6yvgGk="
   },
   "parley": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/parley-24.05.2.tar.xz",
-    "hash": "sha256-szEYNr/iZi1OM9Um3wacZaaiGeRy+G89HcomZoy9H8Q="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/parley-24.08.0.tar.xz",
+    "hash": "sha256-xc2yp8U4X013GWaWpWmOjgWSrDh2X0nnUK96RuLOB7M="
   },
   "partitionmanager": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/partitionmanager-24.05.2.tar.xz",
-    "hash": "sha256-xncmOePQCWPx92MLmp9q6yWmUFYnnXel6DxLtPnktQc="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/partitionmanager-24.08.0.tar.xz",
+    "hash": "sha256-9fjcTxqqFkuXxBCGyjgH75OmjZUi+Q3RZ+bH563sZKs="
   },
   "picmi": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/picmi-24.05.2.tar.xz",
-    "hash": "sha256-BXDnesjFdGpI9jXAzBXSNRtgDrBU3+l/By/csyJfo3c="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/picmi-24.08.0.tar.xz",
+    "hash": "sha256-eDu6M8fC+FkxHtM7iG9QuyRYDqgN5ZHFijGe11d3ooQ="
   },
   "pimcommon": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/pimcommon-24.05.2.tar.xz",
-    "hash": "sha256-0L9N43VgM7sO7MDbVzhVhbVPKzZtqKROSmm0FvpU/0w="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/pimcommon-24.08.0.tar.xz",
+    "hash": "sha256-zo6F5Fv8TviPDAgXGfz4+tR0PJvAsQmhOpxzZi4b130="
   },
   "pim-data-exporter": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/pim-data-exporter-24.05.2.tar.xz",
-    "hash": "sha256-z+lEaoK7VfIRmQ4lVdzJeFhT7GGHqe6r1Pe13kvxx80="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/pim-data-exporter-24.08.0.tar.xz",
+    "hash": "sha256-MSWiGSKJQYwI5yVSYExxBPLo8w9MPXwYGhdJqItMsfU="
   },
   "pim-sieve-editor": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/pim-sieve-editor-24.05.2.tar.xz",
-    "hash": "sha256-cUcJIcyw/2x5NP9B6lHp/ujZO4rw6dxunjEqbjyForo="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/pim-sieve-editor-24.08.0.tar.xz",
+    "hash": "sha256-506FaBQs9/vrkmMwE9Lzn0dTcb9jJbP66aJvV5RjGrk="
   },
   "plasmatube": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/plasmatube-24.05.2.tar.xz",
-    "hash": "sha256-NWbtiI9oTGvfEJeRXCBJa0nA6Ppv8etcc5nD/bQPdjY="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/plasmatube-24.08.0.tar.xz",
+    "hash": "sha256-s8D03CEkaNE9L61zO8Jnt27mnYRTf4PvcbRX7HmuDLg="
   },
   "poxml": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/poxml-24.05.2.tar.xz",
-    "hash": "sha256-M+sU0eYsJ9kN9LqZuuCpJzn7aDpfQz9TL0WsKI/WKCU="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/poxml-24.08.0.tar.xz",
+    "hash": "sha256-wHJfCs2lCrVLr8SZ/Ru17004LvbPaLvkJREUY8DbUWo="
   },
   "qmlkonsole": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/qmlkonsole-24.05.2.tar.xz",
-    "hash": "sha256-bVVfhqHxNrM7TeUS158pxDtxTDJvdidKVTR1NwL+Sns="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/qmlkonsole-24.08.0.tar.xz",
+    "hash": "sha256-hIgG4AcE1ElGsxmkSeuibBp5CqKIE5+355owSAkKdAw="
   },
   "rocs": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/rocs-24.05.2.tar.xz",
-    "hash": "sha256-61YdDbM25NYqpl3YEeKk/5WSMPvVpqjTv0eGJsPvGr4="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/rocs-24.08.0.tar.xz",
+    "hash": "sha256-dGHHkdWrOylYGruihprg+57Ayod8evJysqAXCGDa0Yw="
   },
   "signon-kwallet-extension": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/signon-kwallet-extension-24.05.2.tar.xz",
-    "hash": "sha256-rXfFldJUoCmBXjdgAvA4yn+BoQI8YNeypR5ZJT9xb0Y="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/signon-kwallet-extension-24.08.0.tar.xz",
+    "hash": "sha256-1cxHu5z+RchXrOYsDYBSnugOAFuWNpV5zzYE8SLOEsE="
   },
   "skanlite": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/skanlite-24.05.2.tar.xz",
-    "hash": "sha256-o5swIF6Q+QAqtltsfz/LvGoE44NWDmsCm6q8DuHLGVA="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/skanlite-24.08.0.tar.xz",
+    "hash": "sha256-NDvrGS3AGEa3WTpTD+RoUF3YOSqOJ3jJJ0aYSAW1/78="
   },
   "skanpage": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/skanpage-24.05.2.tar.xz",
-    "hash": "sha256-FHMix7WLqkx25TSO1PfZPKrokv4R4uvu03o1R4loOac="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/skanpage-24.08.0.tar.xz",
+    "hash": "sha256-aF7Q+f021EpwuMdU+W66p8X4Z6XB8RBPdfXXoS66lIQ="
   },
   "skladnik": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/skladnik-24.05.2.tar.xz",
-    "hash": "sha256-Dm7S0gFrnfJOFIxvH7eL6bbOD56WTN9clzcTgjsriXU="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/skladnik-24.08.0.tar.xz",
+    "hash": "sha256-U1Q3bJAnOyxAQyxdAlFZlqnMMZEZeU/bisxjoBxG2Yg="
   },
   "spectacle": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/spectacle-24.05.2.tar.xz",
-    "hash": "sha256-FMFDX7BXqj0IhSnii2QHufT4nV9TmdWIWQRMK3VHbYI="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/spectacle-24.08.0.tar.xz",
+    "hash": "sha256-jTcTXG7dYvCfXmAEvvlHMxRmzyD97XlFBQDcgC3RrYw="
   },
   "step": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/step-24.05.2.tar.xz",
-    "hash": "sha256-pEFxOVMUAtcRAW1RZ1rblT8BLBaBsF6P6ciM9LFfJjM="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/step-24.08.0.tar.xz",
+    "hash": "sha256-bI89lq4xelB+0rRUQcUQ5+92qbm+rrz35WiCkokTblE="
   },
   "svgpart": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/svgpart-24.05.2.tar.xz",
-    "hash": "sha256-XTvXUYP5bSxCzdVITwxSaksmKCLBWVnEIR0b+rgit5o="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/svgpart-24.08.0.tar.xz",
+    "hash": "sha256-IWvu1JWcImFb1x5NStM1AdpNK8MNqgUXlLne6vp+EzQ="
   },
   "sweeper": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/sweeper-24.05.2.tar.xz",
-    "hash": "sha256-RVHLMJsBoycIeQLQaBZCY5HuiKvGuY7bs0lxdA2SLGg="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/sweeper-24.08.0.tar.xz",
+    "hash": "sha256-F2t9cbNEVF7av45GyfcBxKAXAfMW4HeN7U8ZgW82TN8="
   },
   "telly-skout": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/telly-skout-24.05.2.tar.xz",
-    "hash": "sha256-NJUpb6dKqqT0MPBRfyunPmCA7+A6HvwOFaMLMiEUcoY="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/telly-skout-24.08.0.tar.xz",
+    "hash": "sha256-oSdsoZ2+N2DdXvrp7V+D/LHV7AbU84h81QDBeaKxZ/M="
   },
   "tokodon": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/tokodon-24.05.2.tar.xz",
-    "hash": "sha256-mvfw33He/WvL0mTPfsS09ukThHL/uazvsGAfN7c9cus="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/tokodon-24.08.0.tar.xz",
+    "hash": "sha256-JNQhc5hmCGCCd/F/VofMJfbJOWjAkjlFzKJ9oTrkB4o="
   },
   "umbrello": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/umbrello-24.05.2.tar.xz",
-    "hash": "sha256-k8v3DnYJhKkdTwjW2mad2DbmH8Oh6m4/5SuZGWBJyKc="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/umbrello-24.08.0.tar.xz",
+    "hash": "sha256-eQnTzMyH2yOVQhrFIqNGMQgbBhsLHaHvAIEV26sBEro="
   },
   "yakuake": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/yakuake-24.05.2.tar.xz",
-    "hash": "sha256-okfFmLGgPj5g3BnnGIWgKGk9W+HSH7nHzzLeFvC29y0="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/yakuake-24.08.0.tar.xz",
+    "hash": "sha256-9hVhGaS+i30Hp6yb8kJ+TW2GICJafgshxd3vceRizm0="
   },
   "zanshin": {
-    "version": "24.05.2",
-    "url": "mirror://kde/stable/release-service/24.05.2/src/zanshin-24.05.2.tar.xz",
-    "hash": "sha256-l6JerayGUSLdADLLPBsoLak1+g1nk5FQZILRdSMrWWA="
+    "version": "24.08.0",
+    "url": "mirror://kde/stable/release-service/24.08.0/src/zanshin-24.08.0.tar.xz",
+    "hash": "sha256-mi3GYJ1Okzpj6usIr0B1LMFKjsZXmn/g3V2YgRjJSLc="
   }
 }
\ No newline at end of file
diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
index 2a983782a417..b32e79295f6d 100644
--- a/pkgs/kde/lib/mk-kde-derivation.nix
+++ b/pkgs/kde/lib/mk-kde-derivation.nix
@@ -46,11 +46,14 @@ self: {
         fullName = "W3C Software Notice and Document License (2015-05-13)";
       };
 
+      "LGPL" = lib.licenses.lgpl2Plus;
+
       # Technically not exact
       "bzip2-1.0.6" = lib.licenses.bsdOriginal;
 
       # FIXME: typo lol
       "ICS" = lib.licenses.isc;
+      "BSD-3-clause" = lib.licenses.bsd3;
 
       # These are only relevant to Qt commercial users
       "Qt-Commercial-exception-1.0" = null;
diff --git a/pkgs/kde/misc/kdevelop-pg-qt/default.nix b/pkgs/kde/misc/kdevelop-pg-qt/default.nix
new file mode 100644
index 000000000000..cca569099b8f
--- /dev/null
+++ b/pkgs/kde/misc/kdevelop-pg-qt/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  mkKdeDerivation,
+  fetchurl,
+  bison,
+  flex,
+}:
+mkKdeDerivation rec {
+  pname = "kdevelop-pg-qt";
+  version = "2.3.0";
+
+  # Breaks with split -dev
+  outputs = ["out"];
+
+  src = fetchurl {
+    url = "mirror://kde/stable/kdevelop-pg-qt/${version}/src/kdevelop-pg-qt-${version}.tar.xz";
+    hash = "sha256-PT7zyzlelnDmDDmepthlzHluAOUsNV7tlD++yn2nEg0=";
+  };
+
+  extraNativeBuildInputs = [ bison flex ];
+
+  meta.license = with lib.licenses; [
+    bsd3
+    gpl2Plus
+    gpl3Plus
+    lgpl2Only
+    lgpl2Plus
+    mit
+  ];
+}
diff --git a/pkgs/kde/misc/kweathercore/default.nix b/pkgs/kde/misc/kweathercore/default.nix
deleted file mode 100644
index 31dbf598dcfd..000000000000
--- a/pkgs/kde/misc/kweathercore/default.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{
-  lib,
-  mkKdeDerivation,
-  fetchurl,
-  qtpositioning,
-}:
-mkKdeDerivation rec {
-  pname = "kweathercore";
-  version = "0.8.0";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/kweathercore/${version}/kweathercore-${version}.tar.xz";
-    hash = "sha256-m8rBPa+YcF4vDVsGshoahpSWIHj84b9iDbvDZIc6Dv4=";
-  };
-
-  extraBuildInputs = [qtpositioning];
-
-  meta.license = with lib.licenses; [cc-by-40 cc0 lgpl2Plus];
-}
