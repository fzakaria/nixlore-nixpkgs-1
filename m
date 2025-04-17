From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] kdePackages: Gear 24.12 -> 25.04
Date: Thu, 17 Apr 2025 11:38:40 +0000
Message-ID: <399446.patch.3a6c5166becd@nixpkgs.nixlore.dev>
In-Reply-To: <399446@nixpkgs.nixlore.dev>
References: <399446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399446/commits/3a6c5166becdd06700a2da6b515a24e1560fbedc
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/akonadi-search/default.nix      |    2 +-
 pkgs/kde/gear/angelfish/default.nix           |    2 +-
 pkgs/kde/gear/blinken/default.nix             |    4 +-
 pkgs/kde/gear/default.nix                     |    2 +-
 pkgs/kde/gear/falkon/default.nix              |    5 -
 pkgs/kde/gear/falkon/qt-6.9.patch             |   25 -
 pkgs/kde/gear/kalarm/default.nix              |   12 +-
 pkgs/kde/gear/kcalc/default.nix               |    2 +
 pkgs/kde/gear/kdeconnect-kde/default.nix      |    8 -
 .../kdenetwork-filesharing/samba-hint.patch   |   15 +-
 pkgs/kde/gear/kdenlive/default.nix            |   25 +-
 pkgs/kde/gear/kdepim-addons/default.nix       |    4 +-
 pkgs/kde/gear/keysmith/default.nix            |    4 +
 .../optional-runtime-dependencies.patch       |   13 +
 pkgs/kde/gear/klettres/default.nix            |    4 +-
 pkgs/kde/gear/kpimtextedit/default.nix        |   10 -
 pkgs/kde/gear/krdc/default.nix                |   10 +-
 pkgs/kde/gear/kross-interpreters/default.nix  |   11 -
 pkgs/kde/gear/libktorrent/default.nix         |   15 -
 pkgs/kde/gear/mailcommon/default.nix          |    8 +-
 pkgs/kde/gear/marble/default.nix              |   14 -
 pkgs/kde/gear/qrca/default.nix                |   11 +
 pkgs/kde/generated/sources/gear.json          | 1509 ++++++++---------
 23 files changed, 831 insertions(+), 884 deletions(-)
 delete mode 100644 pkgs/kde/gear/falkon/qt-6.9.patch
 create mode 100644 pkgs/kde/gear/keysmith/optional-runtime-dependencies.patch
 delete mode 100644 pkgs/kde/gear/kross-interpreters/default.nix
 create mode 100644 pkgs/kde/gear/qrca/default.nix

