From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openrgb: move to by-name
Date: Mon, 27 Jan 2025 21:57:00 +0000
Message-ID: <377416.patch.dd5a08689fab@nixpkgs.nixlore.dev>
In-Reply-To: <377416@nixpkgs.nixlore.dev>
References: <377416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377416/commits/dd5a08689fabed50eeb874979dc2aaa3b3afbb27
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/openrgb-plugins/effects/default.nix  | 51 -----------
 .../openrgb-plugins/hardwaresync/default.nix  | 54 -----------
 pkgs/applications/misc/openrgb/default.nix    | 89 -------------------
 .../op/openrgb-plugin-effects/package.nix     | 49 ++++++++++
 .../openrgb-plugin-hardwaresync/package.nix   | 52 +++++++++++
 pkgs/by-name/op/openrgb/package.nix           | 87 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 --
 7 files changed, 188 insertions(+), 200 deletions(-)
 delete mode 100644 pkgs/applications/misc/openrgb-plugins/effects/default.nix
 delete mode 100644 pkgs/applications/misc/openrgb-plugins/hardwaresync/default.nix
 delete mode 100644 pkgs/applications/misc/openrgb/default.nix
 create mode 100644 pkgs/by-name/op/openrgb-plugin-effects/package.nix
 create mode 100644 pkgs/by-name/op/openrgb-plugin-hardwaresync/package.nix
 create mode 100644 pkgs/by-name/op/openrgb/package.nix

