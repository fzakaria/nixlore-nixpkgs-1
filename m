From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fprintd: nixfmt; move to by-name; fprintd-tod: nixfmt; move to by-name; libprint: nixfmt; move to by-name
Date: Wed, 25 Sep 2024 08:12:23 +0000
Message-ID: <344384.patch.ec5881151cfe@nixpkgs.nixlore.dev>
In-Reply-To: <344384@nixpkgs.nixlore.dev>
References: <344384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344384/commits/ec5881151cfe27e080d7a3e8f25672d83c0a1f44
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fp/fprintd-tod/package.nix       |  59 +++++++++
 pkgs/by-name/fp/fprintd/package.nix           | 122 ++++++++++++++++++
 ...skip-test-test_removal_during_enroll.patch |  12 ++
 pkgs/by-name/li/libfprint/package.nix         |  97 ++++++++++++++
 .../libraries/libfprint/default.nix           |  92 -------------
 pkgs/tools/security/fprintd/default.nix       | 117 -----------------
 ...skip-test-test_removal_during_enroll.patch |  12 --
 pkgs/tools/security/fprintd/tod.nix           |  56 --------
 pkgs/top-level/all-packages.nix               |   6 -
 9 files changed, 290 insertions(+), 283 deletions(-)
 create mode 100644 pkgs/by-name/fp/fprintd-tod/package.nix
 create mode 100644 pkgs/by-name/fp/fprintd/package.nix
 create mode 100644 pkgs/by-name/fp/fprintd/skip-test-test_removal_during_enroll.patch
 create mode 100644 pkgs/by-name/li/libfprint/package.nix
 delete mode 100644 pkgs/development/libraries/libfprint/default.nix
 delete mode 100644 pkgs/tools/security/fprintd/default.nix
 delete mode 100644 pkgs/tools/security/fprintd/skip-test-test_removal_during_enroll.patch
 delete mode 100644 pkgs/tools/security/fprintd/tod.nix