diff --git a/pkgs/kde/gear/akonadi-search/default.nix b/pkgs/kde/gear/akonadi-search/default.nix
index 999d3f2b084d..08ef95aadafe 100644
--- a/pkgs/kde/gear/akonadi-search/default.nix
+++ b/pkgs/kde/gear/akonadi-search/default.nix
@@ -18,7 +18,7 @@ mkKdeDerivation rec {
     name = "${pname}-${version}";
     src = sources.${pname};
     sourceRoot = "${pname}-${version}/${cargoRoot}";
-    hash = "sha256-fx8q7b0KGEevn0DlMAGgAvQMXqZmBF8aINDwpaGyq7I=";
+    hash = "sha256-hdm4LfQcs4TTfBLzlZYJ0uzqfLxMXuYQExLGJg81W2U=";
   };
 
   extraNativeBuildInputs = [
diff --git a/pkgs/kde/gear/angelfish/default.nix b/pkgs/kde/gear/angelfish/default.nix
index a5ba3104eb3e..9436f1bb07ef 100644
--- a/pkgs/kde/gear/angelfish/default.nix
+++ b/pkgs/kde/gear/angelfish/default.nix
@@ -17,7 +17,7 @@ mkKdeDerivation rec {
     # include version in the name so we invalidate the FOD
     name = "${pname}-${version}";
     src = sources.${pname};
-    hash = "sha256-5TMHytHLIjdzY6O1+V9do/JCfxFfBkYD+bd+FNLlrMk=";
+    hash = "sha256-FgzmWw8FZb+DNSf2n6H14Rq07+x1LzG9hX4hFetuqDw=";
   };
 
   extraNativeBuildInputs = [
diff --git a/pkgs/kde/gear/blinken/default.nix b/pkgs/kde/gear/blinken/default.nix
index 5027eeada8ca..885384e3f71b 100644
--- a/pkgs/kde/gear/blinken/default.nix
+++ b/pkgs/kde/gear/blinken/default.nix
@@ -1,14 +1,14 @@
 {
   mkKdeDerivation,
+  qtmultimedia,
   qtsvg,
-  phonon,
 }:
 mkKdeDerivation {
   pname = "blinken";
 
   extraBuildInputs = [
+    qtmultimedia
     qtsvg
-    phonon
   ];
   meta.mainProgram = "blinken";
 }
diff --git a/pkgs/kde/gear/default.nix b/pkgs/kde/gear/default.nix
index 1ab627559e03..d049e0d35398 100644
--- a/pkgs/kde/gear/default.nix
+++ b/pkgs/kde/gear/default.nix
@@ -172,7 +172,6 @@
   krecorder = callPackage ./krecorder { };
   kreversi = callPackage ./kreversi { };
   krfb = callPackage ./krfb { };
-  kross-interpreters = callPackage ./kross-interpreters { };
   kruler = callPackage ./kruler { };
   ksanecore = callPackage ./ksanecore { };
   kshisen = callPackage ./kshisen { };
@@ -237,6 +236,7 @@
   plasmatube = callPackage ./plasmatube { };
   poxml = callPackage ./poxml { };
   qmlkonsole = callPackage ./qmlkonsole { };
+  qrca = callPackage ./qrca { };
   rocs = callPackage ./rocs { };
   signon-kwallet-extension = callPackage ./signon-kwallet-extension { };
   skanlite = callPackage ./skanlite { };
diff --git a/pkgs/kde/gear/falkon/default.nix b/pkgs/kde/gear/falkon/default.nix
index e06fc7f6d6f7..daa26d9ce5e7 100644
--- a/pkgs/kde/gear/falkon/default.nix
+++ b/pkgs/kde/gear/falkon/default.nix
@@ -9,11 +9,6 @@
 mkKdeDerivation {
   pname = "falkon";
 
-  # Fix build with PySide 6.9
-  # Submitted upstream: https://invent.kde.org/network/falkon/-/merge_requests/128
-  # FIXME: remove when merged
-  patches = [ ./qt-6.9.patch ];
-
   extraNativeBuildInputs = [
     qttools
     qtwebchannel
diff --git a/pkgs/kde/gear/falkon/qt-6.9.patch b/pkgs/kde/gear/falkon/qt-6.9.patch
deleted file mode 100644
index daa2138b0126..000000000000
--- a/pkgs/kde/gear/falkon/qt-6.9.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-diff --git a/src/plugins/PyFalkon/typesystem_pyfalkon.xml b/src/plugins/PyFalkon/typesystem_pyfalkon.xml
-index 45f23c49e..31eff876b 100644
---- a/src/plugins/PyFalkon/typesystem_pyfalkon.xml
-+++ b/src/plugins/PyFalkon/typesystem_pyfalkon.xml
-@@ -265,7 +265,7 @@
-     QList&lt;QByteArray&gt; version = QByteArray(Qz::VERSION).split('.');
-     PyObject *pyFalkonVersion = PyTuple_New(3);
-     for (int i = 0; i &lt; 3; ++i)
--        PyTuple_SET_ITEM(pyFalkonVersion, i, PyLong_FromLong(version[i].toInt()));
-+        PyTuple_SetItem(pyFalkonVersion, i, PyLong_FromLong(version[i].toInt()));
-     PyModule_AddObject(module, "__version_info__", pyFalkonVersion);
-     PyModule_AddStringConstant(module, "__version__", Qz::VERSION);
-     </inject-code>
-@@ -273,9 +273,9 @@
-     <template name="return_for_QFileDialog">
-     %RETURN_TYPE retval_ = %CPPSELF.%FUNCTION_NAME(%1, %2, %3, %4, %5, &amp;%6, %7);
-     %PYARG_0 = PyTuple_New(2);
--    PyTuple_SET_ITEM(%PYARG_0, 0, %CONVERTTOPYTHON[%RETURN_TYPE](retval_));
-+    PyTuple_SetItem(%PYARG_0, 0, %CONVERTTOPYTHON[%RETURN_TYPE](retval_));
-     auto ARG6_PTR = &amp;%6;
--    PyTuple_SET_ITEM(%PYARG_0, 1, %CONVERTTOPYTHON[%ARG6_TYPE](ARG6_PTR));
-+    PyTuple_SetItem(%PYARG_0, 1, %CONVERTTOPYTHON[%ARG6_TYPE](ARG6_PTR));
-     </template>
- 
-     <suppress-warning text="Unable to translate type &quot;std::function&lt;QPoint (QSize)&gt;&quot;:*"/>
diff --git a/pkgs/kde/gear/kalarm/default.nix b/pkgs/kde/gear/kalarm/default.nix
index 0a1dc3524417..f20edc090438 100644
--- a/pkgs/kde/gear/kalarm/default.nix
+++ b/pkgs/kde/gear/kalarm/default.nix
@@ -1,13 +1,15 @@
 {
   mkKdeDerivation,
-  libcanberra,
-  libvlc,
+  pkg-config,
+  mpv,
 }:
 mkKdeDerivation {
   pname = "kalarm";
 
-  extraBuildInputs = [
-    libcanberra
-    libvlc
+  extraCmakeFlags = [
+    "-DENABLE_LIBVLC=0"
   ];
+
+  extraNativeBuildInputs = [ pkg-config ];
+  extraBuildInputs = [ mpv ];
 }
diff --git a/pkgs/kde/gear/kcalc/default.nix b/pkgs/kde/gear/kcalc/default.nix
index 645ececef858..1f3d749039cc 100644
--- a/pkgs/kde/gear/kcalc/default.nix
+++ b/pkgs/kde/gear/kcalc/default.nix
@@ -2,6 +2,7 @@
   mkKdeDerivation,
   qt5compat,
   gmp,
+  libmpc,
   mpfr,
   kdoctools,
 }:
@@ -11,6 +12,7 @@ mkKdeDerivation {
   extraBuildInputs = [
     qt5compat
     gmp
+    libmpc
     mpfr
     kdoctools
   ];
diff --git a/pkgs/kde/gear/kdeconnect-kde/default.nix b/pkgs/kde/gear/kdeconnect-kde/default.nix
index 1d8fa7476c5a..d81c487e452f 100644
--- a/pkgs/kde/gear/kdeconnect-kde/default.nix
+++ b/pkgs/kde/gear/kdeconnect-kde/default.nix
@@ -10,7 +10,6 @@
   wayland,
   wayland-protocols,
   libfakekey,
-  fetchpatch,
 }:
 mkKdeDerivation {
   pname = "kdeconnect-kde";
@@ -19,13 +18,6 @@ mkKdeDerivation {
     (replaceVars ./hardcode-sshfs-path.patch {
       sshfs = lib.getExe sshfs;
     })
-
-    # Fix build with Qt 6.9
-    # FIXME: remove in next update
-    (fetchpatch {
-      url = "https://invent.kde.org/network/kdeconnect-kde/-/commit/120a089ed8a45176289b8f1addf044817b13aa7b.patch";
-      hash = "sha256-ifos4wMFimhtksqMhhHPfHrEV5+PSXLdapgqGwQj/Hc=";
-    })
   ];
 
   # Hardcoded as a QString, which is UTF-16 so Nix can't pick it up automatically
diff --git a/pkgs/kde/gear/kdenetwork-filesharing/samba-hint.patch b/pkgs/kde/gear/kdenetwork-filesharing/samba-hint.patch
index e340fafb2040..a6778bc19008 100644
--- a/pkgs/kde/gear/kdenetwork-filesharing/samba-hint.patch
+++ b/pkgs/kde/gear/kdenetwork-filesharing/samba-hint.patch
@@ -1,12 +1,13 @@
+diff --git a/samba/filepropertiesplugin/qml/MissingSambaPage.qml b/samba/filepropertiesplugin/qml/MissingSambaPage.qml
+index 4419b25..f16e70b 100644
 --- a/samba/filepropertiesplugin/qml/MissingSambaPage.qml
 +++ b/samba/filepropertiesplugin/qml/MissingSambaPage.qml
-@@ -16,7 +16,7 @@ Item {
- 
+@@ -17,7 +17,7 @@ Item {
          icon.name: "dialog-error"
  
--        text: xi18nc("@info", "The <application>Samba</application> file sharing service must be installed before folders can be shared.")
--        explanation: i18n("Because this distro does not include PackageKit, we cannot show you a nice \"Install it\" button, and you will have to use your package manager to install the <command>samba</command> server package manually.")
-+        text: xi18nc("@info", "File sharing service unavailable")
+         text: xi18nc("@info", "File sharing service unavailable")
+-        explanation: i18n("Please ensure the Samba service is enabled and running.\nIf you haven't disabled it manually, consider reporting a bug to your distribution.")
 +        explanation: i18n("Please enable the `services.samba.enable` and `services.samba.usershares.enable` options in your NixOS configuration.")
-     }
- }
+ 
+         helpfulAction: Kirigami.Action {
+             icon.name: "mail-message-new"
diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
index 7746320e4d7b..eaddc66b65f2 100644
--- a/pkgs/kde/gear/kdenlive/default.nix
+++ b/pkgs/kde/gear/kdenlive/default.nix
@@ -1,17 +1,19 @@
 {
   mkKdeDerivation,
   replaceVars,
+  mediainfo,
+  mlt,
+  glaxnimate,
+  ffmpeg-full,
+  pkg-config,
+  shared-mime-info,
   qtsvg,
   qtmultimedia,
   qtnetworkauth,
   qqc2-desktop-style,
-  ffmpeg-full,
-  mediainfo,
-  mlt,
-  shared-mime-info,
   libv4l,
+  open-timeline-io,
   frei0r,
-  glaxnimate,
 }:
 mkKdeDerivation {
   pname = "kdenlive";
@@ -23,7 +25,14 @@ mkKdeDerivation {
     })
   ];
 
-  extraNativeBuildInputs = [ shared-mime-info ];
+  extraCmakeFlags = [
+    "-DFETCH_OTIO=0"
+  ];
+
+  extraNativeBuildInputs = [
+    pkg-config
+    shared-mime-info
+  ];
 
   extraBuildInputs = [
     qtsvg
@@ -32,8 +41,10 @@ mkKdeDerivation {
 
     qqc2-desktop-style
 
-    mlt
+    ffmpeg-full
     libv4l
+    mlt
+    open-timeline-io
   ];
 
   qtWrapperArgs = [
diff --git a/pkgs/kde/gear/kdepim-addons/default.nix b/pkgs/kde/gear/kdepim-addons/default.nix
index 0a32d7d8fb56..e6d8bb48a81f 100644
--- a/pkgs/kde/gear/kdepim-addons/default.nix
+++ b/pkgs/kde/gear/kdepim-addons/default.nix
@@ -1,6 +1,7 @@
 {
   mkKdeDerivation,
   sources,
+  pkg-config,
   rustPlatform,
   cargo,
   rustc,
@@ -20,10 +21,11 @@ mkKdeDerivation rec {
     name = "${pname}-${version}";
     src = sources.${pname};
     sourceRoot = "${pname}-${version}/${cargoRoot}";
-    hash = "sha256-v1TJ8xu4zXXig+ESYT0ZL6l1gOTbqyVA1P/6T/YnW0k=";
+    hash = "sha256-66FqoD3JoPbtg6zc32uaPYaTo4zHxywiN8wPI2jtcjc=";
   };
 
   extraNativeBuildInputs = [
+    pkg-config
     rustPlatform.cargoSetupHook
     cargo
     rustc
diff --git a/pkgs/kde/gear/keysmith/default.nix b/pkgs/kde/gear/keysmith/default.nix
index e01b7a61e266..d73c66fdd6f3 100644
--- a/pkgs/kde/gear/keysmith/default.nix
+++ b/pkgs/kde/gear/keysmith/default.nix
@@ -7,6 +7,10 @@
 mkKdeDerivation {
   pname = "keysmith";
 
+  patches = [
+    ./optional-runtime-dependencies.patch
+  ];
+
   extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [
     qtsvg
diff --git a/pkgs/kde/gear/keysmith/optional-runtime-dependencies.patch b/pkgs/kde/gear/keysmith/optional-runtime-dependencies.patch
new file mode 100644
index 000000000000..45f16de0b02c
--- /dev/null
+++ b/pkgs/kde/gear/keysmith/optional-runtime-dependencies.patch
@@ -0,0 +1,13 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 55ce9e0..86af3e0 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -47,7 +47,7 @@ find_package(KF6CoreAddons ${KF_MIN_VERSION} REQUIRED)
+ find_package(KF6I18n ${KF_MIN_VERSION} REQUIRED)
+ find_package(KF6Config ${KF_MIN_VERSION} REQUIRED)
+ 
+-ecm_find_qmlmodule(org.kde.prison.scanner REQUIRED)
++ecm_find_qmlmodule(org.kde.prison.scanner)
+ 
+ ecm_set_disabled_deprecation_versions(QT 6.0.0
+     KF 6.12.0
diff --git a/pkgs/kde/gear/klettres/default.nix b/pkgs/kde/gear/klettres/default.nix
index 9cced73f2fb9..70dd2dbcec72 100644
--- a/pkgs/kde/gear/klettres/default.nix
+++ b/pkgs/kde/gear/klettres/default.nix
@@ -1,14 +1,14 @@
 {
   mkKdeDerivation,
+  qtmultimedia,
   qtsvg,
-  phonon,
 }:
 mkKdeDerivation {
   pname = "klettres";
 
   extraBuildInputs = [
+    qtmultimedia
     qtsvg
-    phonon
   ];
   meta.mainProgram = "klettres";
 }
diff --git a/pkgs/kde/gear/kpimtextedit/default.nix b/pkgs/kde/gear/kpimtextedit/default.nix
index 7fa6e75cbc6b..f24c126f4669 100644
--- a/pkgs/kde/gear/kpimtextedit/default.nix
+++ b/pkgs/kde/gear/kpimtextedit/default.nix
@@ -1,19 +1,9 @@
 {
   mkKdeDerivation,
   qt5compat,
-  fetchpatch,
 }:
 mkKdeDerivation {
   pname = "kpimtextedit";
 
-  # Fix build with Qt 6.9
-  # FIXME: remove in 25.04
-  patches = [
-    (fetchpatch {
-      url = "https://invent.kde.org/pim/kpimtextedit/-/commit/2c36ea1bdd1dcb60cd042a10668d64447484615d.patch";
-      hash = "sha256-Uo8yl5v9tpjXRF1AtlCGnFhprOEug9WCdmfyb+DHSUQ=";
-    })
-  ];
-
   extraBuildInputs = [ qt5compat ];
 }
diff --git a/pkgs/kde/gear/krdc/default.nix b/pkgs/kde/gear/krdc/default.nix
index ca6864e87903..d0f1c442603e 100644
--- a/pkgs/kde/gear/krdc/default.nix
+++ b/pkgs/kde/gear/krdc/default.nix
@@ -1,5 +1,4 @@
 {
-  lib,
   mkKdeDerivation,
   pkg-config,
   shared-mime-info,
@@ -7,17 +6,11 @@
   libssh,
   libvncserver,
   freerdp,
+  fuse3,
 }:
 mkKdeDerivation {
   pname = "krdc";
 
-  # freerdp3 is not yet supported by 24.12 version of krdc
-  # can be dropped with 25.04 kdePackages release, as that will default to freerdp3
-  # backporting freerdp3 support is non-trivial
-  cmakeFlags = [
-    (lib.cmakeBool "WITH_RDP" false)
-  ];
-
   extraNativeBuildInputs = [
     pkg-config
     shared-mime-info
@@ -28,6 +21,7 @@ mkKdeDerivation {
     libssh
     libvncserver
     freerdp
+    fuse3
   ];
 
   meta.mainProgram = "krdc";
diff --git a/pkgs/kde/gear/kross-interpreters/default.nix b/pkgs/kde/gear/kross-interpreters/default.nix
deleted file mode 100644
index 186c4bc67ccf..000000000000
--- a/pkgs/kde/gear/kross-interpreters/default.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{
-  mkKdeDerivation,
-  extra-cmake-modules,
-}:
-mkKdeDerivation {
-  pname = "kross-interpreters";
-
-  extraBuildInputs = [ extra-cmake-modules ];
-  # FIXME(qt5)
-  meta.broken = true;
-}
diff --git a/pkgs/kde/gear/libktorrent/default.nix b/pkgs/kde/gear/libktorrent/default.nix
index 8f28992fc39b..c802f01111f9 100644
--- a/pkgs/kde/gear/libktorrent/default.nix
+++ b/pkgs/kde/gear/libktorrent/default.nix
@@ -5,25 +5,10 @@
   boost,
   gmp,
   libgcrypt,
-  fetchpatch,
 }:
 mkKdeDerivation {
   pname = "libktorrent";
 
-  # Backport patches to fix build with Qt 6.9
-  # FIXME: remove in 25.04
-  patches = [
-    (fetchpatch {
-      url = "https://invent.kde.org/network/libktorrent/-/commit/4bcf7eb1e0cb781286eae33751acd8e827080ec5.patch";
-      includes = [ "src/utp/connection.cpp" ];
-      hash = "sha256-gj5jLViuzttfzCrx/izmajJiH3vE9TkfsXS+1r/qGNc=";
-    })
-    (fetchpatch {
-      url = "https://invent.kde.org/network/libktorrent/-/commit/4f73038c74b5d72b2f7f1377c7bf037f111e965d.patch";
-      hash = "sha256-dQeZLmnagxBOUR2hnxF65jIRSAntTrEggxdUf3NNzDE=";
-    })
-  ];
-
   extraNativeBuildInputs = [ doxygen ];
   extraBuildInputs = [ qt5compat ];
   extraPropagatedBuildInputs = [
diff --git a/pkgs/kde/gear/mailcommon/default.nix b/pkgs/kde/gear/mailcommon/default.nix
index ecfef67b544e..0bcd92007bb4 100644
--- a/pkgs/kde/gear/mailcommon/default.nix
+++ b/pkgs/kde/gear/mailcommon/default.nix
@@ -1,17 +1,17 @@
 {
   mkKdeDerivation,
-  qtwebengine,
+  qtmultimedia,
   qttools,
+  qtwebengine,
   libxslt,
-  phonon,
 }:
 mkKdeDerivation {
   pname = "mailcommon";
 
   extraNativeBuildInputs = [ libxslt ];
   extraBuildInputs = [
-    qtwebengine
+    qtmultimedia
     qttools
-    phonon
+    qtwebengine
   ];
 }
diff --git a/pkgs/kde/gear/marble/default.nix b/pkgs/kde/gear/marble/default.nix
index 699a663b280a..9c3723815d51 100644
--- a/pkgs/kde/gear/marble/default.nix
+++ b/pkgs/kde/gear/marble/default.nix
@@ -17,24 +17,10 @@
   gpsd,
   protobuf,
   shapelib,
-  fetchpatch,
 }:
 mkKdeDerivation {
   pname = "marble";
 
-  # Fix build with Qt 6.9
-  # FIXME: remove in 25.04
-  patches = [
-    (fetchpatch {
-      url = "https://invent.kde.org/education/marble/-/commit/8d21b43f569adcd3bb76d3f9d921f2aaddb2c303.patch";
-      hash = "sha256-UdY/4yxRMHcLb76A3elOLIEH+4v+AgVeUbUKzdavXHA=";
-    })
-    (fetchpatch {
-      url = "https://invent.kde.org/education/marble/-/commit/a14a3a911f5a8f152783a97410267a6fd98cce48.patch";
-      hash = "sha256-WY28+Ea7DQ3qkNed25EtCtAKlM3Y/57gyM/DHQqdfCc=";
-    })
-  ];
-
   extraNativeBuildInputs = [
     perl
     pkg-config
diff --git a/pkgs/kde/gear/qrca/default.nix b/pkgs/kde/gear/qrca/default.nix
new file mode 100644
index 000000000000..4cf0386c553e
--- /dev/null
+++ b/pkgs/kde/gear/qrca/default.nix
@@ -0,0 +1,11 @@
+{
+  mkKdeDerivation,
+  pkg-config,
+  qtmultimedia,
+}:
+mkKdeDerivation {
+  pname = "qrca";
+
+  extraNativeBuildInputs = [ pkg-config ];
+  extraBuildInputs = [ qtmultimedia ];
+}
diff --git a/pkgs/kde/generated/sources/gear.json b/pkgs/kde/generated/sources/gear.json
index 9c35c5bdb36a..b32e398aa8dd 100644
--- a/pkgs/kde/generated/sources/gear.json
+++ b/pkgs/kde/generated/sources/gear.json
@@ -1,1257 +1,1252 @@
 {
   "accessibility-inspector": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/accessibility-inspector-24.12.3.tar.xz",
-    "hash": "sha256-a5ELMYtI3dnufMuUDWFm9iQMlmh8gXJwfzoyXFQz9sU="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/accessibility-inspector-25.04.0.tar.xz",
+    "hash": "sha256-Osk2I4udjuRw2+DqhjoVZh7MNL3UOR7Jf08UzjDxG/U="
   },
   "akonadi": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/akonadi-24.12.3.tar.xz",
-    "hash": "sha256-4eTegFDleOZdcbAnnRCuTQkGulpbAjn4jQFFYCsMF8g="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/akonadi-25.04.0.tar.xz",
+    "hash": "sha256-gDTf0vaU7Qf/idF7Qsz08WJthErTNqg9gfA/swVWZ54="
   },
   "akonadi-calendar": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/akonadi-calendar-24.12.3.tar.xz",
-    "hash": "sha256-KGWPC/hflgGRB8C05ect/xSutrI2xDYkn6vxi5T0nf4="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/akonadi-calendar-25.04.0.tar.xz",
+    "hash": "sha256-6LEMa+/aqBV+dpdGjDvKN/hFrIdXYgj3sl28JRgjJW8="
   },
   "akonadi-calendar-tools": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/akonadi-calendar-tools-24.12.3.tar.xz",
-    "hash": "sha256-5bNLkNakx7bjANkEqoF4Z+6n7L+uXI7saSNo0jBoVwM="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/akonadi-calendar-tools-25.04.0.tar.xz",
+    "hash": "sha256-vTg5fNxqhNyRR/2NSz4LMIM4k/ERWsbOtsBpWYZkNow="
   },
   "akonadi-contacts": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/akonadi-contacts-24.12.3.tar.xz",
-    "hash": "sha256-Jy7uT4CxjX02seXXStY8nNNHe0Goq8tNrzEq6cT1vf4="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/akonadi-contacts-25.04.0.tar.xz",
+    "hash": "sha256-WfQXxE6EMI99BSe/WsIwVT5wbDNn+rf5TV9qJbBQ4Yg="
   },
   "akonadi-import-wizard": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/akonadi-import-wizard-24.12.3.tar.xz",
-    "hash": "sha256-7klYrJPDfuKd3r02/2C/EhLMt95iUzhxKN0q2jLy8yw="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/akonadi-import-wizard-25.04.0.tar.xz",
+    "hash": "sha256-6x90ZFAiKO7S1LmmgUhXGeZmsSFQluxCC4qS39wOvsY="
   },
   "akonadi-mime": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/akonadi-mime-24.12.3.tar.xz",
-    "hash": "sha256-uN6OrsAxsrnxnRV5fzsQYQaxaAUof6TtYK5m0M7/YqE="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/akonadi-mime-25.04.0.tar.xz",
+    "hash": "sha256-mtTvleVpjXqTbgn4nYr5Ko8pPaszK+sK7wgFtzjAhtM="
   },
   "akonadi-search": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/akonadi-search-24.12.3.tar.xz",
-    "hash": "sha256-gP8jDvfdN8VKDpVt7VEbdWdPx85R0K34Fsrm46qE0Jo="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/akonadi-search-25.04.0.tar.xz",
+    "hash": "sha256-2BvcOEowI0OWSSIOpt23wzdQW/17HBdLeWUzMq9G/TQ="
   },
   "akonadiconsole": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/akonadiconsole-24.12.3.tar.xz",
-    "hash": "sha256-/XhTn0pn1R0Mqfi6m8q8smkMIrWA/wQcdMrVWa8uj3U="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/akonadiconsole-25.04.0.tar.xz",
+    "hash": "sha256-Wl9ySX+Nh6al1+xVSqtDS+axvV6tAeBYW7AFSQLlC68="
   },
   "akregator": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/akregator-24.12.3.tar.xz",
-    "hash": "sha256-GwslvuLk1TjrfhydCg2oxiA29yRWRZ8JChR0T7cer0Q="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/akregator-25.04.0.tar.xz",
+    "hash": "sha256-NN/iGr1eaW4JupqiMJ3gTm1u2HM/Alfpnvrvwvz2EaY="
   },
   "alligator": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/alligator-24.12.3.tar.xz",
-    "hash": "sha256-azaFNhZSdPItyo0H8pjChza8Rrz3h37QFdAc+/fnVYU="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/alligator-25.04.0.tar.xz",
+    "hash": "sha256-//1Eo5in6zTUYdw8yTyVoO+p6wtXoXjzbiasQefCocs="
   },
   "analitza": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/analitza-24.12.3.tar.xz",
-    "hash": "sha256-jBajOOsSMiViQHeLhnqkaczGUBEtmmjzU2TCZ5uT2yQ="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/analitza-25.04.0.tar.xz",
+    "hash": "sha256-ZzkO7FQ41pOQ8tG6WJYEy4p4F/hryTGswk8CmrLbPyw="
   },
   "angelfish": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/angelfish-24.12.3.tar.xz",
-    "hash": "sha256-4IKrcrhLfV0ym0+oHoUlAfNGB8biRI44kN6RIBDo7S0="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/angelfish-25.04.0.tar.xz",
+    "hash": "sha256-G81FOSBEoPocy88aS7qFnbD9F9qWInVy1Z17KwKX5CE="
   },
   "arianna": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/arianna-24.12.3.tar.xz",
-    "hash": "sha256-SU/z1L+5x7judjRLdCPEzPfaP5rb+KiZrtRuVzpe+CY="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/arianna-25.04.0.tar.xz",
+    "hash": "sha256-zbpWRh8f1d3weUPgIWsSsQRR3Ycjp8CGZINf/i9K8bo="
   },
   "ark": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/ark-24.12.3.tar.xz",
-    "hash": "sha256-TrHUOHj1UWm/snpl5vDX9gk6adVtkF/f8kkThlP+Sr8="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/ark-25.04.0.tar.xz",
+    "hash": "sha256-B6/KvAvPM7bdadbvSlUd+JpFAr5nfTtQeK27qA2I1bc="
   },
   "artikulate": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/artikulate-24.12.3.tar.xz",
-    "hash": "sha256-qmMkpOOoXqyoXhZ+ohOXb90i5Ycc9ASC/T/CY5pww5g="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/artikulate-25.04.0.tar.xz",
+    "hash": "sha256-BlecrtsvUXFm1v6H6osPl8H26ZKJqvnF3+oBw4ZIdmg="
   },
   "audex": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/audex-24.12.3.tar.xz",
-    "hash": "sha256-Iz/lLt915GF3V0kkLkeMMmqjouSg0wfwqwdcbLKcZWM="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/audex-25.04.0.tar.xz",
+    "hash": "sha256-k+uS5fcuxlTLKyKS8OER/d6cPL3D+P/49Gab5FVo94c="
   },
   "audiocd-kio": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/audiocd-kio-24.12.3.tar.xz",