diff --git a/pkgs/applications/misc/openrgb-plugins/effects/default.nix b/pkgs/applications/misc/openrgb-plugins/effects/default.nix
deleted file mode 100644
index 5723bab1d1c8..000000000000
--- a/pkgs/applications/misc/openrgb-plugins/effects/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  qtbase,
-  openrgb,
-  glib,
-  openal,
-  qmake,
-  pkg-config,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "openrgb-plugin-effects";
-  version = "0.9";
-
-  src = fetchFromGitLab {
-    owner = "OpenRGBDevelopers";
-    repo = "OpenRGBEffectsPlugin";
-    rev = "release_${finalAttrs.version}";
-    hash = "sha256-8BnHifcFf7ESJgJi/q3ca38zuIVa++BoGlkWxj7gpog=";
-    fetchSubmodules = true;
-  };
-
-  postPatch = ''
-    # Use the source of openrgb from nixpkgs instead of the submodule
-    rm -r OpenRGB
-    ln -s ${openrgb.src} OpenRGB
-  '';
-
-  nativeBuildInputs = [
-    qmake
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    glib
-    openal
-  ];
-
-  meta = with lib; {
-    homepage = "https://gitlab.com/OpenRGBDevelopers/OpenRGBEffectsPlugin";
-    description = "Effects plugin for OpenRGB";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ fgaz ];
-    platforms = platforms.linux;
-  };
-})
diff --git a/pkgs/applications/misc/openrgb-plugins/hardwaresync/default.nix b/pkgs/applications/misc/openrgb-plugins/hardwaresync/default.nix
deleted file mode 100644
index 497da16c10a6..000000000000
--- a/pkgs/applications/misc/openrgb-plugins/hardwaresync/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  qtbase,
-  openrgb,
-  glib,
-  libgtop,
-  lm_sensors,
-  qmake,
-  pkg-config,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "openrgb-plugin-hardwaresync";
-  version = "0.9";
-
-  src = fetchFromGitLab {
-    owner = "OpenRGBDevelopers";
-    repo = "OpenRGBHardwareSyncPlugin";
-    rev = "release_${finalAttrs.version}";
-    hash = "sha256-3sQFiqmXhuavce/6v3XBpp6PAduY7t440nXfbfCX9a0=";
-  };
-
-  postPatch = ''
-    # Use the source of openrgb from nixpkgs instead of the submodule
-    rmdir OpenRGB
-    ln -s ${openrgb.src} OpenRGB
-    # Remove prebuilt stuff
-    rm -r dependencies/lhwm-cpp-wrapper
-  '';
-
-  buildInputs = [
-    qtbase
-    glib
-    libgtop
-    lm_sensors
-  ];
-
-  nativeBuildInputs = [
-    qmake
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  meta = with lib; {
-    homepage = "https://gitlab.com/OpenRGBDevelopers/OpenRGBHardwareSyncPlugin";
-    description = "Sync your ARGB devices colors with hardware measures (CPU, GPU, fan speed, etc...)";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ fgaz ];
-    platforms = platforms.linux;
-  };
-})
diff --git a/pkgs/applications/misc/openrgb/default.nix b/pkgs/applications/misc/openrgb/default.nix
deleted file mode 100644
index ac8651b36e37..000000000000
--- a/pkgs/applications/misc/openrgb/default.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  qmake,
-  wrapQtAppsHook,
-  libusb1,
-  hidapi,
-  pkg-config,
-  coreutils,
-  mbedtls_2,
-  qtbase,
-  qttools,
-  symlinkJoin,
-  openrgb,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "openrgb";
-  version = "0.9";
-
-  src = fetchFromGitLab {
-    owner = "CalcProgrammer1";
-    repo = "OpenRGB";
-    rev = "release_${version}";
-    hash = "sha256-XBLj4EfupyeVHRc0pVI7hrXFoCNJ7ak2yO0QSfhBsGU=";
-  };
-
-  nativeBuildInputs = [
-    qmake
-    pkg-config
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    libusb1
-    hidapi
-    mbedtls_2
-    qtbase
-    qttools
-  ];
-
-  postPatch = ''
-    patchShebangs scripts/build-udev-rules.sh
-    substituteInPlace scripts/build-udev-rules.sh \
-      --replace /bin/chmod "${coreutils}/bin/chmod"
-  '';
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    HOME=$TMPDIR $out/bin/openrgb --help > /dev/null
-  '';
-
-  passthru.withPlugins =
-    plugins:
-    let
-      pluginsDir = symlinkJoin {
-        name = "openrgb-plugins";
-        paths = plugins;
-        # Remove all library version symlinks except one,
-        # or they will result in duplicates in the UI.
-        # We leave the one pointing to the actual library, usually the most
-        # qualified one (eg. libOpenRGBHardwareSyncPlugin.so.1.0.0).
-        postBuild = ''
-          for f in $out/lib/*; do
-            if [ "$(dirname $(readlink "$f"))" == "." ]; then
-              rm "$f"
-            fi
-          done
-        '';
-      };
-    in
-    openrgb.overrideAttrs (old: {
-      qmakeFlags = old.qmakeFlags or [ ] ++ [
-        # Welcome to Escape Hell, we have backslashes
-        ''DEFINES+=OPENRGB_EXTRA_PLUGIN_DIRECTORY=\\\""${
-          lib.escape [ "\\" "\"" " " ] (toString pluginsDir)
-        }/lib\\\""''
-      ];
-    });
-
-  meta = with lib; {
-    description = "Open source RGB lighting control";
-    homepage = "https://gitlab.com/CalcProgrammer1/OpenRGB";
-    maintainers = [ ];
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    mainProgram = "openrgb";
-  };
-}
diff --git a/pkgs/by-name/op/openrgb-plugin-effects/package.nix b/pkgs/by-name/op/openrgb-plugin-effects/package.nix
new file mode 100644
index 000000000000..70f96877ad79
--- /dev/null
+++ b/pkgs/by-name/op/openrgb-plugin-effects/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  libsForQt5,
+  openrgb,
+  glib,
+  openal,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "openrgb-plugin-effects";
+  version = "0.9";
+
+  src = fetchFromGitLab {
+    owner = "OpenRGBDevelopers";
+    repo = "OpenRGBEffectsPlugin";
+    rev = "release_${finalAttrs.version}";
+    hash = "sha256-8BnHifcFf7ESJgJi/q3ca38zuIVa++BoGlkWxj7gpog=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = ''
+    # Use the source of openrgb from nixpkgs instead of the submodule
+    rm -r OpenRGB
+    ln -s ${openrgb.src} OpenRGB
+  '';
+
+  nativeBuildInputs = with libsForQt5; [
+    qmake
+    pkg-config
+    wrapQtAppsHook
+  ];
+
+  buildInputs = with libsForQt5; [
+    qtbase
+    glib
+    openal
+  ];
+
+  meta = with lib; {
+    homepage = "https://gitlab.com/OpenRGBDevelopers/OpenRGBEffectsPlugin";
+    description = "Effects plugin for OpenRGB";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ fgaz ];
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/op/openrgb-plugin-hardwaresync/package.nix b/pkgs/by-name/op/openrgb-plugin-hardwaresync/package.nix
new file mode 100644
index 000000000000..970c0d38a059
--- /dev/null
+++ b/pkgs/by-name/op/openrgb-plugin-hardwaresync/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  libsForQt5,
+  openrgb,
+  glib,
+  libgtop,
+  lm_sensors,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "openrgb-plugin-hardwaresync";
+  version = "0.9";
+
+  src = fetchFromGitLab {
+    owner = "OpenRGBDevelopers";
+    repo = "OpenRGBHardwareSyncPlugin";
+    rev = "release_${finalAttrs.version}";
+    hash = "sha256-3sQFiqmXhuavce/6v3XBpp6PAduY7t440nXfbfCX9a0=";
+  };
+
+  postPatch = ''
+    # Use the source of openrgb from nixpkgs instead of the submodule
+    rmdir OpenRGB
+    ln -s ${openrgb.src} OpenRGB
+    # Remove prebuilt stuff
+    rm -r dependencies/lhwm-cpp-wrapper
+  '';
+
+  buildInputs = with libsForQt5; [
+    qtbase
+    glib
+    libgtop
+    lm_sensors
+  ];
+
+  nativeBuildInputs = with libsForQt5; [
+    qmake
+    pkg-config
+    wrapQtAppsHook
+  ];
+
+  meta = with lib; {
+    homepage = "https://gitlab.com/OpenRGBDevelopers/OpenRGBHardwareSyncPlugin";
+    description = "Sync your ARGB devices colors with hardware measures (CPU, GPU, fan speed, etc...)";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ fgaz ];
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/op/openrgb/package.nix b/pkgs/by-name/op/openrgb/package.nix
new file mode 100644
index 000000000000..fa544e48cd93
--- /dev/null
+++ b/pkgs/by-name/op/openrgb/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  libsForQt5,
+  libusb1,
+  hidapi,
+  pkg-config,
+  coreutils,
+  mbedtls_2,
+  symlinkJoin,
+  openrgb,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "openrgb";
+  version = "0.9";
+
+  src = fetchFromGitLab {
+    owner = "CalcProgrammer1";
+    repo = "OpenRGB";
+    rev = "release_${version}";
+    hash = "sha256-XBLj4EfupyeVHRc0pVI7hrXFoCNJ7ak2yO0QSfhBsGU=";
+  };
+
+  nativeBuildInputs = with libsForQt5; [
+    qmake
+    pkg-config
+    wrapQtAppsHook
+  ];
+
+  buildInputs = with libsForQt5; [
+    libusb1
+    hidapi
+    mbedtls_2
+    qtbase
+    qttools
+  ];
+
+  postPatch = ''
+    patchShebangs scripts/build-udev-rules.sh
+    substituteInPlace scripts/build-udev-rules.sh \
+      --replace /bin/chmod "${coreutils}/bin/chmod"
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    HOME=$TMPDIR $out/bin/openrgb --help > /dev/null
+  '';
+
+  passthru.withPlugins =
+    plugins:
+    let
+      pluginsDir = symlinkJoin {
+        name = "openrgb-plugins";
+        paths = plugins;
+        # Remove all library version symlinks except one,
+        # or they will result in duplicates in the UI.
+        # We leave the one pointing to the actual library, usually the most
+        # qualified one (eg. libOpenRGBHardwareSyncPlugin.so.1.0.0).
+        postBuild = ''
+          for f in $out/lib/*; do
+            if [ "$(dirname $(readlink "$f"))" == "." ]; then
+              rm "$f"
+            fi
+          done
+        '';
+      };
+    in
+    openrgb.overrideAttrs (old: {
+      qmakeFlags = old.qmakeFlags or [ ] ++ [
+        # Welcome to Escape Hell, we have backslashes
+        ''DEFINES+=OPENRGB_EXTRA_PLUGIN_DIRECTORY=\\\""${
+          lib.escape [ "\\" "\"" " " ] (toString pluginsDir)
+        }/lib\\\""''
+      ];
+    });
+
+  meta = with lib; {
+    description = "Open source RGB lighting control";
+    homepage = "https://gitlab.com/CalcProgrammer1/OpenRGB";
+    maintainers = [ ];
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    mainProgram = "openrgb";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 66284adf1c94..f834dcaa00b0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4484,17 +4484,11 @@ with pkgs;
 
   openrefine = callPackage ../applications/science/misc/openrefine { jdk = jdk17; };
 
-  openrgb = libsForQt5.callPackage ../applications/misc/openrgb { };
-
   openrgb-with-all-plugins = openrgb.withPlugins [
     openrgb-plugin-effects
     openrgb-plugin-hardwaresync
   ];
 
-  openrgb-plugin-effects = libsForQt5.callPackage ../applications/misc/openrgb-plugins/effects { };
-
-  openrgb-plugin-hardwaresync = libsForQt5.callPackage ../applications/misc/openrgb-plugins/hardwaresync { };
-
   toastify = darwin.apple_sdk_11_0.callPackage ../tools/misc/toastify {};
 
   opensshPackages = dontRecurseIntoAttrs (callPackage ../tools/networking/openssh {});