diff --git a/pkgs/by-name/fp/fprintd-tod/package.nix b/pkgs/by-name/fp/fprintd-tod/package.nix
new file mode 100644
index 000000000000..78906bfd0815
--- /dev/null
+++ b/pkgs/by-name/fp/fprintd-tod/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  fetchFromGitLab,
+  fetchpatch,
+  fprintd,
+  libfprint-tod,
+}:
+
+(fprintd.override { libfprint = libfprint-tod; }).overrideAttrs (oldAttrs: finalAttrs:{
+  pname = "fprintd-tod";
+  version = "1.90.9";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "libfprint";
+    repo = "fprintd";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-rOTVThHOY/Q2IIu2RGiv26UE2V/JFfWWnfKZQfKl5Mg=";
+  };
+
+  patches = oldAttrs.patches or [ ] ++ [
+    (fetchpatch {
+      name = "use-more-idiomatic-correct-embedded-shell-scripting";
+      url = "https://gitlab.freedesktop.org/libfprint/fprintd/-/commit/f4256533d1ffdc203c3f8c6ee42e8dcde470a93f.patch";
+      sha256 = "sha256-4uPrYEgJyXU4zx2V3gwKKLaD6ty0wylSriHlvKvOhek=";
+    })
+    (fetchpatch {
+      name = "remove-pointless-copying-of-files-into-build-directory";
+      url = "https://gitlab.freedesktop.org/libfprint/fprintd/-/commit/2c34cef5ef2004d8479475db5523c572eb409a6b.patch";
+      sha256 = "sha256-2pZBbMF1xjoDKn/jCAIldbeR2JNEVduXB8bqUrj2Ih4=";
+    })
+    (fetchpatch {
+      name = "build-Do-not-use-positional-arguments-in-i18n.merge_file";
+      url = "https://gitlab.freedesktop.org/libfprint/fprintd/-/commit/50943b1bd4f18d103c35233f0446ce7a31d1817e.patch";
+      sha256 = "sha256-ANkAq6fr0VRjkS0ckvf/ddVB2mH4b2uJRTI4H8vPPes=";
+    })
+    (fetchpatch {
+      name = "tests-Fix-dbusmock-AddDevice-calls-to-include-option";
+      url = "https://gitlab.freedesktop.org/libfprint/fprintd/-/commit/ae04fa989720279e5558c3b8ff9ebe1959b1cf36.patch";
+      sha256 = "sha256-jW5vlzrbZQ1gUDLBf7G50GnZfZxhlnL2Eu+9Bghdwdw=";
+    })
+  ];
+
+  postPatch =
+    oldAttrs.postPatch or ""
+    + ''
+      # part of "remove-pointless-copying-of-files-into-build-directory" but git-apply doesn't handle renaming
+      mv src/device.xml src/net.reactivated.Fprint.Device.xml
+      mv src/manager.xml src/net.reactivated.Fprint.Manager.xml
+    '';
+
+  meta = {
+    homepage = "https://fprint.freedesktop.org/";
+    description = "fprintd built with libfprint-tod to support Touch OEM Drivers";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ hmenke ];
+  };
+})
diff --git a/pkgs/by-name/fp/fprintd/package.nix b/pkgs/by-name/fp/fprintd/package.nix
new file mode 100644
index 000000000000..aeddeebba167
--- /dev/null
+++ b/pkgs/by-name/fp/fprintd/package.nix
@@ -0,0 +1,122 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  pkg-config,
+  gobject-introspection,
+  meson,
+  ninja,
+  perl,
+  gettext,
+  gtk-doc,
+  libxslt,
+  docbook-xsl-nons,
+  docbook_xml_dtd_412,
+  glib,
+  gusb,
+  dbus,
+  polkit,
+  nss,
+  pam,
+  systemd,
+  libfprint,
+  python3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fprintd";
+  version = "1.94.4";
+  outputs = [
+    "out"
+    "devdoc"
+  ];
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "libfprint";
+    repo = "fprintd";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-B2g2d29jSER30OUqCkdk3+Hv5T3DA4SUKoyiqHb8FeU=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    perl # for pod2man
+    gettext
+    gtk-doc
+    python3
+    libxslt
+    dbus
+    docbook-xsl-nons
+    docbook_xml_dtd_412
+  ];
+
+  buildInputs = [
+    glib
+    polkit
+    nss
+    pam
+    systemd
+    libfprint
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [
+    gobject-introspection # for setup hook
+    python-dbusmock
+    dbus-python
+    pygobject3
+    pycairo
+    pypamtest
+    gusb # Required by libfprint’s typelib
+  ];
+
+  mesonFlags = [
+    "-Dgtk_doc=true"
+    "-Dpam_modules_dir=${placeholder "out"}/lib/security"
+    "-Dsysconfdir=${placeholder "out"}/etc"
+    "-Ddbus_service_dir=${placeholder "out"}/share/dbus-1/system-services"
+    "-Dsystemd_system_unit_dir=${placeholder "out"}/lib/systemd/system"
+  ];
+
+  PKG_CONFIG_DBUS_1_INTERFACES_DIR = "${placeholder "out"}/share/dbus-1/interfaces";
+  PKG_CONFIG_POLKIT_GOBJECT_1_POLICYDIR = "${placeholder "out"}/share/polkit-1/actions";
+  PKG_CONFIG_DBUS_1_DATADIR = "${placeholder "out"}/share";
+
+  # FIXME: Ugly hack for tests to find libpam_wrapper.so
+  LIBRARY_PATH = lib.makeLibraryPath [ python3.pkgs.pypamtest ];
+
+  mesonCheckFlags = [
+    # PAM related checks are timing out
+    "--no-suite"
+    "fprintd:TestPamFprintd"
+  ];
+
+  patches = [
+    # Skip flaky test "test_removal_during_enroll"
+    # https://gitlab.freedesktop.org/libfprint/fprintd/-/issues/129
+    ./skip-test-test_removal_during_enroll.patch
+  ];
+
+  postPatch = ''
+    patchShebangs \
+      po/check-translations.sh \
+      tests/unittest_inspector.py
+
+    # Stop tests from failing due to unhandled GTasks uncovered by GLib 2.76 bump.
+    # https://gitlab.freedesktop.org/libfprint/fprintd/-/issues/151
+    substituteInPlace tests/fprintd.py \
+      --replace "env['G_DEBUG'] = 'fatal-criticals'" ""
+    substituteInPlace tests/meson.build \
+      --replace "'G_DEBUG=fatal-criticals'," ""
+  '';
+
+  meta = {
+    homepage = "https://fprint.freedesktop.org/";
+    description = "D-Bus daemon that offers libfprint functionality over the D-Bus interprocess communication bus";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ abbradar ];
+  };
+})
diff --git a/pkgs/by-name/fp/fprintd/skip-test-test_removal_during_enroll.patch b/pkgs/by-name/fp/fprintd/skip-test-test_removal_during_enroll.patch
new file mode 100644
index 000000000000..49a43f38bd06
--- /dev/null
+++ b/pkgs/by-name/fp/fprintd/skip-test-test_removal_during_enroll.patch
@@ -0,0 +1,12 @@
+diff --git a/tests/fprintd.py b/tests/fprintd.py
+index 370d7bb..4e4d78c 100644
+--- a/tests/fprintd.py
++++ b/tests/fprintd.py
+@@ -1609,6 +1609,7 @@ class FPrintdVirtualDeviceTest(FPrintdVirtualDeviceBaseTest):
+         time.sleep(1)
+ 
+     def test_removal_during_enroll(self):
++        self.skipTest("flaky test")
+         if not self._has_hotplug:
+             self.skipTest("libfprint is too old for hotplug")
+ 
diff --git a/pkgs/by-name/li/libfprint/package.nix b/pkgs/by-name/li/libfprint/package.nix
new file mode 100644
index 000000000000..9ab0f0ebb4a1
--- /dev/null
+++ b/pkgs/by-name/li/libfprint/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  pkg-config,
+  meson,
+  python3,
+  ninja,
+  gusb,
+  pixman,
+  glib,
+  nss,
+  gobject-introspection,
+  cairo,
+  libgudev,
+  gtk-doc,
+  docbook-xsl-nons,
+  docbook_xml_dtd_43,
+}:
+
+stdenv.mkDerivation (finalAttrs:{
+  pname = "libfprint";
+  version = "1.94.6";
+  outputs = [
+    "out"
+    "devdoc"
+  ];
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "libfprint";
+    repo = pname;
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-lDnAXWukBZSo8X6UEVR2nOMeVUi/ahnJgx2cP+vykZ8=";
+  };
+
+  postPatch = ''
+    patchShebangs \
+      tests/test-runner.sh \
+      tests/unittest_inspector.py \
+      tests/virtual-image.py \
+      tests/umockdev-test.py \
+      tests/test-generated-hwdb.sh
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    gtk-doc
+    docbook-xsl-nons
+    docbook_xml_dtd_43
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    gusb
+    pixman
+    glib
+    nss
+    cairo
+    libgudev
+  ];
+
+  mesonFlags = [
+    "-Dudev_rules_dir=${placeholder "out"}/lib/udev/rules.d"
+    # Include virtual drivers for fprintd tests
+    "-Ddrivers=all"
+    "-Dudev_hwdb_dir=${placeholder "out"}/lib/udev/hwdb.d"
+  ];
+
+  nativeInstallCheckInputs = [
+    (python3.withPackages (p: with p; [ pygobject3 ]))
+  ];
+
+  # We need to run tests _after_ install so all the paths that get loaded are in
+  # the right place.
+  doCheck = false;
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    ninjaCheckPhase
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    homepage = "https://fprint.freedesktop.org/";
+    description = "Library designed to make it easy to add support for consumer fingerprint readers";
+    license = lib.licenses.lgpl21Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ abbradar ];
+  };
+})
diff --git a/pkgs/development/libraries/libfprint/default.nix b/pkgs/development/libraries/libfprint/default.nix
deleted file mode 100644
index 3c1b14eaf909..000000000000
--- a/pkgs/development/libraries/libfprint/default.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-{ lib, stdenv
-, fetchFromGitLab
-, pkg-config
-, meson
-, python3
-, ninja
-, gusb
-, pixman
-, glib
-, nss
-, gobject-introspection
-, cairo
-, libgudev
-, gtk-doc
-, docbook-xsl-nons
-, docbook_xml_dtd_43
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libfprint";
-  version = "1.94.6";
-  outputs = [ "out" "devdoc" ];
-
-  src = fetchFromGitLab {
-    domain = "gitlab.freedesktop.org";
-    owner = "libfprint";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-lDnAXWukBZSo8X6UEVR2nOMeVUi/ahnJgx2cP+vykZ8=";
-  };
-
-  postPatch = ''
-    patchShebangs \
-      tests/test-runner.sh \
-      tests/unittest_inspector.py \
-      tests/virtual-image.py \
-      tests/umockdev-test.py \
-      tests/test-generated-hwdb.sh
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-    gtk-doc
-    docbook-xsl-nons
-    docbook_xml_dtd_43
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    gusb
-    pixman
-    glib
-    nss
-    cairo
-    libgudev
-  ];
-
-  mesonFlags = [
-    "-Dudev_rules_dir=${placeholder "out"}/lib/udev/rules.d"
-    # Include virtual drivers for fprintd tests
-    "-Ddrivers=all"
-    "-Dudev_hwdb_dir=${placeholder "out"}/lib/udev/hwdb.d"
-  ];
-
-  nativeInstallCheckInputs = [
-    (python3.withPackages (p: with p; [ pygobject3 ]))
-  ];
-
-  # We need to run tests _after_ install so all the paths that get loaded are in
-  # the right place.
-  doCheck = false;
-
-  doInstallCheck = true;
-
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    ninjaCheckPhase
-
-    runHook postInstallCheck
-  '';
-
-  meta = with lib; {
-    homepage = "https://fprint.freedesktop.org/";
-    description = "Library designed to make it easy to add support for consumer fingerprint readers";
-    license = licenses.lgpl21Only;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ abbradar ];
-  };
-}
diff --git a/pkgs/tools/security/fprintd/default.nix b/pkgs/tools/security/fprintd/default.nix
deleted file mode 100644
index 71951b59a6db..000000000000
--- a/pkgs/tools/security/fprintd/default.nix
+++ /dev/null
@@ -1,117 +0,0 @@
-{ lib, stdenv
-, fetchFromGitLab
-, pkg-config
-, gobject-introspection
-, meson
-, ninja
-, perl
-, gettext
-, gtk-doc
-, libxslt
-, docbook-xsl-nons
-, docbook_xml_dtd_412
-, glib
-, gusb
-, dbus
-, polkit
-, nss
-, pam
-, systemd
-, libfprint
-, python3
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fprintd";
-  version = "1.94.4";
-  outputs = [ "out" "devdoc" ];
-
-  src = fetchFromGitLab {
-    domain = "gitlab.freedesktop.org";
-    owner = "libfprint";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-B2g2d29jSER30OUqCkdk3+Hv5T3DA4SUKoyiqHb8FeU=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-    perl # for pod2man
-    gettext
-    gtk-doc
-    libxslt
-    dbus
-    docbook-xsl-nons
-    docbook_xml_dtd_412
-  ];
-
-  buildInputs = [
-    glib
-    polkit
-    nss
-    pam
-    systemd
-    libfprint
-  ];
-
-  nativeCheckInputs = with python3.pkgs; [
-    gobject-introspection # for setup hook
-    python-dbusmock
-    dbus-python
-    pygobject3
-    pycairo
-    pypamtest
-    gusb # Required by libfprint’s typelib
-  ];
-
-  mesonFlags = [
-    "-Dgtk_doc=true"
-    "-Dpam_modules_dir=${placeholder "out"}/lib/security"
-    "-Dsysconfdir=${placeholder "out"}/etc"
-    "-Ddbus_service_dir=${placeholder "out"}/share/dbus-1/system-services"
-    "-Dsystemd_system_unit_dir=${placeholder "out"}/lib/systemd/system"
-  ];
-
-  PKG_CONFIG_DBUS_1_INTERFACES_DIR = "${placeholder "out"}/share/dbus-1/interfaces";
-  PKG_CONFIG_POLKIT_GOBJECT_1_POLICYDIR = "${placeholder "out"}/share/polkit-1/actions";
-  PKG_CONFIG_DBUS_1_DATADIR = "${placeholder "out"}/share";
-
-  # FIXME: Ugly hack for tests to find libpam_wrapper.so
-  LIBRARY_PATH = lib.makeLibraryPath [ python3.pkgs.pypamtest ];
-
-  doCheck = true;
-
-  mesonCheckFlags = [
-    # PAM related checks are timing out
-    "--no-suite" "fprintd:TestPamFprintd"
-  ];
-
-  patches = [
-    # Skip flaky test "test_removal_during_enroll"
-    # https://gitlab.freedesktop.org/libfprint/fprintd/-/issues/129
-    ./skip-test-test_removal_during_enroll.patch
-  ];
-
-  postPatch = ''
-    patchShebangs \
-      po/check-translations.sh \
-      tests/unittest_inspector.py
-
-    # Stop tests from failing due to unhandled GTasks uncovered by GLib 2.76 bump.
-    # https://gitlab.freedesktop.org/libfprint/fprintd/-/issues/151
-    substituteInPlace tests/fprintd.py \
-      --replace "env['G_DEBUG'] = 'fatal-criticals'" ""
-    substituteInPlace tests/meson.build \
-      --replace "'G_DEBUG=fatal-criticals'," ""
-  '';
-
-  meta = with lib; {
-    homepage = "https://fprint.freedesktop.org/";
-    description = "D-Bus daemon that offers libfprint functionality over the D-Bus interprocess communication bus";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ abbradar ];
-  };
-}
diff --git a/pkgs/tools/security/fprintd/skip-test-test_removal_during_enroll.patch b/pkgs/tools/security/fprintd/skip-test-test_removal_during_enroll.patch
deleted file mode 100644
index 49a43f38bd06..000000000000
--- a/pkgs/tools/security/fprintd/skip-test-test_removal_during_enroll.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/tests/fprintd.py b/tests/fprintd.py
-index 370d7bb..4e4d78c 100644
---- a/tests/fprintd.py
-+++ b/tests/fprintd.py
-@@ -1609,6 +1609,7 @@ class FPrintdVirtualDeviceTest(FPrintdVirtualDeviceBaseTest):
-         time.sleep(1)
- 
-     def test_removal_during_enroll(self):
-+        self.skipTest("flaky test")
-         if not self._has_hotplug:
-             self.skipTest("libfprint is too old for hotplug")
- 
diff --git a/pkgs/tools/security/fprintd/tod.nix b/pkgs/tools/security/fprintd/tod.nix
deleted file mode 100644
index 633985989b3a..000000000000
--- a/pkgs/tools/security/fprintd/tod.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{ lib
-, fetchFromGitLab
-, fetchpatch
-, fprintd
-, libfprint-tod
-}:
-
-(fprintd.override { libfprint = libfprint-tod; }).overrideAttrs (oldAttrs: rec {
-    pname = "fprintd-tod";
-    version = "1.90.9";
-
-    src = fetchFromGitLab {
-      domain = "gitlab.freedesktop.org";
-      owner = "libfprint";
-      repo = "fprintd";
-      rev = "v${version}";
-      sha256 = "sha256-rOTVThHOY/Q2IIu2RGiv26UE2V/JFfWWnfKZQfKl5Mg=";
-    };
-
-    patches = oldAttrs.patches or [] ++ [
-      (fetchpatch {
-        name = "use-more-idiomatic-correct-embedded-shell-scripting";
-        url = "https://gitlab.freedesktop.org/libfprint/fprintd/-/commit/f4256533d1ffdc203c3f8c6ee42e8dcde470a93f.patch";
-        sha256 = "sha256-4uPrYEgJyXU4zx2V3gwKKLaD6ty0wylSriHlvKvOhek=";
-      })
-      (fetchpatch {
-        name = "remove-pointless-copying-of-files-into-build-directory";
-        url = "https://gitlab.freedesktop.org/libfprint/fprintd/-/commit/2c34cef5ef2004d8479475db5523c572eb409a6b.patch";
-        sha256 = "sha256-2pZBbMF1xjoDKn/jCAIldbeR2JNEVduXB8bqUrj2Ih4=";
-      })
-      (fetchpatch {
-        name = "build-Do-not-use-positional-arguments-in-i18n.merge_file";
-        url = "https://gitlab.freedesktop.org/libfprint/fprintd/-/commit/50943b1bd4f18d103c35233f0446ce7a31d1817e.patch";
-        sha256 = "sha256-ANkAq6fr0VRjkS0ckvf/ddVB2mH4b2uJRTI4H8vPPes=";
-      })
-      (fetchpatch {
-        name = "tests-Fix-dbusmock-AddDevice-calls-to-include-option";
-        url = "https://gitlab.freedesktop.org/libfprint/fprintd/-/commit/ae04fa989720279e5558c3b8ff9ebe1959b1cf36.patch";
-        sha256 = "sha256-jW5vlzrbZQ1gUDLBf7G50GnZfZxhlnL2Eu+9Bghdwdw=";
-      })
-    ];
-
-    postPatch = oldAttrs.postPatch or "" + ''
-      # part of "remove-pointless-copying-of-files-into-build-directory" but git-apply doesn't handle renaming
-      mv src/device.xml src/net.reactivated.Fprint.Device.xml
-      mv src/manager.xml src/net.reactivated.Fprint.Manager.xml
-    '';
-
-    meta = {
-      homepage = "https://fprint.freedesktop.org/";
-      description = "fprintd built with libfprint-tod to support Touch OEM Drivers";
-      license = lib.licenses.gpl2Plus;
-      platforms = lib.platforms.linux;
-      maintainers = with lib.maintainers; [ hmenke ];
-    };
-  })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0f17b22d3023..cedda01f3494 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7586,10 +7586,6 @@ with pkgs;
 
   fpm = callPackage ../tools/package-management/fpm { };
 
-  fprintd = callPackage ../tools/security/fprintd { };
-
-  fprintd-tod = callPackage ../tools/security/fprintd/tod.nix { };
-
   ferdium = callPackage ../applications/networking/instant-messengers/ferdium {
     mkFranzDerivation = callPackage ../applications/networking/instant-messengers/franz/generic.nix { };
   };
@@ -20675,8 +20671,6 @@ with pkgs;
     extraOnly = true;
   };
 
-  libfprint = callPackage ../development/libraries/libfprint { };
-
   libfprint-tod = callPackage ../development/libraries/libfprint-tod { };
 
   libfprint-2-tod1-goodix = callPackage ../development/libraries/libfprint-2-tod1-goodix { };