-    "hash": "sha256-9hT2Hr7nKOlKZ6bO1TIL+wHgPF9t3m47vV0lCCXqSXU="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/audiocd-kio-25.04.0.tar.xz",
+    "hash": "sha256-cSdT7IOSJ2jkJXxQRADP21WBc767OcWUcNp1t3HB1rc="
   },
   "audiotube": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/audiotube-24.12.3.tar.xz",
-    "hash": "sha256-Z+sduTnBIFTlvCK8H/+tAeAny0d1Ng7/m4ANb/8qF74="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/audiotube-25.04.0.tar.xz",
+    "hash": "sha256-4obKYQbwXMQE4WiSru959XBDRiQbEmqlljRZJjgt81g="
   },
   "baloo-widgets": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/baloo-widgets-24.12.3.tar.xz",
-    "hash": "sha256-nWN1NJB5XHFRLitmIbSHtHJsHPs5Uu7p9z51qTDkz4c="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/baloo-widgets-25.04.0.tar.xz",
+    "hash": "sha256-o9wY3dYFnIihE9oJpUcqk88I8R3Qw1jD07apgSfEXEU="
   },
   "blinken": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/blinken-24.12.3.tar.xz",
-    "hash": "sha256-eqFmkfkyinH+9DiIyojl799CuvH/aanpd6nQ7tPsRz4="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/blinken-25.04.0.tar.xz",
+    "hash": "sha256-f54djMxJIOSZ1GMr6IunGT9Q2Nt0N5328LmjBWG0oOM="
   },
   "bomber": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/bomber-24.12.3.tar.xz",
-    "hash": "sha256-0EqBMaJX2W49k1dXmQbu+XM4fIcZ+C5sWg2yiFrllA4="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/bomber-25.04.0.tar.xz",
+    "hash": "sha256-HmOSKjIEIO3soitoaLSp/aVIMy9EF3TlUC6thqt5jOg="
   },
   "bovo": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/bovo-24.12.3.tar.xz",
-    "hash": "sha256-lbQixwDbU9B5hc5gRK0tCuo4j5Wmoui9xnnSz9WVxLs="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/bovo-25.04.0.tar.xz",
+    "hash": "sha256-peUux/RaGKprjUF2Sq5aq7/JDpBAw1YYUkfDd0dLveU="
   },
   "calendarsupport": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/calendarsupport-24.12.3.tar.xz",
-    "hash": "sha256-0WEj6U/O2XRUqUYESYte3poU+SFDNNMWpM55m39m0Ks="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/calendarsupport-25.04.0.tar.xz",
+    "hash": "sha256-+XgMuYtG3DGxUSqMBm5gtlCdF0fCr+wBzMu+LeaTBQI="
   },
   "calindori": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/calindori-24.12.3.tar.xz",
-    "hash": "sha256-5OR45Ud82An6z+k7WSqLoB91Cevhh7+97rVzQGR7VvY="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/calindori-25.04.0.tar.xz",
+    "hash": "sha256-GHz7J6tVezyyk+g7nWUBWY5JLpvj0MyJ6USy7RIPLyQ="
   },
   "calligra": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/calligra-24.12.3.tar.xz",
-    "hash": "sha256-F/QBVg/Ejf1oVZX6TOGHNhkDrRqtaN5LYe4GgFptqnI="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/calligra-25.04.0.tar.xz",
+    "hash": "sha256-W/d8bG3H6JGzucu4rxDDOGo9TLegoTv3VoAkwwA5yR8="
   },
   "cantor": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/cantor-24.12.3.tar.xz",
-    "hash": "sha256-KK6AooG9snf4qAf+3a2+y40/eXtrW4BOG/Nx8ypygkU="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/cantor-25.04.0.tar.xz",
+    "hash": "sha256-mPlmYfIK1Mkfpf5kvA7L7wPYWWm2SFHGYNLTaWgsPwA="
   },
   "cervisia": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/cervisia-24.12.3.tar.xz",
-    "hash": "sha256-lZWEtKO4P6vAEmJyifUkTLcOdFgvMTPZX3t9csaJriU="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/cervisia-25.04.0.tar.xz",
+    "hash": "sha256-H+KlDqEL6OohiqGrXWEtUZsQu7UbTcH/oGqtQbpFMgk="
   },
   "colord-kde": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/colord-kde-24.12.3.tar.xz",
-    "hash": "sha256-URfAdRbgyk21BUR8TayPM9847MY5vZaiQEiaWxAz9lk="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/colord-kde-25.04.0.tar.xz",
+    "hash": "sha256-rFbO6E6QM8RsKGcds8p79BvPOAAA9QJXjBZI58oJWFw="
   },
   "dolphin": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/dolphin-24.12.3.tar.xz",
-    "hash": "sha256-C877XG6t3bhnkk6QUtVDHFt8mKpAIsP6LKFtW2UVsPA="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/dolphin-25.04.0.tar.xz",
+    "hash": "sha256-iZfsBO8SryJkff72exXqjxME964HbHuP1TGEpVoBKhg="
   },
   "dolphin-plugins": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/dolphin-plugins-24.12.3.tar.xz",
-    "hash": "sha256-6kfW5s5badsD5ZKSmPXBHk1jCXDXakVVAinVfrBFBPA="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/dolphin-plugins-25.04.0.tar.xz",
+    "hash": "sha256-/xq+kEtfBRftcLsXr6mHvYQWKXtEulmIEBnE/58vTZs="
   },
   "dragon": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/dragon-24.12.3.tar.xz",
-    "hash": "sha256-+GVo+C2dyF2lkA9IMnJgY27XP6X/gMiQZl0hqMnBS4Q="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/dragon-25.04.0.tar.xz",
+    "hash": "sha256-0h9RHLswV3FJRKqytM2knIqm81NLTqcb7H55kE0Mkx4="
   },
   "elisa": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/elisa-24.12.3.tar.xz",
-    "hash": "sha256-XRmrPbQcshM6xRmPaG20noKyIo6Ao9b0JeBPJEWI/8M="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/elisa-25.04.0.tar.xz",
+    "hash": "sha256-lkmRkDcPeOB7OtIdlNkk0CHdF8S/WYsh0BvwKip0lq8="
   },
   "eventviews": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/eventviews-24.12.3.tar.xz",
-    "hash": "sha256-DGcOoqZpBBJwwgka/cL0bcyZyIL7paLwN7zNp/FBw+I="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/eventviews-25.04.0.tar.xz",
+    "hash": "sha256-rskuFiW4wJJOp91bf1lE5fAMy3Ymk+H54GH8WLhOz5o="
   },
   "falkon": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/falkon-24.12.3.tar.xz",
-    "hash": "sha256-jZ2Wegr3GQEYirT8UBE3pOt2Av/lIioyQKOP+pJDuVE="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/falkon-25.04.0.tar.xz",
+    "hash": "sha256-qtAQ1mQifd/h/AhLtvs2au11I0DgDA833fo6oyNi6Ew="
   },
   "ffmpegthumbs": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/ffmpegthumbs-24.12.3.tar.xz",
-    "hash": "sha256-LSLyNC84y0wJwXppH/68+aCbICWlAfReaIuVIxnBDek="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/ffmpegthumbs-25.04.0.tar.xz",
+    "hash": "sha256-b+Q2NyjT1LUrXRLTmrEpWdY+CLZ7rTwcA01Y+7pU/XM="
   },
   "filelight": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/filelight-24.12.3.tar.xz",
-    "hash": "sha256-7DpDRbuYz8C75fH6+cAh81UhVe4z8ugmI65iN0axh+k="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/filelight-25.04.0.tar.xz",
+    "hash": "sha256-/s9BI6B0GjcCaeP5i3I/bQq1CkFAtJh5EDhWw30qysk="
   },
   "francis": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/francis-24.12.3.tar.xz",
-    "hash": "sha256-nMVYR3Bp0Xx8gw0eDvE+to9Z6SMV8vUHxrpBz0KTmaU="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/francis-25.04.0.tar.xz",
+    "hash": "sha256-zFQm8q+iJofpPzvV6Lq7x/kTsIu8Ovlsfs5+NNgYFtY="
   },
   "ghostwriter": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/ghostwriter-24.12.3.tar.xz",
-    "hash": "sha256-LshXgvCJnX376TM+M0cLvfxLHFUHAzAbj6NeR5yIPaA="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/ghostwriter-25.04.0.tar.xz",
+    "hash": "sha256-hurVJ6oB1KMc6DsoJCQq8gXsG7hL0l2Z+FYRLU37pm8="
   },
   "granatier": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/granatier-24.12.3.tar.xz",
-    "hash": "sha256-zPMHrxhFYZZ/YNiZkG2Yx0D7/TAaNP8x3OShgA0/sPY="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/granatier-25.04.0.tar.xz",
+    "hash": "sha256-bxt7wH7dEBb7XvstqxFyXbJnZpVCeCnSu8BN/lAiEs0="
   },
   "grantlee-editor": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/grantlee-editor-24.12.3.tar.xz",
-    "hash": "sha256-kuTb41YXXfs/MWnJhybmIAmIbPgQRCRjvawpqlUs+C8="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/grantlee-editor-25.04.0.tar.xz",
+    "hash": "sha256-k3bDLOHCV2Uz/rLdu+9SqDTXWAFGxZ/A1R+DRsBJsqc="
   },
   "grantleetheme": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/grantleetheme-24.12.3.tar.xz",
-    "hash": "sha256-1lAkIcRyguq0jJsXAjzpPaA0ZgtthKD4r15CxdRz4TY="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/grantleetheme-25.04.0.tar.xz",
+    "hash": "sha256-mz8O/UYDlgOWINgLB3V6UMCgGfPZa7SGDa7XJMNbLXA="
   },
   "gwenview": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/gwenview-24.12.3.tar.xz",
-    "hash": "sha256-y0WQuBEOiGqkq7pV0emEQCOubOv2Qn+hKqNCzBMRBGY="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/gwenview-25.04.0.tar.xz",
+    "hash": "sha256-q2x1RgqVxe49zK7FR47Wr8nuCbShnwH443+hdT8pqzw="
   },
   "incidenceeditor": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/incidenceeditor-24.12.3.tar.xz",
-    "hash": "sha256-kMhzLUG/8nAp/mpYbTEGJdtJPspJWpc+FmGdKliPEH8="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/incidenceeditor-25.04.0.tar.xz",
+    "hash": "sha256-FoXNgP+AYu0RRyFpwO+M91JPuyENlytlZn4rMDtq44E="
   },
   "isoimagewriter": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/isoimagewriter-24.12.3.tar.xz",
-    "hash": "sha256-/+SfJXdOhdTrDVsHTO1tr1KSMUDXkAiG4iGQUNlR4qI="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/isoimagewriter-25.04.0.tar.xz",
+    "hash": "sha256-vyypKnlLNARhxAEIpRp3afZ3Q+E7BuZsJbGyrHFOwJM="
   },
   "itinerary": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/itinerary-24.12.3.tar.xz",
-    "hash": "sha256-JBWqe2pdD7qR/Vyz5/28rzyNHKNHwha8ZMzSig64uU4="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/itinerary-25.04.0.tar.xz",
+    "hash": "sha256-N3VcqvLlWoQfcpIsnOSTLhrTRrr8HpzKE20RH21nk+g="
   },
   "juk": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/juk-24.12.3.tar.xz",
-    "hash": "sha256-P78WYjR3abJzu+77r+pL8XDbF7/C6deSAwpGR+/7QXs="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/juk-25.04.0.tar.xz",
+    "hash": "sha256-N2IkFMdl99SERmBzJPcVEe/M6JJSJOh/cOntX+CfkVU="
   },
   "k3b": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/k3b-24.12.3.tar.xz",
-    "hash": "sha256-NDn/VGQmpC/LGQDkjQveVuCwPYU5Bg1YK7csA1lVqH4="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/k3b-25.04.0.tar.xz",
+    "hash": "sha256-/yBy2M8BpApNG7xS3F1w7vyry1OPHvBr3MscUpF9LpM="
   },
   "kaccounts-integration": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kaccounts-integration-24.12.3.tar.xz",
-    "hash": "sha256-1oW5ezK0kmyBsrA1xNIeTUdJV/QsC+/2c9ulmtTz6k8="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kaccounts-integration-25.04.0.tar.xz",
+    "hash": "sha256-wyZGHTnJyMw2bEL0aj7jVO5+4d5Ci3qDXyIhpSUrYpk="
   },
   "kaccounts-providers": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kaccounts-providers-24.12.3.tar.xz",
-    "hash": "sha256-JN90vun1PhmD2KVonXOCK/NgNHbsapQlZLeIaveK3Mk="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kaccounts-providers-25.04.0.tar.xz",
+    "hash": "sha256-P7VLieJDybDALepk6783wfrgmcbnhirPFExvUxAs9lY="
   },
   "kaddressbook": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kaddressbook-24.12.3.tar.xz",
-    "hash": "sha256-+g5NdfLnv5wuNzVHAyq0O4qbawlGnclzWWZHa4dYhJA="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kaddressbook-25.04.0.tar.xz",
+    "hash": "sha256-0Href/km0Hevf3l+rfBPUfWXxzpvQ2pwkHxYy9bqJhU="
   },
   "kajongg": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kajongg-24.12.3.tar.xz",
-    "hash": "sha256-pFjAGueybgpeeyLwSs4WOSTvEixtzJ06BJWUPWn9dVM="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kajongg-25.04.0.tar.xz",
+    "hash": "sha256-59ebskJ+NZuglTXMZVl1L1JU6Dt2QtSxhMTY4/vfAF8="
   },
   "kalarm": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kalarm-24.12.3.tar.xz",
-    "hash": "sha256-ClrGUalfYyWVxmLVcGdmQ5lac6VfqHgQuo7zklWcvpE="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kalarm-25.04.0.tar.xz",
+    "hash": "sha256-v1Z1Qj8IAjXCIwn0SOTfttShuqqMYMv6Yya1WFFuPpI="
   },
   "kalgebra": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kalgebra-24.12.3.tar.xz",
-    "hash": "sha256-/6u4NiSxYUzxYR1O4UCdK8te7w8HFfXNajPCHeZfAS4="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kalgebra-25.04.0.tar.xz",
+    "hash": "sha256-mTvca8axbTrySod5QQ/EgY+SZgKUSUwlW2jmP0p8zcI="
   },
   "kalk": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kalk-24.12.3.tar.xz",
-    "hash": "sha256-MCehvXZ3tXH4ekALFEEwpSqPsebaRDNT5RSdX5Ncn3c="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kalk-25.04.0.tar.xz",
+    "hash": "sha256-IrFqMvokYUHqaCrkBQf9Pp0L3tKJOxLIcv4uMooKqu8="
   },
   "kalm": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kalm-24.12.3.tar.xz",
-    "hash": "sha256-w2VrfC69QomidD1xTLAMK9XzEylG20SaXqAKWlKPIes="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kalm-25.04.0.tar.xz",
+    "hash": "sha256-CL+WAa5Xlvo2Z9ScyumiW3U913wiPHFMZFImK9J8t9k="
   },
   "kalzium": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kalzium-24.12.3.tar.xz",
-    "hash": "sha256-yrqbTbWku3++CpqWd9P6Xt8P6xUP/8e18Ipvi4Gwq70="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kalzium-25.04.0.tar.xz",
+    "hash": "sha256-dlco2xT4NIY/o4k/cNA00qdrBqpMhs5V8Vv9VEN/1fA="
   },
   "kamera": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kamera-24.12.3.tar.xz",
-    "hash": "sha256-oMOn3RwleYAmviBaOduHvWOuACHJPDyK/om6KyEtbcs="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kamera-25.04.0.tar.xz",
+    "hash": "sha256-Qu9pyhUJBDZ4rsVT4U83EsdTQ5BX1Ti7qJQsNX2ciJA="
   },
   "kamoso": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kamoso-24.12.3.tar.xz",
-    "hash": "sha256-C6rVPMTr3faT1u1zyT4MflPldZbD4n7zCUDcFy6ICa8="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kamoso-25.04.0.tar.xz",
+    "hash": "sha256-cpIrsuTUKV2r25qLyWNfDdXQRkN8qOreDvksPKZwP+s="
   },
   "kanagram": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kanagram-24.12.3.tar.xz",
-    "hash": "sha256-mjHUnGhBJdUArJmG7UXqrvT4VD/bKOSpECKlAHoHiWg="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kanagram-25.04.0.tar.xz",
+    "hash": "sha256-TNGs8qEvTZm0tGbMEqMky1Jfjyb2P67CzZhYWYHq8tw="
   },
   "kapman": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kapman-24.12.3.tar.xz",
-    "hash": "sha256-m7JGohFL5PKOW7cZGyH5670rBAEEsK1KFj763MuL8hE="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kapman-25.04.0.tar.xz",
+    "hash": "sha256-CAQHc8cQ5dkiyhrB1Xv6pASiI8mvjoAKNF2nljXTjsE="
   },
   "kapptemplate": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kapptemplate-24.12.3.tar.xz",
-    "hash": "sha256-/2XpGS1FAAmltzwOkyRzKckdHEC0yn+tkFGT/zgCUA0="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kapptemplate-25.04.0.tar.xz",
+    "hash": "sha256-D/Hb+KMYkoOo+HgdloouqW2XNK045TEt7WAX+lUww8w="
   },
   "kasts": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kasts-24.12.3.tar.xz",
-    "hash": "sha256-RTUc410hiOcyVEzBS0jTWJ3+XlIGiEUC6WlfW97jdXA="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kasts-25.04.0.tar.xz",
+    "hash": "sha256-SeCYPPcNF+F3ElXAMh10YCxU4oz30U0xQyhtmiLImP4="
   },
   "kate": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kate-24.12.3.tar.xz",
-    "hash": "sha256-yJUv6HMEEbMBNEvMacTvzBHhRHwBuZoJFrY9WeXWNX8="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kate-25.04.0.tar.xz",
+    "hash": "sha256-9uDk2lakvwOR2INjvr4/hoHKA35uKeCVHDlifjKZJxI="
   },
   "katomic": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/katomic-24.12.3.tar.xz",
-    "hash": "sha256-maIMyVdqMTJd2s4kzkeLUrcgQp8vCCzy9TwMCc7U5JY="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/katomic-25.04.0.tar.xz",
+    "hash": "sha256-z+0oa/BhoC+3ac5Jc9og4nIYpXkWVw4f2LXT6IZFZjU="
   },
   "kbackup": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kbackup-24.12.3.tar.xz",
-    "hash": "sha256-0Jaa7WyAVJffcHJ1R3n47RHaXQ+XL8CsHYC6GHVIg20="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kbackup-25.04.0.tar.xz",
+    "hash": "sha256-WIffFKUgRtSeOAzJw//DtF9TDX1ntYfkUsoPPS+VY84="
   },
   "kblackbox": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kblackbox-24.12.3.tar.xz",
-    "hash": "sha256-VFYkL0xjr4osZz4yvhX++lTjtpGXWpr0cbFDm53RT+8="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kblackbox-25.04.0.tar.xz",
+    "hash": "sha256-nJYE11AcDWBCvbYY+zXt/b2PGQdud2wKiAyGoWNAQa4="
   },
   "kblocks": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kblocks-24.12.3.tar.xz",
-    "hash": "sha256-2MtGNegSv5qV6Ir4ihw8vJZH8I1m5NwByOIvhDnpV4c="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kblocks-25.04.0.tar.xz",
+    "hash": "sha256-DKR2HWFqNjfri1NtL/WBs7NZzbe2KchfbM+kHqe+UVk="
   },
   "kbounce": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kbounce-24.12.3.tar.xz",
-    "hash": "sha256-fbLuxG3okXcavHusLQ4qRBmthxp1WRd7dfGZ2JfF3lI="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kbounce-25.04.0.tar.xz",
+    "hash": "sha256-EkWBSdNgSNQ4esJ0o6gT0FHBRBXpt6xGTnYSEYnluc0="
   },
   "kbreakout": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kbreakout-24.12.3.tar.xz",
-    "hash": "sha256-HjlYEv+HL1eXsxjt8ZXhcrdY/yrShsfLnQejfhfg/ks="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kbreakout-25.04.0.tar.xz",
+    "hash": "sha256-IHHLed5Oxzefuw27/J/crqZB9Y/hVNFib+A4rs72CwM="
   },
   "kbruch": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kbruch-24.12.3.tar.xz",
-    "hash": "sha256-GEyVxFLF5hRqVMjJGGVWA4ciKsIZsw3A4QPdxwVylTw="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kbruch-25.04.0.tar.xz",
+    "hash": "sha256-YIh0xrcW5CAh74wM4g/LdTZZHq8gKC/rV3qd0nndhqs="
   },
   "kcachegrind": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kcachegrind-24.12.3.tar.xz",
-    "hash": "sha256-9dhkMdrzedaBu/6Pl/Z0PhOAnbN1ODHFgxHICbMZask="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kcachegrind-25.04.0.tar.xz",
+    "hash": "sha256-m1yKH5fo3Ymfho/sAjbivdVdPgBk8acRnZtUgfL1hnI="
   },
   "kcalc": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kcalc-24.12.3.tar.xz",
-    "hash": "sha256-u6O6ZlF37purKlX7MuBK5gQfXq8wXdaQFkm5uO81l1E="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kcalc-25.04.0.tar.xz",
+    "hash": "sha256-o0ZOoYVi9ZniC5rDBMRlh1aHhgnjf5hFpJ9T5/NueR4="
   },
   "kcalutils": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kcalutils-24.12.3.tar.xz",
-    "hash": "sha256-OJBWbzBH/j5BFpGt6WeFlXjORWi/6P+xUQ8E7fxobjI="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kcalutils-25.04.0.tar.xz",
+    "hash": "sha256-9JDrcXBJoXB32+UnLdk3JR2GmncZhiMjAXrLOYINOb0="
   },
   "kcharselect": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kcharselect-24.12.3.tar.xz",
-    "hash": "sha256-BPqP1qDiuS4J6cTsJvClu7/ypZdlOfOBp7WTDCHMG2Y="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kcharselect-25.04.0.tar.xz",
+    "hash": "sha256-TeU80JkpHgRs9HmHhojNJomn5/nuJ1UNmwNwMyPKtKQ="
   },
   "kclock": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kclock-24.12.3.tar.xz",
-    "hash": "sha256-Q9Mm3/0dDtm5760+dJlpDHRdSGeD4FUdtsw8CVLfFas="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kclock-25.04.0.tar.xz",
+    "hash": "sha256-JIlTBbFXbYDLZTRzU+sKEq8of5jvzEZZjx6QzYcafM0="
   },
   "kcolorchooser": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kcolorchooser-24.12.3.tar.xz",
-    "hash": "sha256-JqATwAFeJkwMKtbBOmY8+Yxom2wFY9Vr2ygnkNsEwik="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kcolorchooser-25.04.0.tar.xz",
+    "hash": "sha256-C6WVrXen1HlwsjCL8yGVmJ8G4Gx+nBBcQ2grJdE0kTU="
   },
   "kcron": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kcron-24.12.3.tar.xz",
-    "hash": "sha256-mq3RF89m5qkMQe/M4S6Kk8UTfTYcVRWe9ZmciP+n3sw="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kcron-25.04.0.tar.xz",
+    "hash": "sha256-VlxAmvF9p+I5ixx+DFABa9HMdPbCGIg3R1aTQy7cDJM="
   },
   "kde-dev-scripts": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kde-dev-scripts-24.12.3.tar.xz",
-    "hash": "sha256-mUL9hpXaEzIkMRiqCbTBJRPFIdpJT+fVVqOK96P/gYU="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kde-dev-scripts-25.04.0.tar.xz",
+    "hash": "sha256-pyZPucf5+ggWniPOb4l2UIMnwSsi8OWB8hu9Wr1IXZ0="
   },
   "kde-dev-utils": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kde-dev-utils-24.12.3.tar.xz",
-    "hash": "sha256-3rSi2ngf+eSPzmtviPiCIJk2joJhyA7WRbQRpFHyv6Y="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kde-dev-utils-25.04.0.tar.xz",
+    "hash": "sha256-ZM8quFcNmrkE4blRQZDwuvm85dohMsrvDAVlzn2mSNA="
   },
   "kde-inotify-survey": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kde-inotify-survey-24.12.3.tar.xz",
-    "hash": "sha256-a1cqGFFKIohRI4DM9eodu61ehdSl5NxwA9MrhDN9Rqg="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kde-inotify-survey-25.04.0.tar.xz",
+    "hash": "sha256-ub1Jpw90c+B/+p69gaZ0IZwKrG8LIeaAWquwHdwk3Pg="
   },
   "kdebugsettings": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kdebugsettings-24.12.3.tar.xz",
-    "hash": "sha256-PFZCssm22VM0701GK0uCHdDb0PW2SbvXUbvA5c4XeNE="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kdebugsettings-25.04.0.tar.xz",
+    "hash": "sha256-88OxI1bM5liCRRdd0gjFnM5Vxa0us0aMfcs+QopyDzg="
   },
   "kdeconnect-kde": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kdeconnect-kde-24.12.3.tar.xz",
-    "hash": "sha256-SNDrkIU5oh824XhMLngqTcockEAv4kpjHtKv9Drrqxc="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kdeconnect-kde-25.04.0.tar.xz",
+    "hash": "sha256-FEpl7XQd03vsTjBwPJOfSbi+zbUQdb1XAtet7ekdXKg="
   },
   "kdeedu-data": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kdeedu-data-24.12.3.tar.xz",
-    "hash": "sha256-KWHVj32A44ur5yS7ciU2nRYZxU0os70F2NzTM76dZm8="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kdeedu-data-25.04.0.tar.xz",
+    "hash": "sha256-adEYhhECnNCqpLVKurPRi35Br/TfPJPxDzhmVzx+pyk="
   },
   "kdegraphics-mobipocket": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kdegraphics-mobipocket-24.12.3.tar.xz",
-    "hash": "sha256-OI5H+GCVcpEiiG0uA+tKf2NtmHrbiyvzCawrffAz7a0="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kdegraphics-mobipocket-25.04.0.tar.xz",
+    "hash": "sha256-vM/Wnj2/B5ox4G0/9a6dsfxu8AUlFjrxYubMEG8OkHk="
   },
   "kdegraphics-thumbnailers": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kdegraphics-thumbnailers-24.12.3.tar.xz",
-    "hash": "sha256-9RX2Skn5y4MlzOmGL+QEzt6fFoEws2GfTR7LS+NzIsc="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kdegraphics-thumbnailers-25.04.0.tar.xz",
+    "hash": "sha256-8szI+tGeU3AZiQ88Fg6f1abwn5NWZbUxsrJ/YKMU2+c="
   },
   "kdenetwork-filesharing": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kdenetwork-filesharing-24.12.3.tar.xz",
-    "hash": "sha256-m8flutuXUzqOTadkFjGJac9+2oPAiAP+YMxJAfy2Auw="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kdenetwork-filesharing-25.04.0.tar.xz",
+    "hash": "sha256-j5Hr2zZnff64UijdHQ5RmJrOPpDbtqUaGrC4Do2GuZk="
   },
   "kdenlive": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kdenlive-24.12.3.tar.xz",
-    "hash": "sha256-RJx+U9lQH0NLlV8ijcsp88tCZCxBsFPdjkzTC4hhhD4="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kdenlive-25.04.0.tar.xz",
+    "hash": "sha256-PwfiPl5YRBrNAridlpszlAmU2dGoqABrFeYetXWr1Rk="
   },
   "kdepim-addons": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kdepim-addons-24.12.3.tar.xz",
-    "hash": "sha256-CrSC5XJdAscCumWjpBx+53Sx5iHO24RzTYqPvqQfl9k="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kdepim-addons-25.04.0.tar.xz",
+    "hash": "sha256-odxwbLoeg2h7gEVUvDQdtninHYBUA2SuE9D2xC8HNuE="
   },
   "kdepim-runtime": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kdepim-runtime-24.12.3.tar.xz",
-    "hash": "sha256-ogdTe8XwUFe7b9sKRF/SgdaCk3DJh+UKpttn+1HkiSw="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kdepim-runtime-25.04.0.tar.xz",
+    "hash": "sha256-kvh1mx8dPMXGaBtRp3B514rBAOHdkWXOZBZ11hmkKpI="
   },
   "kdesdk-kio": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kdesdk-kio-24.12.3.tar.xz",
-    "hash": "sha256-Kv6mDEp6JEBW+uImmLwyCCBWTfg52wJ1oIHA+uBq5vQ="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kdesdk-kio-25.04.0.tar.xz",
+    "hash": "sha256-jCIDHIcKgrv0+63WtiLZKny8qhwZF+aXWlCp2RFbfx0="
   },
   "kdesdk-thumbnailers": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kdesdk-thumbnailers-24.12.3.tar.xz",
-    "hash": "sha256-SbkglWDzQeDKWTjUAzto/4m245jVJTPwPqkmQjr6d3U="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kdesdk-thumbnailers-25.04.0.tar.xz",
+    "hash": "sha256-8W2iNz5wPIi1frMJT+H+vahdXVo9ei5f3lD9Z0dJ3ng="
   },
   "kdev-php": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kdev-php-24.12.3.tar.xz",
-    "hash": "sha256-d5dFBHMrH0fOh+2umxcKvUTcleq7PT95F6flUZYab4g="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kdev-php-25.04.0.tar.xz",
+    "hash": "sha256-dZuUJJMnnOPv2PXaWC1fI9YZ6d12UKMpQQRAJY2gYyE="
   },
   "kdev-python": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kdev-python-24.12.3.tar.xz",
-    "hash": "sha256-beyZMd/bpaZQ61jLXGrNza54cDXm8i6+yAC54MucRuc="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kdev-python-25.04.0.tar.xz",
+    "hash": "sha256-f2KDAmhvn1FgfTkmeWS2+Z3Wvrf2oluXzxNNwxbiwfY="
   },
   "kdevelop": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kdevelop-24.12.3.tar.xz",
-    "hash": "sha256-zSt3a2V+x+yi9ytnBK9k+LQ+ti+zkneSOAIMmHEWqrI="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kdevelop-25.04.0.tar.xz",
+    "hash": "sha256-S+NV1tJCaluK6jX8X/wCLgs5TlWNIlojIVgbDVRSc20="
   },
   "kdf": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kdf-24.12.3.tar.xz",
-    "hash": "sha256-209NfioHZbpvvd3BduqAHrsbllPzEp7KoSI+8O8S+6k="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kdf-25.04.0.tar.xz",
+    "hash": "sha256-XAxJ/i1ffKCfBacO3GdgGd0Zla23ILDy1RZsZ3oBJTA="
   },
   "kdialog": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kdialog-24.12.3.tar.xz",
-    "hash": "sha256-QN5JGmg/u1lrjy+JJNvL6umnoTLeqp0MMCF/0UIRBEU="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kdialog-25.04.0.tar.xz",
+    "hash": "sha256-Vj2zg82cIMOHw0uSB1X1LhRoT4vKKh997s92weDg1jk="
   },
   "kdiamond": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kdiamond-24.12.3.tar.xz",
-    "hash": "sha256-sQ6BEKHRIsOH/2eAMPsfXlJ/7YtgMXBmPyO9kNWVXtI="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kdiamond-25.04.0.tar.xz",
+    "hash": "sha256-BDKO7pUAsChcef8Q+1GHFLotmmstLpqZH1/XyVx7Tqg="
   },
   "keditbookmarks": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/keditbookmarks-24.12.3.tar.xz",
-    "hash": "sha256-HQiGNOkce5AYqtwIqGvrz2fhkqUUqTi2qByhp+TBy4I="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/keditbookmarks-25.04.0.tar.xz",
+    "hash": "sha256-AHuiPlIakssc6VJpjbCuLFg6lNQo7Q/qSvSeYKSKM90="
   },
   "keysmith": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/keysmith-24.12.3.tar.xz",
-    "hash": "sha256-JRbllhHm8iCf+MrjTtrL654dzLFsO1r+ppySZMCWE8U="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/keysmith-25.04.0.tar.xz",
+    "hash": "sha256-AgHx35avF6+lqfC6P9Ll9YG154nmNPKYdQcfBmFlby4="
   },
   "kfind": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kfind-24.12.3.tar.xz",
-    "hash": "sha256-7VScB9HpHfr1NbfbwoqHYb/avut7gCuUl6LhPCgrBCs="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kfind-25.04.0.tar.xz",
+    "hash": "sha256-1T48om8FCDIAHNpvmogDJx4eVJabDTHfqKkk0a9UvQU="
   },
   "kfourinline": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kfourinline-24.12.3.tar.xz",
-    "hash": "sha256-U69V3/CYJBacteeU8izf3fDSF6LvRoTQhZ8JdoYptS8="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kfourinline-25.04.0.tar.xz",
+    "hash": "sha256-FJ6ipgr1JKt3nJdmK+wNVG7gARYzmlf5IrbBtZVsjRU="
   },
   "kgeography": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kgeography-24.12.3.tar.xz",
-    "hash": "sha256-2nNa0j3ogMwP+uUHlXrk7Dc19edjrSaU+LiM20POhzs="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kgeography-25.04.0.tar.xz",
+    "hash": "sha256-qLuk5NH3wVQXwLJQKI+fvlyNqbSRm+WOM1Z63GSS0bA="
   },
   "kget": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kget-24.12.3.tar.xz",
-    "hash": "sha256-ALdEmWSbmWpoOxs6Q0zp9FcE2tNHDPhgAyYX9KRz+fg="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kget-25.04.0.tar.xz",
+    "hash": "sha256-VgoFTZqt9POaWMbaowlPSzK7bzq+b/htG9Qhtb+vMMo="
   },
   "kgoldrunner": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kgoldrunner-24.12.3.tar.xz",
-    "hash": "sha256-SVbLAo7zgfu+V+6IuA70rVqfAAN/bw6SARjwrtJA2XI="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kgoldrunner-25.04.0.tar.xz",
+    "hash": "sha256-W87KVVbGyGAFEsqImzmdSlZwaDePXwsHza69l6ZIvx4="
   },
   "kgpg": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kgpg-24.12.3.tar.xz",
-    "hash": "sha256-a8At/SvkQtSa/w+BcD/HrdUSLQVoCoULgOYxe75AR4E="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kgpg-25.04.0.tar.xz",
+    "hash": "sha256-GgVZTU6LzyrTkfSMRvJTZbGajptuLCvMHTqI/SlI6QY="
   },
   "kgraphviewer": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kgraphviewer-24.12.3.tar.xz",
-    "hash": "sha256-IfmDMBkCgX9cnHgFqrN7Ns50oOBeNrA1bQc5MAgGoPY="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kgraphviewer-25.04.0.tar.xz",
+    "hash": "sha256-Sf8nZdMUR9nLPWnuphcdeXWCPAHc8cdatboj6Qx7ngY="
   },
   "khangman": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/khangman-24.12.3.tar.xz",
-    "hash": "sha256-gPvaCp8R5yWgDtLoh0UL17BgS8uK84/ON8RHLc+6OFc="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/khangman-25.04.0.tar.xz",
+    "hash": "sha256-7xtk1n+C2oBj2fM84wVB8eqvzE32RGBbd9dm7C6HarI="
   },
   "khealthcertificate": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/khealthcertificate-24.12.3.tar.xz",
-    "hash": "sha256-hpQxyrXXjB5ISYP5LSR6KJzHcPKqzQ2S8nKiCSIExTE="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/khealthcertificate-25.04.0.tar.xz",
+    "hash": "sha256-ANWJ1m7mbDZ2X8NsN+CyxRGYNgl9phIhyFm/20j+D3U="
   },
   "khelpcenter": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/khelpcenter-24.12.3.tar.xz",
-    "hash": "sha256-/c4fVHdkIcneSRbZENG9eCL+m+8nJ/3rq27QpX4fuG0="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/khelpcenter-25.04.0.tar.xz",
+    "hash": "sha256-2Xo7I87cOStelcK1f1A1VvZ97WQ4KmJNzODaH5XDIg8="
   },
   "kidentitymanagement": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kidentitymanagement-24.12.3.tar.xz",
-    "hash": "sha256-UBvLMhsfQbuhTRQITDonCPSoRmatYuqymddzC9GBQH8="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kidentitymanagement-25.04.0.tar.xz",
+    "hash": "sha256-5r0CY1z0df3z3+pAvA9c4RCcw7wx1k4NWEQXdRBoiwk="
   },
   "kig": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kig-24.12.3.tar.xz",
-    "hash": "sha256-8Q0FuxdZIkJn4bualgF726BQFV/gkBgRy88jgMqUk70="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kig-25.04.0.tar.xz",
+    "hash": "sha256-FTFeAzMYLz2VYTb/dhjvJ+wqWWxWrcJtFCai6Y2597M="
   },
   "kigo": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kigo-24.12.3.tar.xz",
-    "hash": "sha256-EfXpF2uu9shORiZiLIJpsd07gKsXaoPiDCwOzjfVk1s="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kigo-25.04.0.tar.xz",
+    "hash": "sha256-OHQneu01hrAbJYpsMX+0TCWVxeMKtSmhWHOqXH7WSb4="
   },
   "killbots": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/killbots-24.12.3.tar.xz",
-    "hash": "sha256-1K0zuOIRplOGu8qyrHiqM03zeIo5GjQBEX3QVyiCBrU="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/killbots-25.04.0.tar.xz",
+    "hash": "sha256-6jEbyBR5880WCie6HfONbCSr10crizrKfYEYz4UdMsA="
   },
   "kimagemapeditor": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kimagemapeditor-24.12.3.tar.xz",
-    "hash": "sha256-UKAVVVkpq6tW0X/PcK3V7PRdBuSvhv7EfgFP+KYg7rY="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kimagemapeditor-25.04.0.tar.xz",
+    "hash": "sha256-2tCr2aLayLHGGbeu4xsqBNIhJYiXRZqdkyMcKssa5A0="
   },
   "kimap": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kimap-24.12.3.tar.xz",
-    "hash": "sha256-dRoO2oWqfghNl+f4Pq2gLJD81MI/PplSO5+xpLrebz8="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kimap-25.04.0.tar.xz",
+    "hash": "sha256-fKBbqIlmpXI/Z+SNERZ+3HERP2F55R7T8RJoByeRao8="
   },
   "kio-admin": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kio-admin-24.12.3.tar.xz",
-    "hash": "sha256-crvtMfT/+tlCApl5buTIoHLdZu4wx5B/fKLMBTlaSBE="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kio-admin-25.04.0.tar.xz",
+    "hash": "sha256-ncSlOHVI7MKE8q7zUEnBuABZWenYkk8KvAahiFHXmhY="
   },
   "kio-extras": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kio-extras-24.12.3.tar.xz",
-    "hash": "sha256-xDdP426H57DrdFobuo9LBm9YuEE5+c17Qsq2cRv7bi8="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kio-extras-25.04.0.tar.xz",
+    "hash": "sha256-fIfcEH7TdfXf7XT/r4aiWZDBMeU5pHibeLpwdRsv76w="
   },
   "kio-gdrive": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kio-gdrive-24.12.3.tar.xz",
-    "hash": "sha256-dIEWx0a/TqohFKyP4dxMhbKF/wr44paCBqTZf7zrUSY="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kio-gdrive-25.04.0.tar.xz",
+    "hash": "sha256-9mR/fm517sddD/jpTmpJvZcmVfF2Di+iRhzyBgYuCyc="
   },
   "kio-zeroconf": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kio-zeroconf-24.12.3.tar.xz",
-    "hash": "sha256-jcaOs0kwD7z7REYkATFefd5/oJjviO8aT8KdV+6Tf+M="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kio-zeroconf-25.04.0.tar.xz",
+    "hash": "sha256-6EVUOprXRpFtXC+bA5jM6Bmz+to21WEDAjnxIJKsD0M="
   },
   "kirigami-gallery": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kirigami-gallery-24.12.3.tar.xz",
-    "hash": "sha256-ONcGpAzNSf5/5WlUAq5VsNylUpFdVBhnULAX9j3B3OQ="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kirigami-gallery-25.04.0.tar.xz",
+    "hash": "sha256-06vD2xMsbkGqg+4o7fkuBm4koLASMYBBCkQo8v0hpVU="
   },
   "kiriki": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kiriki-24.12.3.tar.xz",
-    "hash": "sha256-BPn5MUv7p+ZoaVKOqHjuynGLdHsDku4vcyzIg05Qf2Q="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kiriki-25.04.0.tar.xz",
+    "hash": "sha256-pr5Chj0zRBES576W7S6/lT4SzguEpbOwIFriyNezn64="
   },
   "kiten": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kiten-24.12.3.tar.xz",
-    "hash": "sha256-IU0krfsS7zmw4s+gr6WhLT10+OyOvsPn/aahAHyZ1yo="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kiten-25.04.0.tar.xz",
+    "hash": "sha256-ucefwSciHEQvIWfQDzQQMZKA54eyzCqqTC6TDXNRAHw="
   },
   "kitinerary": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kitinerary-24.12.3.tar.xz",
-    "hash": "sha256-2olZNPJ/mbp7RjpN+PNl+0sS8VRYwmbpEME+u47wB4Q="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kitinerary-25.04.0.tar.xz",
+    "hash": "sha256-jameNSR81CTb6u4DUZYVSQq58fCuWP0k97ReNYsjC74="
   },
   "kjournald": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kjournald-24.12.3.tar.xz",
-    "hash": "sha256-NmIp1qocfnaXXncLAfC2LZswWUQtYn4chxtAPmPsUT4="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kjournald-25.04.0.tar.xz",
+    "hash": "sha256-qqr9Y6LX/Y/WboqDfXGAlHnkpc4g1465rpYGqEU/R6c="
   },
   "kjumpingcube": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kjumpingcube-24.12.3.tar.xz",
-    "hash": "sha256-QkgVhmkOyhinYl88UfGnBthYfnUocmO8S5C8q/L6XwM="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kjumpingcube-25.04.0.tar.xz",
+    "hash": "sha256-nm++p4iPGSJADIj2qFCLtACc7HjAK6NpFHXNcfpaGhU="
   },
   "kldap": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kldap-24.12.3.tar.xz",
-    "hash": "sha256-dk1NvEgH3/acZbEfN5EV9cnUxAzZxkoK5/I6xe2ieCg="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kldap-25.04.0.tar.xz",
+    "hash": "sha256-5D251kfnQq1onYu/cSzM6nE9epLA2wACklHraj3SDz0="
   },
   "kleopatra": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kleopatra-24.12.3.tar.xz",
-    "hash": "sha256-Nm/MfuRa+pbsq1ZHZp2wpQCOYJz3wX9mQUatOqhH2EU="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kleopatra-25.04.0.tar.xz",
+    "hash": "sha256-vp+N4tMnCqsZTVmFvJiHW01+E2+EaSwP02dHkP2B/ko="
   },
   "klettres": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/klettres-24.12.3.tar.xz",
-    "hash": "sha256-muNsytn95mx8YRE9kuuPVGEX4bJZ7hjfuT2u690m9rQ="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/klettres-25.04.0.tar.xz",
+    "hash": "sha256-tQ+duBynqPWWYYal4NtjgRkMu8/GXVutE7x1Nt36nU0="
   },
   "klickety": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/klickety-24.12.3.tar.xz",
-    "hash": "sha256-6wLfL8kDDemYSdJM+hJdWyY+RbrL68gZuE0MbnP0hCY="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/klickety-25.04.0.tar.xz",
+    "hash": "sha256-pr+vOoPAKcbrkLs88OQPl9431D8/1DtOXOg+3pYeT2s="
   },
   "klines": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/klines-24.12.3.tar.xz",
-    "hash": "sha256-Ptc1lf/YdFe8/5CGOXkGOTkwfz8SyE63ZDg+v9QOi+g="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/klines-25.04.0.tar.xz",
+    "hash": "sha256-k+u2rNnjt38nKXvyg85AbuGKrcaUiY1OkcL638FvDXc="
   },
   "kmag": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kmag-24.12.3.tar.xz",
-    "hash": "sha256-f+iJvvi0ypxj+P7b+RKV1UNQf8OBKTRjsal1GgQKTBE="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kmag-25.04.0.tar.xz",
+    "hash": "sha256-hTq6LZjsDEbSNPz3LHF7jkTlKhwAg3JMkQAvKQLqxRQ="
   },
   "kmahjongg": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kmahjongg-24.12.3.tar.xz",
-    "hash": "sha256-ouZwDfvt1jhp6RU9S+3OdZkbxeiaKHUfZZWpdV4hWTs="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kmahjongg-25.04.0.tar.xz",
+    "hash": "sha256-IgtNd41CR2Ui+iw1vxkKW6CXB3o2R2FIGEwsHROxnTM="
   },
   "kmail": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kmail-24.12.3.tar.xz",
-    "hash": "sha256-IMqqT6vP4tLHOgOR+U28kbJlcHqzpvdd7xpzANl4cNc="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kmail-25.04.0.tar.xz",
+    "hash": "sha256-uVfkfYCoiRY0clchHMglBBdlOjQfJbVG+8rQhzlvWXU="
   },
   "kmail-account-wizard": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kmail-account-wizard-24.12.3.tar.xz",
-    "hash": "sha256-vQfit7whQi5cI1pOYZLEylycLOVmgDue2ySkmyYakww="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kmail-account-wizard-25.04.0.tar.xz",
+    "hash": "sha256-ecbfGEsdM2wOBvgQ3Gfi41A58bVM7nwWH9wp7Klea8Y="
   },
   "kmailtransport": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kmailtransport-24.12.3.tar.xz",
-    "hash": "sha256-0cxPg6QsrmGMRNIW39LLkviDW++8krG0HIoH8VUX8Eo="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kmailtransport-25.04.0.tar.xz",
+    "hash": "sha256-oVkPvGCdEh7kK/FR/HJ/icKAKzMqhdHghh/otG1IOIM="
   },
   "kmbox": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kmbox-24.12.3.tar.xz",
-    "hash": "sha256-/gykQQlKcdkWnkv2k2KvHe6dwuZ+CK2jJRxr0l3LlyA="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kmbox-25.04.0.tar.xz",
+    "hash": "sha256-pMx3aPHtcoM4k2UBqEyWwnPz2OWgR7KdNNqAvGCzFEU="
   },
   "kmime": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kmime-24.12.3.tar.xz",
-    "hash": "sha256-98s2xA2U/Up/mWIjwyPvgcQ6ueVXPYsa9azQ+ZfhIcw="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kmime-25.04.0.tar.xz",
+    "hash": "sha256-eo5Bdu8owRfVWTa3A7tUHsbAQQxS3o5AGCrqiWXiG6Q="
   },
   "kmines": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kmines-24.12.3.tar.xz",
-    "hash": "sha256-U3kTzCz+oWlP3RqvCHK7pxgqqPk0EkXeIKRFXgrPQZ0="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kmines-25.04.0.tar.xz",
+    "hash": "sha256-WHanFIFUZ+o91m1LhfRfrEV3aJtVHNqCUCy8cj0whGM="
   },
   "kmix": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kmix-24.12.3.tar.xz",
-    "hash": "sha256-6DS7ZTI0JVjUrP57HYkpQkFWXHrdyrnjjBSa0CVXDtg="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kmix-25.04.0.tar.xz",
+    "hash": "sha256-3XKbd0M558WpUCiqVbYpNAepDqwfVtaAXLzuX0CQuf8="
   },
   "kmousetool": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kmousetool-24.12.3.tar.xz",
-    "hash": "sha256-krU8UhZZFnYW6tnj/FE6+svfF9QcZXfenPutN+018io="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kmousetool-25.04.0.tar.xz",
+    "hash": "sha256-pJhx90gE9YKuFj/Ssb8fgjHAnVcc1O3ZTy8lEoJPjN8="
   },
   "kmouth": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kmouth-24.12.3.tar.xz",
-    "hash": "sha256-cDUfspsYMYitOOpk6tp5MXu67xr6wS5dAMHJWuZ0oro="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kmouth-25.04.0.tar.xz",
+    "hash": "sha256-PEukX/Cs9GQFW23KjintZ13FjcjnVfxF/fJfKWht7fQ="
   },
   "kmplot": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kmplot-24.12.3.tar.xz",
-    "hash": "sha256-64lgFAUmiXkCsS76hxL5H2T2PR9uF9X/KmcdnXJc1CE="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kmplot-25.04.0.tar.xz",
+    "hash": "sha256-WOp5dNxeVmuNn2lt3V0M6DS2mR4wTWUMFGfTg4mbf/s="
   },
   "knavalbattle": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/knavalbattle-24.12.3.tar.xz",
-    "hash": "sha256-d7yTHB+rUt6WCIGVo+QsXOg1GajqMo+rDyqJ3Yzyvqg="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/knavalbattle-25.04.0.tar.xz",
+    "hash": "sha256-IepNixZ372+k21wc2qOOAnadjS+IjbwqVbt8oYCtVTU="
   },
   "knetwalk": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/knetwalk-24.12.3.tar.xz",
-    "hash": "sha256-j2NFrZBj2GPa5eUuIH+5qnz30xM0ecn3yh/+0XOPo7Y="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/knetwalk-25.04.0.tar.xz",
+    "hash": "sha256-fVLLks9ux+Z/KLhkiFYuvSPbaVlneZWx2XzqdzozO7U="
   },
   "knights": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/knights-24.12.3.tar.xz",
-    "hash": "sha256-ueey2SRn3LHKaLO/ho7VpKW1dknUzjyFZVS4sytUKXk="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/knights-25.04.0.tar.xz",
+    "hash": "sha256-Hsi0FZsx9zkDyCZni+HD2ZydlSOcCHW5U5eutGNdOXs="
   },
   "koko": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/koko-24.12.3.tar.xz",
-    "hash": "sha256-KeOafdLvFj5awi5Jgw9m4pNnBC8S5yRxgyf79EmtfCc="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/koko-25.04.0.tar.xz",
+    "hash": "sha256-mzaGQMWmgvb2jMhef47boTmjS5i3WXbpUqel+TdT2KM="
   },
   "kolf": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kolf-24.12.3.tar.xz",
-    "hash": "sha256-5L3a8Zj3AMc+Lrvkdcisv71JX7uMsvL3ZSY+DlpWJW8="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kolf-25.04.0.tar.xz",
+    "hash": "sha256-9Qxb/OO9KenxZZBukkpAAQmtX+jAbEouMVQiSdAOeF0="
   },
   "kollision": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kollision-24.12.3.tar.xz",
-    "hash": "sha256-CnnqUQKepMVng5C/l1RUUS2zS7+OtH1Ww0CmDZDCdcY="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kollision-25.04.0.tar.xz",
+    "hash": "sha256-qpptrm2+hK6FoMztv5/jbXv5oq6ClPsWSKFFLugvCEI="
   },
   "kolourpaint": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kolourpaint-24.12.3.tar.xz",
-    "hash": "sha256-0Ql9iN+ffIEyW8vMpqLnQNPsh3vJ4Qeq++tsaQU/cME="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kolourpaint-25.04.0.tar.xz",
+    "hash": "sha256-D0EsPW+baSergq/AJ6Xqf7xNpmfvBo1Ty6fFmTGssGY="
   },
   "kompare": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kompare-24.12.3.tar.xz",
-    "hash": "sha256-JjNY25DGBpuUIrVldpsg2nC8eYk99c7qk/C3ikXa4C4="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kompare-25.04.0.tar.xz",
+    "hash": "sha256-bO3gAj1+jKVWkMswLxMFBkm1fbuqXqVBAFmsDKz4Eh4="
   },
   "kongress": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kongress-24.12.3.tar.xz",
-    "hash": "sha256-o+lfFsVXVrZEc1KTaFY8SsCV6qnkf1SeYt80HMpWUPg="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kongress-25.04.0.tar.xz",
+    "hash": "sha256-XDj4Vtm/gWOLdkErd3QKRxa2XyqHmPVs5Q5sA7XFVHA="
   },
   "konqueror": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/konqueror-24.12.3.tar.xz",
-    "hash": "sha256-LtKrrtzvj5j68iTCh1kz+MFNmdWmymM93s/MdVZ9brE="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/konqueror-25.04.0.tar.xz",
+    "hash": "sha256-y2LufTOlMdSER1VrD+qIo0YYuWnJT5XX8AnFxb2amkU="
   },
   "konquest": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/konquest-24.12.3.tar.xz",
-    "hash": "sha256-A8QIXa9pVK0e8LDgPczPCTF0IXQPqB29viKrUJA7uzQ="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/konquest-25.04.0.tar.xz",
+    "hash": "sha256-hqODiJ1vk6OG6dIgjp1lIdgKvbIrZcSRA7EZDMToRM8="
   },
   "konsole": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/konsole-24.12.3.tar.xz",
-    "hash": "sha256-/nwl4Nv5PC0qNpiPR5zTIC2MjFhlY5XOE+JIxZHBAkE="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/konsole-25.04.0.tar.xz",
+    "hash": "sha256-0ybbpXsXMx5QMO1rq96h0zh2vAEfnJ+qAp+WWuc6edE="
   },
   "kontact": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kontact-24.12.3.tar.xz",
-    "hash": "sha256-Dcc2gfVsl2+ooIS2wY6pACAwXwBY4h1nv0fPqOosiSk="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kontact-25.04.0.tar.xz",
+    "hash": "sha256-PrXDvqyWeqQkYHj6uTxFu6brmrg4NJ2Kh7bWYCZUCek="
   },
   "kontactinterface": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kontactinterface-24.12.3.tar.xz",
-    "hash": "sha256-JJn9DiGAd5Mjuw+ooHjrQwOiUNqrZ4KLQcN2G9rLRbU="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kontactinterface-25.04.0.tar.xz",
+    "hash": "sha256-/83ycrd7qe9z3IKVBMYNmYAROu2byIMCVsjewQ41HFQ="
   },
   "kontrast": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kontrast-24.12.3.tar.xz",
-    "hash": "sha256-zjhnnrwhD6kLHD8b8TTSsptaT0sxjkKoxWRvdeHxacE="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kontrast-25.04.0.tar.xz",
+    "hash": "sha256-bQRIuugrVRBWtiiBus+fsX6bPjuY+gAr4MkDA+bWMgw="
   },
   "konversation": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/konversation-24.12.3.tar.xz",
-    "hash": "sha256-O24Nawu/BViTeAoYAm7vaCzP/kTfJYDZIwiaCs7cIgw="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/konversation-25.04.0.tar.xz",
+    "hash": "sha256-ktHfx8uvqeHJ46QmrE6A4o30oVfgjwdvBlTDzm6YlNQ="
   },
   "kopeninghours": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kopeninghours-24.12.3.tar.xz",
-    "hash": "sha256-EEnPCMn3Cpn7upVCYcpealSucrZ7XqK6mBobZKcOQjI="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kopeninghours-25.04.0.tar.xz",
+    "hash": "sha256-shG83S04speVewaUx0+vV/qJvGpaphDdJFgoaa+koxo="
   },
   "korganizer": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/korganizer-24.12.3.tar.xz",
-    "hash": "sha256-GXERgSgzhicwn6hv3gjUptPEjAi+kMW43uBrMZ5i5RQ="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/korganizer-25.04.0.tar.xz",
+    "hash": "sha256-9aPpo9hqTWWT097libswJ06GNPEG5PgeH2GVXRuBjmM="
   },
   "kosmindoormap": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kosmindoormap-24.12.3.tar.xz",
-    "hash": "sha256-2TXEZzYEC6ABO7AsOqMOvT6UF/DxPKwON8JM9B3pdH0="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kosmindoormap-25.04.0.tar.xz",
+    "hash": "sha256-uFmU2vb3FikoF3SCXgmu4bAUgTqXQe2Ytwuv889Wq1A="
   },
   "kpat": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kpat-24.12.3.tar.xz",
-    "hash": "sha256-RAz4XZd9irtfgJKJE9fr37svx2Aqs9cNHMX+eVSBDRY="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kpat-25.04.0.tar.xz",
+    "hash": "sha256-YvU8wlVK/58FHGN6R7roucX9rVc0xAptVwPaq2yjVmk="
   },
   "kpimtextedit": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kpimtextedit-24.12.3.tar.xz",
-    "hash": "sha256-LzI51hK3YXgV+hdI+tzigRCBQEfbK6t8bsK3YLHuvC4="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kpimtextedit-25.04.0.tar.xz",
+    "hash": "sha256-O6o3lIifDJu8hixdcCHqfExZUo+fse5MBTYRMleD6ck="
   },
   "kpkpass": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kpkpass-24.12.3.tar.xz",
-    "hash": "sha256-zyLEWpQvJyPzCVQr8EmYlsJ9OBUhyvCyzJRlJGp9dKk="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kpkpass-25.04.0.tar.xz",
+    "hash": "sha256-Ob3hgx9wBVXImsBiFFELnx5Y8vXlg27BEZawf/H2IWo="
   },
   "kpmcore": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kpmcore-24.12.3.tar.xz",
-    "hash": "sha256-6sVxDvuVNrnenVq8X4G3q4Q6YGnFIjh5LLGieCRWrqc="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kpmcore-25.04.0.tar.xz",
+    "hash": "sha256-lGOa/RRpPv0/WPvuVmVUKyov7UDF77fOqGfsq0VmoRo="
   },
   "kpublictransport": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kpublictransport-24.12.3.tar.xz",
-    "hash": "sha256-dR/0nP2IRQ6Ve9XykgvwGzpFIBHf00HRitDQa7qq/+k="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kpublictransport-25.04.0.tar.xz",
+    "hash": "sha256-ITTlHclWvUPOZz6FfNYsFa2YOyymipyhpn3tLOLANfQ="
   },
   "kqtquickcharts": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kqtquickcharts-24.12.3.tar.xz",
-    "hash": "sha256-FjcvTR0H6rGk8HFGqd3QWGwovYwufc4AXoqkKAyg7ME="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kqtquickcharts-25.04.0.tar.xz",
+    "hash": "sha256-F8G6JOn5lmkXHwr/8n48bkLHZaQWsP2+mr94YRyCND0="
   },
   "krdc": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/krdc-24.12.3.tar.xz",
-    "hash": "sha256-S/6eAfsW2XhRy/IlY9X7EJl248Vh6LB5xJMgFhOVN2Q="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/krdc-25.04.0.tar.xz",
+    "hash": "sha256-yA0AjNQ3DNef+Yf+eS74oQ2l6ZSt24TohDQ6RtFLPfQ="
   },
   "krecorder": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/krecorder-24.12.3.tar.xz",
-    "hash": "sha256-mCnCYv57/pQqY3T78AyQ1aGD390vuSJXmBgId5EatLY="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/krecorder-25.04.0.tar.xz",
+    "hash": "sha256-b590HRotmpX2y7607VaDuqphJdwADbD6Rc+YwMaXYEo="
   },
   "kreversi": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kreversi-24.12.3.tar.xz",
-    "hash": "sha256-CksIRjHsYN7r/gSL6H4Rk1+Osrwx+RlChpZ5iBHMlZc="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kreversi-25.04.0.tar.xz",
+    "hash": "sha256-Xt52n5EiSDwNy3o+zUv8DWVB/Yg31uZI73Ycl1zMkAU="
   },
   "krfb": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/krfb-24.12.3.tar.xz",
-    "hash": "sha256-8Wq/cANQ2/viUdMhBKftc/j6oqQ5np6nVDF98OGXz8E="
-  },
-  "kross-interpreters": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kross-interpreters-24.12.3.tar.xz",
-    "hash": "sha256-0djS459WpKi3bREIqFz5BQAPRLBWoq9Sfss4erWso4g="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/krfb-25.04.0.tar.xz",
+    "hash": "sha256-tP1Tad58fxNd1BowTLhlpf0yckg2Sc85xQghv4z+B1E="
   },
   "kruler": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kruler-24.12.3.tar.xz",
-    "hash": "sha256-q5D/vCrs+E/y1WnW1T4r66lEdViyeF1hk/638z1p3cc="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kruler-25.04.0.tar.xz",
+    "hash": "sha256-eeSqtYqS/8uxOBK+lr3jBrYUD8gfc4/AR1eRHFOLhEM="
   },
   "ksanecore": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/ksanecore-24.12.3.tar.xz",
-    "hash": "sha256-k1fF49t1kkGxLr3EWGytShMmJ9I6FcvghE+JQ8Ma5Bk="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/ksanecore-25.04.0.tar.xz",
+    "hash": "sha256-4cYNbirPZpLKviH9cLRv0y2PWu72t2nC/691QB4MvKQ="
   },
   "kshisen": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kshisen-24.12.3.tar.xz",
-    "hash": "sha256-qrMMEf7OGzdrGiS+m85NsQLN0hNLRrPkCBPuFboNShA="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kshisen-25.04.0.tar.xz",
+    "hash": "sha256-X4NfRCBNV4hwD8SVXkuHufvnKJymRm88nOKj/DEHPIs="
   },
   "ksirk": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/ksirk-24.12.3.tar.xz",
-    "hash": "sha256-TZouiYyXuWQlrR5dESafTa1d/UVt5u92y4XKgkDcWaA="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/ksirk-25.04.0.tar.xz",
+    "hash": "sha256-ax3HBpl/pqwlFntQpsSdu/+bj0C6LKDifEwF+D+0KVg="
   },
   "ksmtp": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/ksmtp-24.12.3.tar.xz",
-    "hash": "sha256-YAAS0jGovcRKzrD87kbrSdKBpfpndabtJNnKhXkP2Ts="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/ksmtp-25.04.0.tar.xz",
+    "hash": "sha256-KEEOz5qGu7eYh1hT0W5yJ0uoWWL3pUAW6NaqD9yrTw0="
   },
   "ksnakeduel": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/ksnakeduel-24.12.3.tar.xz",
-    "hash": "sha256-HJmQQadNv2arD1+ZIH+y6c3KoMvWGvRffO+/h1uGUTg="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/ksnakeduel-25.04.0.tar.xz",
+    "hash": "sha256-IJe8cXmqLx7x+HD5VrcXO8efrgKEcOTNf4IcR7+B+Ww="
   },
   "kspaceduel": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kspaceduel-24.12.3.tar.xz",
-    "hash": "sha256-2OT+c1DJ3ZoWPOdKiAAN250qEuf825c00O3j84SmXs4="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kspaceduel-25.04.0.tar.xz",
+    "hash": "sha256-TFGx/fAJDAvHDSgZIlX5SeATvIeI3PNh+uQu75Q4HlI="
   },
   "ksquares": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/ksquares-24.12.3.tar.xz",
-    "hash": "sha256-9A3goqMFONbum/ET/j/nA9dZjj4ihyzC+ogknZZM7cs="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/ksquares-25.04.0.tar.xz",
+    "hash": "sha256-1gTCnWG0pgmfdTGHMBSsJbHoipApHQNjb7+OZMlgNlw="
   },
   "ksudoku": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/ksudoku-24.12.3.tar.xz",
-    "hash": "sha256-KvLmP7G05vbsSMXUUaA6jCAiGUUjme2ppKWddFdCJTQ="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/ksudoku-25.04.0.tar.xz",
+    "hash": "sha256-E0pBWCGio/fJmkclGqmIVFCB2mvXyyNWw1DQVLQpDFY="
   },
   "ksystemlog": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/ksystemlog-24.12.3.tar.xz",
-    "hash": "sha256-lbt6byC4EDnSGJ9y5iPCDtbzkVuWQTCk28ycWsMurv8="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/ksystemlog-25.04.0.tar.xz",
+    "hash": "sha256-Cwg3IRSMzoDBNDezrB0vaDdZum3KYLyaZRYQwd9z63Y="
   },
   "kteatime": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kteatime-24.12.3.tar.xz",
-    "hash": "sha256-eAHre/ugbsSfVXRXqXpTkPWX3EMo+RQRPdKjJoik/FQ="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kteatime-25.04.0.tar.xz",
+    "hash": "sha256-qH2OYM284+9SdC2Aanu1EVvOYN+w5EOf3mp3g43Dkdk="
   },
   "ktimer": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/ktimer-24.12.3.tar.xz",
-    "hash": "sha256-NfkK3UiEaUmnZwNMndiz0SCeuE8673VZYFgMDT4M/84="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/ktimer-25.04.0.tar.xz",
+    "hash": "sha256-zbsHzOEFZJQ/pvEjr3gqbCqELJu5jEo/jB8Nrn5wzak="
   },
   "ktnef": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/ktnef-24.12.3.tar.xz",
-    "hash": "sha256-wtLxtk4WZ74y5+XQUdmPT0HvZ8EHd3gr+eSkG1dFcC0="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/ktnef-25.04.0.tar.xz",
+    "hash": "sha256-A33YMrOOn8ejliiWZPTqGY8ykJJ+mlfyYPnN57VkSBQ="
   },
   "ktorrent": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/ktorrent-24.12.3.tar.xz",
-    "hash": "sha256-puuL6RXUiu1d10XTvsGg9EYvB4RIoTJC3JTQz7lPj5w="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/ktorrent-25.04.0.tar.xz",
+    "hash": "sha256-4CvGd7XY5yhe7P8F4sUR2W9svt4anQaXXhwnYzE5y1M="
   },
   "ktouch": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/ktouch-24.12.3.tar.xz",
-    "hash": "sha256-xZ7dcixCXg34bvzPDXn3iD2CxbqvBnMWUFH14TqqH+s="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/ktouch-25.04.0.tar.xz",
+    "hash": "sha256-YILL9CDAs1vLDfFCGtJgHUfJIrme42Ss7HHmfOHOR3U="
   },
   "ktrip": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/ktrip-24.12.3.tar.xz",
-    "hash": "sha256-nrAygRdV8E1ijVoXPAfanvkrVUCH1T0gPNVqYwzwmyg="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/ktrip-25.04.0.tar.xz",
+    "hash": "sha256-5lX0C6R93ACJeZBSR9DiPAUJ0eEdhLFORcQYPAHY0K4="
   },
   "ktuberling": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/ktuberling-24.12.3.tar.xz",
-    "hash": "sha256-UV6egQBA1y/L8intOCeWFUN3zLLQmCQTpge4DNKTJg8="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/ktuberling-25.04.0.tar.xz",
+    "hash": "sha256-VFYUnVtfukvbArJqGR47UMWu0FjNYNzi/tLsEHcWtkE="
   },
   "kturtle": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kturtle-24.12.3.tar.xz",
-    "hash": "sha256-3WENqOcXo/6uSUAICHMgdKPTW0NLcpwKyUQB+3f8Mec="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kturtle-25.04.0.tar.xz",
+    "hash": "sha256-oT7+PxKQfNEvExICM9nSWcOpvPMBV8UwallRMKwrqNM="
   },
   "kubrick": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kubrick-24.12.3.tar.xz",
-    "hash": "sha256-j0KxOSAINvNZyYTmSTpcnvssM5iEqYgh0NruSJhvimI="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kubrick-25.04.0.tar.xz",
+    "hash": "sha256-xfr+wfLubUmrOwgHRXXxYNyxBHpiDfmAceBENwfWvqk="
   },
   "kunifiedpush": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kunifiedpush-24.12.3.tar.xz",
-    "hash": "sha256-hlzmrL+1EwtA7EBgA7maKBKVzpqYYo2ZQL87zFuHqTA="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kunifiedpush-25.04.0.tar.xz",
+    "hash": "sha256-HFPGWXCrsPq0yppNINQXXwXwMLsYm3wIrfPRnJFd8EM="
   },
   "kwalletmanager": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kwalletmanager-24.12.3.tar.xz",
-    "hash": "sha256-n5dTti94hvmthqOOMY9207VnfpKc9VJRLrs9lbbdKlA="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kwalletmanager-25.04.0.tar.xz",
+    "hash": "sha256-dMf0FKXfyuDar6A4B0ENj6AjV/XRHSKUEmoelZg+nWI="
   },
   "kwave": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kwave-24.12.3.tar.xz",
-    "hash": "sha256-veIKCeHk6Xw8bhiUSP2cBeGRN5/P2etMg6ZxWrWxKxY="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kwave-25.04.0.tar.xz",
+    "hash": "sha256-hko8uXPZYEa7qQnfRhKOenQppyy//Tfs1ZMPs93bWmM="
   },
   "kweather": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kweather-24.12.3.tar.xz",
-    "hash": "sha256-9CP1uSbk5oXXrK71wTp5J5tR8vFYBwY1vHfvGRf1DtY="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kweather-25.04.0.tar.xz",
+    "hash": "sha256-39+42ZGGsDEfQOrv94BWf0USGq4Occ+2dKStzQapAWI="
   },
   "kweathercore": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kweathercore-24.12.3.tar.xz",
-    "hash": "sha256-GMlWKgHCKVy1Wui+Qsk7nsAGWj+0pLt7EZM9uX0MwoU="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kweathercore-25.04.0.tar.xz",
+    "hash": "sha256-F/II5KEmd48fvReVInksasod1hSgbOTNVFKl/m9nzUw="
   },
   "kwordquiz": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/kwordquiz-24.12.3.tar.xz",
-    "hash": "sha256-jlT4niCXEGLizbQl0U8LpTIJxnDXZEJimm5ghXM99Jg="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/kwordquiz-25.04.0.tar.xz",
+    "hash": "sha256-DWo5R8TbZrVsakx9/sRtWm6Gtbz3J958M1YTiKbpGoA="
   },
   "libgravatar": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/libgravatar-24.12.3.tar.xz",
-    "hash": "sha256-RNnxvWDqT8cJVogtZnwytN8AG1ze5KCD6F6s9qhGfA0="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/libgravatar-25.04.0.tar.xz",
+    "hash": "sha256-YilJTmDvL62H61TUYdnTi0cI5v2HSfG2GSkR0SrYe/o="
   },
   "libkcddb": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/libkcddb-24.12.3.tar.xz",
-    "hash": "sha256-v0BLtWW1DWyhoDiBFrUUiZmPtVaCig4zQ1GsFAj9WA4="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/libkcddb-25.04.0.tar.xz",
+    "hash": "sha256-C+wME9BNEIIpYkURfFtT8NwKPGyjyDtxaOCvUyedpII="
   },
   "libkcompactdisc": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/libkcompactdisc-24.12.3.tar.xz",
-    "hash": "sha256-GlS8QOgtDwrgGHUtTt/l69rgQycb3a4/LzyuYZCcB1o="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/libkcompactdisc-25.04.0.tar.xz",
+    "hash": "sha256-UOHqUv/W0O2DCtm//KevIT1BLbgcBIFLYzsdRO30AVA="
   },
   "libkdcraw": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/libkdcraw-24.12.3.tar.xz",
-    "hash": "sha256-mC4JQFzedpEfA2gGqhL9a3D47iaxs3xz/lxA3cI0DVo="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/libkdcraw-25.04.0.tar.xz",
+    "hash": "sha256-8/OX++zGPwpu1ewsNHCwqHVJYzdrnHElo+n1K2do4y4="
   },
   "libkdegames": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/libkdegames-24.12.3.tar.xz",
-    "hash": "sha256-1kDVpZBFDkdukDo0HpFgBKRq1y0NsH9CAedeTlp8AuU="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/libkdegames-25.04.0.tar.xz",
+    "hash": "sha256-aaIbrnQbKOjHnC397jUqfOvJxmWKqlg4jVgbKnpABH8="
   },
   "libkdepim": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/libkdepim-24.12.3.tar.xz",
-    "hash": "sha256-2DpwotJZ5Xmv3YLhu8CC81ySofxs8osyph4qx7hBBAo="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/libkdepim-25.04.0.tar.xz",
+    "hash": "sha256-w2pQ+FIBpvU5PYluRyv1/plla4x2yujj+s+Hixd2a30="
   },
   "libkeduvocdocument": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/libkeduvocdocument-24.12.3.tar.xz",
-    "hash": "sha256-m6pjp8admNhqWBolaKWfJITp15lJQV+GLIQQ+C0DmQk="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/libkeduvocdocument-25.04.0.tar.xz",
+    "hash": "sha256-ZozELkfSGHkDP3+/Ez2+DXF9O3iQAZMF0GtLHrNVef0="
   },
   "libkexiv2": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/libkexiv2-24.12.3.tar.xz",
-    "hash": "sha256-MbiqED6g1NWPxfH5UXIpuvCrbQJRkQWtJyBfwc/BZBE="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/libkexiv2-25.04.0.tar.xz",
+    "hash": "sha256-E4Gl3btCHFHF+fct+PM7qLZJw2J/qfMALB0NK2DJSHk="
   },
   "libkgapi": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/libkgapi-24.12.3.tar.xz",
-    "hash": "sha256-cfLA7XExxMdNmIKFuJWR4TiIFEjTuGdGZoD0tLdC4Xc="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/libkgapi-25.04.0.tar.xz",
+    "hash": "sha256-VhEb2vle3MQ1JFRGT5ekG+2CRMdStmxyrE7AJmL3mgU="
   },
   "libkleo": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/libkleo-24.12.3.tar.xz",
-    "hash": "sha256-9ht3fGcuIarK3h4SVtt95Y46Li5AhMb/enky3McxYCQ="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/libkleo-25.04.0.tar.xz",
+    "hash": "sha256-fOJHt6P1eIrFJIQbjIoyxTtO5JCTMQuR0p3F2AEMr9g="
   },
   "libkmahjongg": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/libkmahjongg-24.12.3.tar.xz",
-    "hash": "sha256-2yvbW4IU8orWj9rEJL7CP7GGISG3KZgsivJrCw4T9sY="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/libkmahjongg-25.04.0.tar.xz",
+    "hash": "sha256-upzjo+pwlBfn+uAtQ79Ye0IRLgGqL7OD6OkBcPHfdUA="
   },
   "libkomparediff2": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/libkomparediff2-24.12.3.tar.xz",
-    "hash": "sha256-M8ci58aTW5/myntibRDQzQ4IeKA5ayq2WfTE1t1xSRI="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/libkomparediff2-25.04.0.tar.xz",
+    "hash": "sha256-QMZdcBTIMzAkeZs0TM8TpZUCMcWhB+5gCh9x6KncPBI="
   },
   "libksane": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/libksane-24.12.3.tar.xz",
-    "hash": "sha256-vLx+wczZao8k13cI+KKIWf9wieTl+Et7oVIBzIhbDKw="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/libksane-25.04.0.tar.xz",
+    "hash": "sha256-kaud1J1EdOvd+fR4rqrFX8hrbnjLdULyqQUEKRmL95o="
   },
   "libksieve": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/libksieve-24.12.3.tar.xz",
-    "hash": "sha256-Iic1l9Olh5z2f3R8IsDWjaSbGSA5ykggOz3osXDRzkc="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/libksieve-25.04.0.tar.xz",
+    "hash": "sha256-c+jhV2K9vbIWAC2/UzJOcYZeo77MUkYHWfPrBulUTaA="
   },
   "libktorrent": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/libktorrent-24.12.3.tar.xz",
-    "hash": "sha256-FsxpSdWwtLkY9vNT3lwJ3QxBefTDA/uwfj8mvFcmzkA="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/libktorrent-25.04.0.tar.xz",
+    "hash": "sha256-8vJ/V9UqjIcwbNa4MZBHFjQFAr/Wj2+i9dWuYlDOtGQ="
   },
   "lokalize": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/lokalize-24.12.3.tar.xz",
-    "hash": "sha256-80NIQDzqrXns6uCI0dDy3TyezTAxnOCyhHE1qggD8hg="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/lokalize-25.04.0.tar.xz",
+    "hash": "sha256-RN0r/vtT2KUILzIVoCpNvLFKwgFL8RF8rFrrx6rwlXo="
   },
   "lskat": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/lskat-24.12.3.tar.xz",
-    "hash": "sha256-95hmlmMGAcSoaGiFN/4F2lReAQCK079m5WHf3BnbVoQ="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/lskat-25.04.0.tar.xz",
+    "hash": "sha256-St0LZ3nokqi2Lund/fJzQn2fq0pkjBdNP4Z1oLbrRRY="
   },
   "mailcommon": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/mailcommon-24.12.3.tar.xz",
-    "hash": "sha256-5gNIa9dttUhsivmAU9J5KhtH0J+9AuLbgH08BKrSqO8="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/mailcommon-25.04.0.tar.xz",
+    "hash": "sha256-WuGGp4srSzIqT/5gmSgSSQ+fG8qgV3SqcgDQycoqXPI="
   },
   "mailimporter": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/mailimporter-24.12.3.tar.xz",
-    "hash": "sha256-iN/g8xeQcB0DzlkCq+k0EEE71Ed7rz2nSWfF8Po9Za4="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/mailimporter-25.04.0.tar.xz",
+    "hash": "sha256-KGD7WJH+W9pKYLKdiZ618wzTbGpZhIv/jiFxzoCLSPk="
   },
   "marble": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/marble-24.12.3.tar.xz",
-    "hash": "sha256-lOB8/OOvP9b9Bdg/AyMBuaR4FEKro5EMUmBkzJLelfE="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/marble-25.04.0.tar.xz",
+    "hash": "sha256-J73xdCFaZhNnle89CnovPgnSGxLSyD7DMJ2EOJ3VKQk="
   },
   "markdownpart": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/markdownpart-24.12.3.tar.xz",
-    "hash": "sha256-jbaDL9xw/kQWGk/HwzayVHbSlr5ovJU1HNB8L0eL6BQ="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/markdownpart-25.04.0.tar.xz",
+    "hash": "sha256-JhLPorzbmEMvdxeMThuPWWY3YqwpGylPqTT00qCzZLQ="
   },
   "massif-visualizer": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/massif-visualizer-24.12.3.tar.xz",
-    "hash": "sha256-tW9OY7pT9OqmQLIUYfuZ0MQJ0hmk83CSWDkInCk+qiU="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/massif-visualizer-25.04.0.tar.xz",
+    "hash": "sha256-l6fSHoUFMT13/rRTu6rbrcei59jcANhlsYf7yMjCgdQ="
   },
   "mbox-importer": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/mbox-importer-24.12.3.tar.xz",
-    "hash": "sha256-60m7tQBNHEOfO+AaI6xCT8DC1eN7l05hzmQx7yUEjHc="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/mbox-importer-25.04.0.tar.xz",
+    "hash": "sha256-2QnY60yIZh74iAldugFfPyYSHVfsJzYcEmzuhH1aMds="
   },
   "merkuro": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/merkuro-24.12.3.tar.xz",
-    "hash": "sha256-kl51tm0LYWbDTICHMekh+DEyxcRcjDcj67n9Qk708VM="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/merkuro-25.04.0.tar.xz",
+    "hash": "sha256-ftM9f5Xb/zpslre4olIzPQpw9AQYVBM7qLITIHPeTF0="
   },
   "messagelib": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/messagelib-24.12.3.tar.xz",
-    "hash": "sha256-H47xZ94m/hwxr91IvzWfxRHlaR74263tM5D1A3dV74w="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/messagelib-25.04.0.tar.xz",
+    "hash": "sha256-+2R2KaQ2Kx/5kUMUy0ME7Jgjn+/aXPYhp+coJlpdkHw="
   },
   "mimetreeparser": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/mimetreeparser-24.12.3.tar.xz",
-    "hash": "sha256-EWpw7Scb5YYoND+crKt2v/VvPAJIzyNvlxfG4GQFkfA="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/mimetreeparser-25.04.0.tar.xz",
+    "hash": "sha256-dS/mCk5tIeM54NlgdEHzwiewI/TDSdhh8DmlfpqwUqU="
   },
   "minuet": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/minuet-24.12.3.tar.xz",
-    "hash": "sha256-zcc+kIKC5NCHzJ9pMsE0g1u/94TNG/a1bj09yXSaL3c="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/minuet-25.04.0.tar.xz",
+    "hash": "sha256-d5UFWIQOyciQe7ILOYHA1PocspkEuvgRmUG9/FtKsXk="
   },
   "neochat": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/neochat-24.12.3.tar.xz",
-    "hash": "sha256-DaTvh2IGR+/KAZjUIOiXuXxWvPy8/apaeKpQ/UiDAeA="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/neochat-25.04.0.tar.xz",
+    "hash": "sha256-j4LxTuz2tcuyBUqVfLiJ+8Al/jaMofyhq3ojGacxcgI="
   },
   "okular": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/okular-24.12.3.tar.xz",
-    "hash": "sha256-jQiU3ABrcV3sLY1Xwii4qdXZSI4xRN0a+Ts7g2PkZqA="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/okular-25.04.0.tar.xz",
+    "hash": "sha256-T0GiKJ5ip3jF1ueW5YRol+AWHt0nOtmXmyBgu0jmG08="
   },
   "palapeli": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/palapeli-24.12.3.tar.xz",
-    "hash": "sha256-EJE4lcYmox21td377Am/BRcPFpnKqX7mqYVIrXBj6CA="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/palapeli-25.04.0.tar.xz",
+    "hash": "sha256-6WfJrwK67aKHknZW84Fd2cOiZkIXsJHqBn7p1kPHRqw="
   },
   "parley": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/parley-24.12.3.tar.xz",
-    "hash": "sha256-bf7RJ5KywxgRSe6VQpeg/8nksIkrnud2Ac2KTMf0EX0="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/parley-25.04.0.tar.xz",
+    "hash": "sha256-qRZ6xrxN80TdZCqlGuzsnFQeDKIPOKY8VIIIvVGXRkc="
   },
   "partitionmanager": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/partitionmanager-24.12.3.tar.xz",
-    "hash": "sha256-ApWxsxUVwH2Z6D5xckiSGSELRhtOxd862GzdF5Ma5p4="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/partitionmanager-25.04.0.tar.xz",
+    "hash": "sha256-TdeFsuUcxrOUS05Euxt9sgH+8kP2RjrDVU6DXlX4o1k="
   },
   "picmi": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/picmi-24.12.3.tar.xz",
-    "hash": "sha256-JszVWnjs4ZofhlxC4sHG2OZsYVghwlfJ4hu6lxgoemo="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/picmi-25.04.0.tar.xz",
+    "hash": "sha256-bzUJIdQPnfc7TwHTl7X87CER6csHpfOa2e2LGHMgSOg="
   },
   "pim-data-exporter": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/pim-data-exporter-24.12.3.tar.xz",
-    "hash": "sha256-zXCeixyWT3att8gW934udGn279q8AbLvrIahHjUfySo="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/pim-data-exporter-25.04.0.tar.xz",
+    "hash": "sha256-gyXwkuc8nZ+kDrIBiUyUzzLZytat86BEQL6ZTDSMGPI="
   },
   "pim-sieve-editor": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/pim-sieve-editor-24.12.3.tar.xz",
-    "hash": "sha256-2/HUgf0OqrpAt6vkBP0Br6j7NyKfTAg6wLGcUxbyUhA="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/pim-sieve-editor-25.04.0.tar.xz",
+    "hash": "sha256-ZT1tmNDbGbGD71fDOYUevLy9LpBta3/JxwRBbpER0JU="
   },
   "pimcommon": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/pimcommon-24.12.3.tar.xz",
-    "hash": "sha256-tQ7KgXNZNZ/L6MBngTx2S8jkGbWdYI/2neELT3/5Wy8="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/pimcommon-25.04.0.tar.xz",
+    "hash": "sha256-PXMJxxpr8jojiy9sX/T2uOdcge7uBWpPEtIr6zdP91A="
   },
   "plasmatube": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/plasmatube-24.12.3.tar.xz",
-    "hash": "sha256-FlXx1omSWEBBJ+/qsD6z9nvGiL84XZbYQphB8yHSBRQ="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/plasmatube-25.04.0.tar.xz",
+    "hash": "sha256-56+uXsNVClbvkoDjRtiNfHwzLSYq3sCCunjyCslA6JU="
   },
   "poxml": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/poxml-24.12.3.tar.xz",
-    "hash": "sha256-oftT6lIN6Igwb80GTG7heqS773vO3KuEDC1X8J6lrFo="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/poxml-25.04.0.tar.xz",
+    "hash": "sha256-BOZNQpm42PKfzN69Lp5JNTzQbtBfcSGdv04UM2W77Ww="
   },
   "qmlkonsole": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/qmlkonsole-24.12.3.tar.xz",
-    "hash": "sha256-ttczlr+NA7jTOjhQOtR0kKfpsJuTXfQIhuwSUCjI+8w="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/qmlkonsole-25.04.0.tar.xz",
+    "hash": "sha256-08cMTq1ZYMxww3Ja4+PS8mLHQtEHY7m7H9LTx9FtQnQ="
+  },
+  "qrca": {
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/qrca-25.04.0.tar.xz",
+    "hash": "sha256-/daSoqy5sFqbgOrs5MNTpMLIQkA3++nHslqHjG88Vuk="
   },
   "rocs": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/rocs-24.12.3.tar.xz",
-    "hash": "sha256-niL7P96beJz6yj21MmfG/11w+tV9LasD2JDpL6Pz/3A="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/rocs-25.04.0.tar.xz",
+    "hash": "sha256-SS1py+u77n3QBzF0A9SITm2Xhh6bKDrxARD5zNkdVyE="
   },
   "signon-kwallet-extension": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/signon-kwallet-extension-24.12.3.tar.xz",
-    "hash": "sha256-t8ch7wznckrLZ8Mw33+hS1BmZ24PcjudVxY7fzG+qsk="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/signon-kwallet-extension-25.04.0.tar.xz",
+    "hash": "sha256-N0Qc6cM3QKwiuTM424dpgX5Of0kl6tU6pZXyScYf07c="
   },
   "skanlite": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/skanlite-24.12.3.tar.xz",
-    "hash": "sha256-Rd51Mzi6NY0ymK8LieHB8InACWw3SPP74QUMQ7r1WDQ="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/skanlite-25.04.0.tar.xz",
+    "hash": "sha256-wpc+VLfQTfr8C2lqIJO5zCRx0c5hXRgj69mJHkeKEuo="
   },
   "skanpage": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/skanpage-24.12.3.tar.xz",
-    "hash": "sha256-1wMKcfoe9o+DCB51kSnkdb+5QvqAHpGQEPKyk02M5Ik="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/skanpage-25.04.0.tar.xz",
+    "hash": "sha256-xH+ciRexAc/hbsqTGmguG3Bp0Ec2pvKj0ZG3eckJXCM="
   },
   "skladnik": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/skladnik-24.12.3.tar.xz",
-    "hash": "sha256-VXJqNUkrMgzDdoXItpfzDfkNkb1DMnbE2HUUtzgWNGk="
-  },
-  "spectacle": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/spectacle-24.12.3.tar.xz",
-    "hash": "sha256-TufPkzBfzIMdWYOxc8+gZYLFs8IYDFyb6D8WU8Zqxs8="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/skladnik-25.04.0.tar.xz",
+    "hash": "sha256-H3Cdet2BFKgu8GSsL4vtJ5c0IPTkfzhVwYBsWp4ePiE="
   },
   "step": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/step-24.12.3.tar.xz",
-    "hash": "sha256-paHZukD+9JHm755jnvpqzqGiv46k/uagI1vLH0V0KkA="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/step-25.04.0.tar.xz",
+    "hash": "sha256-gRrPD0S7vf2VZf7vknZvunynLPFZnQmsO6DPXfXHzeE="
   },
   "svgpart": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/svgpart-24.12.3.tar.xz",
-    "hash": "sha256-7pK4gJ1lrPB+9/f8WHefsXjl+J44XE1WT/tZPcmzypA="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/svgpart-25.04.0.tar.xz",
+    "hash": "sha256-U59yVyBZnKZ9UH88TgdSSsgZIyXxc7NEn4MJi9SqplI="
   },
   "sweeper": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/sweeper-24.12.3.tar.xz",
-    "hash": "sha256-CN+H0dgkbcFWhqmqZ1TYDN3XBpaELDo0KsG9rrjAvWs="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/sweeper-25.04.0.tar.xz",
+    "hash": "sha256-cLj9AYQw4CXyFBYcBXhdJmXNpISZ47q0d6Jc283n8Gw="
   },
   "telly-skout": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/telly-skout-24.12.3.tar.xz",
-    "hash": "sha256-Jq8CiiEat4E3a36Gyvn/PLEddwomaVVvI4doBVC9O3A="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/telly-skout-25.04.0.tar.xz",
+    "hash": "sha256-LFJFnQHzANp/CBsYICk2pBRdy5iI2lMdI+A6GNSc6l0="
   },
   "tokodon": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/tokodon-24.12.3.tar.xz",
-    "hash": "sha256-YrLdzIyu6Iidg1oB0GNAGZBAzqRr+FjbrqOzkbs2pqo="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/tokodon-25.04.0.tar.xz",
+    "hash": "sha256-V40kEhiZTKSFSjhkE+nsenwCKhg+b+02VUow+2aqeLo="
   },
   "umbrello": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/umbrello-24.12.3.tar.xz",
-    "hash": "sha256-hhdZYGZUZY//lDrxpuNNmPmm2nv6ks1HObEsXHY/RYA="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/umbrello-25.04.0.tar.xz",
+    "hash": "sha256-Q7xw6RdhBMxQ71hBE0sgBjmrN9sPxGnwbE4c/bDWSsY="
   },
   "yakuake": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/yakuake-24.12.3.tar.xz",
-    "hash": "sha256-taAPtL1Rjb1Wl8FCpSb0EhuSP5hGVFNjFgx1nKO5RQY="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/yakuake-25.04.0.tar.xz",
+    "hash": "sha256-XqGBrycR82VratvHWuoasLAE8Lj9l0yK1mROHfnX6uM="
   },
   "zanshin": {
-    "version": "24.12.3",
-    "url": "mirror://kde/stable/release-service/24.12.3/src/zanshin-24.12.3.tar.xz",
-    "hash": "sha256-1ieMLJFtug79GtwkiBYqhkmnT+PP+Ib3Q+fTJvsXx1A="
+    "version": "25.04.0",
+    "url": "mirror://kde/stable/release-service/25.04.0/src/zanshin-25.04.0.tar.xz",
+    "hash": "sha256-vH0Utc5Kb3C7ThQUFQ3tDUwvuZTnfybd8IIaCl1N6fY="
   }
 }
\ No newline at end of file
