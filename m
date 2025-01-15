From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lomiri.lomiri-telephony-service: 0.5.3 -> 0.6.0, rename from lomiri.telephony-service
Date: Wed, 15 Jan 2025 21:16:35 +0000
Message-ID: <374141.patch.057d0c76dcfe@nixpkgs.nixlore.dev>
In-Reply-To: <374141@nixpkgs.nixlore.dev>
References: <374141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374141/commits/057d0c76dcfe9110f40af33db83aabd0050fbd94
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/desktop-managers/lomiri.nix      |   4 +-
 nixos/tests/ayatana-indicators.nix            |   2 +-
 .../lomiri/applications/lomiri/default.nix    |   8 +-
 pkgs/desktops/lomiri/default.nix              |   3 +-
 .../lomiri-telephony-service/default.nix      | 221 +++++++++++++++
 .../services/telephony-service/default.nix    | 262 ------------------
 6 files changed, 230 insertions(+), 270 deletions(-)
 create mode 100644 pkgs/desktops/lomiri/services/lomiri-telephony-service/default.nix
 delete mode 100644 pkgs/desktops/lomiri/services/telephony-service/default.nix

diff --git a/nixos/modules/services/desktop-managers/lomiri.nix b/nixos/modules/services/desktop-managers/lomiri.nix
index 6ef9c1a4e01a..8f04e33291ac 100644
--- a/nixos/modules/services/desktop-managers/lomiri.nix
+++ b/nixos/modules/services/desktop-managers/lomiri.nix
@@ -100,13 +100,13 @@ in
             lomiri-session # wrappers to properly launch the session
             lomiri-sounds
             lomiri-system-settings
+            lomiri-telephony-service
             lomiri-terminal-app
             lomiri-thumbnailer
             lomiri-url-dispatcher
             mediascanner2 # TODO possibly needs to be kicked off by graphical-session.target
             morph-browser
             qtmir # not having its desktop file for Xwayland available causes any X11 application to crash the session
-            telephony-service
             teleports
           ]);
       };
@@ -152,7 +152,7 @@ in
           )
           ++ (
             with pkgs.lomiri;
-            [ telephony-service ]
+            [ lomiri-telephony-service ]
             ++ lib.optionals config.networking.networkmanager.enable [ lomiri-indicator-network ]
           );
       };
diff --git a/nixos/tests/ayatana-indicators.nix b/nixos/tests/ayatana-indicators.nix
index 12223e52a0c5..3c11740ae036 100644
--- a/nixos/tests/ayatana-indicators.nix
+++ b/nixos/tests/ayatana-indicators.nix
@@ -43,7 +43,7 @@ in
           ]
           ++ (with pkgs.lomiri; [
             lomiri-indicator-network
-            telephony-service
+            lomiri-telephony-service
           ]);
       };
 
diff --git a/pkgs/desktops/lomiri/applications/lomiri/default.nix b/pkgs/desktops/lomiri/applications/lomiri/default.nix
index f4d14750e6c7..2b953f428940 100644
--- a/pkgs/desktops/lomiri/applications/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri/default.nix
@@ -35,12 +35,13 @@
   lomiri-app-launch,
   lomiri-download-manager,
   lomiri-indicator-network,
-  lomiri-ui-toolkit,
+  lomiri-notifications,
   lomiri-settings-components,
   lomiri-system-settings-unwrapped,
   lomiri-schemas,
-  lomiri-notifications,
+  lomiri-telephony-service,
   lomiri-thumbnailer,
+  lomiri-ui-toolkit,
   maliit-keyboard,
   mir_2_15,
   nixos-icons,
@@ -55,7 +56,6 @@
   qtmir,
   qtmultimedia,
   qtsvg,
-  telephony-service,
   wrapGAppsHook3,
   wrapQtAppsHook,
   xwayland,
@@ -211,9 +211,9 @@ stdenv.mkDerivation (finalAttrs: {
     hfd-service
     lomiri-notifications
     lomiri-settings-components
+    lomiri-telephony-service
     lomiri-thumbnailer
     qtmultimedia
-    telephony-service
   ];
 
   nativeCheckInputs = [ (python3.withPackages (ps: with ps; [ python-dbusmock ])) ];
diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index 0f60cdb9cac9..bd26af310969 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -63,10 +63,10 @@ let
       lomiri-history-service = callPackage ./services/lomiri-history-service { };
       lomiri-indicator-network = callPackage ./services/lomiri-indicator-network { };
       lomiri-polkit-agent = callPackage ./services/lomiri-polkit-agent { };
+      lomiri-telephony-service = callPackage ./services/lomiri-telephony-service { };
       lomiri-thumbnailer = callPackage ./services/lomiri-thumbnailer { };
       lomiri-url-dispatcher = callPackage ./services/lomiri-url-dispatcher { };
       mediascanner2 = callPackage ./services/mediascanner2 { };
-      telephony-service = callPackage ./services/telephony-service { };
     };
 in
 lib.makeScope libsForQt5.newScope packages
@@ -74,4 +74,5 @@ lib.makeScope libsForQt5.newScope packages
   content-hub = lib.warnOnInstantiate "`content-hub` was renamed to `lomiri-content-hub`." pkgs.lomiri.lomiri-content-hub; # Added on 2024-09-11
   history-service = lib.warnOnInstantiate "`history-service` was renamed to `lomiri-history-service`." pkgs.lomiri.lomiri-history-service; # Added on 2024-11-11
   lomiri-system-settings-security-privacy = lib.warnOnInstantiate "`lomiri-system-settings-security-privacy` upstream was merged into `lomiri-system-settings`. Please use `pkgs.lomiri.lomiri-system-settings-unwrapped` if you need to directly access the plugins that belonged to this project." pkgs.lomiri.lomiri-system-settings-unwrapped; # Added on 2024-08-08
+  telephony-service = lib.warnOnInstantiate "`telephony-service` was renamed to `lomiri-telephony-service`." pkgs.lomiri.lomiri-telephony-service; # Adder on 2025-01-15
 }
diff --git a/pkgs/desktops/lomiri/services/lomiri-telephony-service/default.nix b/pkgs/desktops/lomiri/services/lomiri-telephony-service/default.nix
new file mode 100644
index 000000000000..d89e51c193bc
--- /dev/null
+++ b/pkgs/desktops/lomiri/services/lomiri-telephony-service/default.nix
@@ -0,0 +1,221 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gitUpdater,
+  nixosTests,
+  runCommand,
+  ayatana-indicator-messages,
+  bash,
+  cmake,
+  dbus,
+  dbus-glib,
+  dbus-test-runner,
+  dconf,
+  gettext,
+  glib,
+  gnome-keyring,
+  libnotify,
+  libphonenumber,
+  libpulseaudio,
+  libusermetrics,
+  lomiri-history-service,
+  lomiri-url-dispatcher,
+  makeWrapper,
+  pkg-config,
+  protobuf,
+  python3,
+  qtbase,
+  qtdeclarative,
+  qtfeedback,
+  qtmultimedia,
+  qtpim,
+  telepathy,
+  telepathy-glib,
+  telepathy-mission-control,
+  xvfb-run,
+}:
+
+let
+  replaceDbusService =
+    pkg: name:
+    "--replace-fail \"\\\${DBUS_SERVICES_DIR}/${name}\" \"${pkg}/share/dbus-1/services/${name}\"";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lomiri-telephony-service";
+  version = "0.6.0";
+
+  src = fetchFromGitLab {
+    owner = "ubports";
+    repo = "development/core/lomiri-telephony-service";
+    tag = finalAttrs.version;
+    hash = "sha256-vEMTnflHszgANSZHcVGx1goMWVe7/6eZLYCIxq8aMt4=";
+  };
+
+  postPatch =
+    ''
+      # Queries qmake for the QML installation path, which returns a reference to Qt5's build directory
+      # Patch out failure if QMake is not found, since we don't use it
+      substituteInPlace CMakeLists.txt \
+        --replace-fail "\''${QMAKE_EXECUTABLE} -query QT_INSTALL_QML" "echo $out/${qtbase.qtQmlPrefix}" \
+        --replace-fail 'QMAKE_EXECUTABLE STREQUAL "QMAKE_EXECUTABLE-NOTFOUND"' 'FALSE'
+
+    ''
+    + lib.optionalString finalAttrs.finalPackage.doCheck ''
+      substituteInPlace tests/common/dbus-services/CMakeLists.txt \
+        ${replaceDbusService telepathy-mission-control "org.freedesktop.Telepathy.MissionControl5.service"} \
+        ${replaceDbusService telepathy-mission-control "org.freedesktop.Telepathy.AccountManager.service"} \
+        ${replaceDbusService dconf "ca.desrt.dconf.service"}
+
+      substituteInPlace cmake/modules/GenerateTest.cmake \
+        --replace-fail '/usr/lib/dconf' '${lib.getLib dconf}/libexec' \
+        --replace-fail '/usr/lib/telepathy' '${lib.getLib telepathy-mission-control}/libexec'
+    '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    ayatana-indicator-messages
+    bash
+    dbus-glib
+    dbus
+    dconf
+    gettext
+    glib
+    libnotify
+    libphonenumber
+    libpulseaudio
+    libusermetrics
+    lomiri-history-service
+    lomiri-url-dispatcher
+    protobuf
+    (python3.withPackages (
+      ps: with ps; [
+        dbus-python
+        pygobject3
+      ]
+    ))
+    qtbase
+    qtdeclarative
+    qtfeedback
+    qtmultimedia
+    qtpim
+    telepathy
+    telepathy-glib
+    telepathy-mission-control
+  ];
+
+  nativeCheckInputs = [
+    dbus-test-runner
+    dconf
+    gnome-keyring
+    telepathy-mission-control
+    xvfb-run
+  ];
+
+  dontWrapQtApps = true;
+
+  cmakeFlags = [
+    # These rely on libphonenumber reformatting inputs to certain results
+    # Seem to be broken for a small amount of numbers, maybe libphonenumber version change?
+    (lib.cmakeBool "SKIP_QML_TESTS" true)
+    (lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" (
+      lib.concatStringsSep ";" [
+        # Exclude tests
+        "-E"
+        (lib.strings.escapeShellArg "(${
+          lib.concatStringsSep "|" [
+            # Flaky, randomly failing to launch properly & stuck until test timeout
+            # https://gitlab.com/ubports/development/core/lomiri-telephony-service/-/issues/70
+            "^HandlerTest"
+            "^OfonoAccountEntryTest"
+            "^TelepathyHelperSetupTest"
+            "^AuthHandlerTest"
+            "^ChatManagerTest"
+            "^AccountEntryTest"
+            "^AccountEntryFactoryTest"
+            "^PresenceRequestTest"
+            "^CallEntryTest"
+          ]
+        })")
+      ]
+    ))
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString ([
+    "-I${lib.getDev telepathy-glib}/include/telepathy-1.0" # it's in telepathy-farstream's Requires.private, so it & its dependencies don't get pulled in
+    "-I${lib.getDev dbus-glib}/include/dbus-1.0" # telepathy-glib dependency
+    "-I${lib.getDev dbus}/include/dbus-1.0" # telepathy-glib dependency
+  ]);
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  # Starts & talks to D-Bus services, breaks with parallelism
+  enableParallelChecking = false;
+
+  preCheck = ''
+    export QT_QPA_PLATFORM=minimal
+    export QT_PLUGIN_PATH=${
+      lib.makeSearchPathOutput "bin" qtbase.qtPluginPrefix [
+        qtbase
+        qtpim
+      ]
+    }
+  '';
+
+  postInstall = ''
+    patchShebangs $out/bin/{ofono-setup,phone-gsettings-migration.py}
+
+    # Still missing getprop from libhybris, we don't have it packaged (yet?)
+    wrapProgram $out/bin/ofono-setup \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          dbus
+          dconf
+          gettext
+          glib
+          telepathy-mission-control
+        ]
+      }
+
+    # These SystemD services are referenced by the installed D-Bus services, but not part of the installation. Why?
+    for service in lomiri-telephony-service-approver lomiri-indicator-telephony-service; do
+      install -Dm644 ../debian/lomiri-telephony-service."$service".user.service $out/lib/systemd/user/"$service".service
+
+      # ofono-setup.service would be provided by ubuntu-touch-session, we don't plan to package it
+      # Doesn't make sense to provide on non-Lomiri
+      substituteInPlace $out/lib/systemd/user/"$service".service \
+        --replace-fail '/usr' "$out" \
+        --replace-warn 'Requires=ofono-setup.service' "" \
+        --replace-warn 'After=ofono-setup.service' "" \
+        --replace-warn 'ayatana-indicators.target' 'lomiri-indicators.target'
+    done
+
+    # Parses the call & SMS indicator desktop files & tries to find its own executable in PATH
+    wrapProgram $out/bin/lomiri-indicator-telephony-service \
+      --prefix PATH : "$out/bin"
+  '';
+
+  passthru = {
+    ayatana-indicators = {
+      lomiri-indicator-telephony-service = [ "lomiri" ];
+    };
+    tests.vm = nixosTests.ayatana-indicators;
+    updateScript = gitUpdater { };
+  };
+
+  meta = {
+    description = "Backend dispatcher service for various mobile phone related operations";
+    homepage = "https://gitlab.com/ubports/development/core/lomiri-telephony-service";
+    changelog = "https://gitlab.com/ubports/development/core/lomiri-telephony-service/-/blob/${finalAttrs.version}/ChangeLog";
+    license = lib.licenses.gpl3Only;
+    maintainers = lib.teams.lomiri.members;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/lomiri/services/telephony-service/default.nix b/pkgs/desktops/lomiri/services/telephony-service/default.nix
deleted file mode 100644
index 1c43a37dd4d0..000000000000
--- a/pkgs/desktops/lomiri/services/telephony-service/default.nix
+++ /dev/null
@@ -1,262 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  fetchpatch,
-  gitUpdater,
-  nixosTests,
-  runCommand,
-  ayatana-indicator-messages,
-  bash,
-  cmake,
-  dbus,
-  dbus-glib,
-  dbus-test-runner,
-  dconf,
-  gettext,
-  glib,
-  gnome-keyring,
-  libnotify,
-  libphonenumber,
-  libpulseaudio,
-  libusermetrics,
-  lomiri-history-service,
-  lomiri-url-dispatcher,
-  makeWrapper,
-  pkg-config,
-  protobuf,
-  python3,
-  qtbase,
-  qtdeclarative,
-  qtfeedback,
-  qtmultimedia,
-  qtpim,
-  telepathy,
-  telepathy-glib,
-  telepathy-mission-control,
-  xvfb-run,
-}:
-
-let
-  replaceDbusService =
-    pkg: name:
-    "--replace-fail \"\\\${DBUS_SERVICES_DIR}/${name}\" \"${pkg}/share/dbus-1/services/${name}\"";
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "telephony-service";
-  version = "0.5.3";
-
-  src = fetchFromGitLab {
-    owner = "ubports";
-    repo = "development/core/telephony-service";
-    rev = finalAttrs.version;
-    hash = "sha256-eLGwAJmBDDvSODQUNr/zcPA/0DdXtVBiS7vg+iIYPDo=";
-  };
-
-  patches = [
-    # Remove when https://gitlab.com/ubports/development/core/telephony-service/-/merge_requests/90 merged & in release
-    (fetchpatch {
-      name = "0001-lomiri-telephony-service-CMakeLists-Make-tests-optional.patch";
-      url = "https://gitlab.com/ubports/development/core/lomiri-telephony-service/-/commit/9a8297bcf9b34d77ffdae3dfe4ad2636022976fb.patch";
-      hash = "sha256-Za4ZGKnw9iz2RP1LzLhKrEJ1vLUufWk8J07LmWDW40E=";
-    })
-
-    # Remove when version > 0.5.3
-    (fetchpatch {
-      name = "0002-lomiri-telephony-service-Fix-gettext-funcs-in-wrong-namespace.patch";
-      url = "https://gitlab.com/ubports/development/core/lomiri-telephony-service/-/commit/18e0ba8e025b097eef1217d97d98ef4a4940fe84.patch";
-      hash = "sha256-vOIy+B/OQeccsVn4pXsnr8LYyEapqbebW1I6dBg5u2c=";
-    })
-
-    # Remove when version > 0.5.3
-    (fetchpatch {
-      name = "0003-lomiri-telephony-service-Handle-renamed-history-service.patch";
-      url = "https://gitlab.com/ubports/development/core/lomiri-telephony-service/-/commit/3a387670ed13041db069068292b1f41229e79583.patch";
-      hash = "sha256-b7gxzr6Mmtogclq3hR7a/zl+816H2wmJqv3oHjUJggw=";
-    })
-
-    # Remove when version > 0.5.3
-    # Patched to be compatible with pre-rename code
-    (runCommand "0004-lomiri-telephony-service-Fix-NotificationInterface-regeneration-backported.patch"
-      {
-        src = fetchpatch {
-          name = "0004-lomiri-telephony-service-Fix-NotificationInterface-regeneration.patch";
-          url = "https://gitlab.com/ubports/development/core/lomiri-telephony-service/-/commit/9533ce1a9495e5c11e9b78fc0166e903e19519b4.patch";
-          hash = "sha256-3rsZ08bz2CxKpcwYWCCd6f7gJ22v9jl7Lg7JPnWz50A=";
-        };
-      }
-      ''
-        cp $src $out
-        substituteInPlace $out \
-          --replace-fail 'lomiritelephony' 'telephony'
-      ''
-    )
-  ];
-
-  postPatch =
-    ''
-      # Queries qmake for the QML installation path, which returns a reference to Qt5's build directory
-      # Patch out failure if QMake is not found, since we don't use it
-      substituteInPlace CMakeLists.txt \
-        --replace-fail "\''${QMAKE_EXECUTABLE} -query QT_INSTALL_QML" "echo $out/${qtbase.qtQmlPrefix}" \
-        --replace-fail 'QMAKE_EXECUTABLE STREQUAL "QMAKE_EXECUTABLE-NOTFOUND"' 'FALSE'
-
-    ''
-    + lib.optionalString finalAttrs.finalPackage.doCheck ''
-      substituteInPlace tests/common/dbus-services/CMakeLists.txt \
-        ${replaceDbusService telepathy-mission-control "org.freedesktop.Telepathy.MissionControl5.service"} \
-        ${replaceDbusService telepathy-mission-control "org.freedesktop.Telepathy.AccountManager.service"} \
-        ${replaceDbusService dconf "ca.desrt.dconf.service"}
-
-      substituteInPlace cmake/modules/GenerateTest.cmake \
-        --replace-fail '/usr/lib/dconf' '${lib.getLib dconf}/libexec' \
-        --replace-fail '/usr/lib/telepathy' '${lib.getLib telepathy-mission-control}/libexec'
-    '';
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    makeWrapper
-  ];
-
-  buildInputs = [
-    ayatana-indicator-messages
-    bash
-    dbus-glib
-    dbus
-    dconf
-    gettext
-    glib
-    libnotify
-    libphonenumber
-    libpulseaudio
-    libusermetrics
-    lomiri-history-service
-    lomiri-url-dispatcher
-    protobuf
-    (python3.withPackages (
-      ps: with ps; [
-        dbus-python
-        pygobject3
-      ]
-    ))
-    qtbase
-    qtdeclarative
-    qtfeedback
-    qtmultimedia
-    qtpim
-    telepathy
-    telepathy-glib
-    telepathy-mission-control
-  ];
-
-  nativeCheckInputs = [
-    dbus-test-runner
-    dconf
-    gnome-keyring
-    telepathy-mission-control
-    xvfb-run
-  ];
-
-  dontWrapQtApps = true;
-
-  cmakeFlags = [
-    # These rely on libphonenumber reformatting inputs to certain results
-    # Seem to be broken for a small amount of numbers, maybe libphonenumber version change?
-    (lib.cmakeBool "SKIP_QML_TESTS" true)
-    (lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" (
-      lib.concatStringsSep ";" [
-        # Exclude tests
-        "-E"
-        (lib.strings.escapeShellArg "(${
-          lib.concatStringsSep "|" [
-            # Flaky, randomly failing to launch properly & stuck until test timeout
-            # https://gitlab.com/ubports/development/core/lomiri-telephony-service/-/issues/70
-            "^HandlerTest"
-            "^OfonoAccountEntryTest"
-            "^TelepathyHelperSetupTest"
-            "^AuthHandlerTest"
-            "^ChatManagerTest"
-            "^AccountEntryTest"
-            "^AccountEntryFactoryTest"
-            "^PresenceRequestTest"
-            "^CallEntryTest"
-          ]
-        })")
-      ]
-    ))
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString ([
-    "-I${lib.getDev telepathy-glib}/include/telepathy-1.0" # it's in telepathy-farstream's Requires.private, so it & its dependencies don't get pulled in
-    "-I${lib.getDev dbus-glib}/include/dbus-1.0" # telepathy-glib dependency
-    "-I${lib.getDev dbus}/include/dbus-1.0" # telepathy-glib dependency
-  ]);
-
-  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-
-  # Starts & talks to D-Bus services, breaks with parallelism
-  enableParallelChecking = false;
-
-  preCheck = ''
-    export QT_QPA_PLATFORM=minimal
-    export QT_PLUGIN_PATH=${
-      lib.makeSearchPathOutput "bin" qtbase.qtPluginPrefix [
-        qtbase
-        qtpim
-      ]
-    }
-  '';
-
-  postInstall = ''
-    patchShebangs $out/bin/{ofono-setup,phone-gsettings-migration.py}
-
-    # Still missing getprop from libhybris, we don't have it packaged (yet?)
-    wrapProgram $out/bin/ofono-setup \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          dbus
-          dconf
-          gettext
-          glib
-          telepathy-mission-control
-        ]
-      }
-
-    # These SystemD services are referenced by the installed D-Bus services, but not part of the installation. Why?
-    for service in telephony-service-{approver,indicator}; do
-      install -Dm644 ../debian/telephony-service."$service".user.service $out/lib/systemd/user/"$service".service
-
-      # ofono-setup.service would be provided by ubuntu-touch-session, we don't plan to package it
-      # Doesn't make sense to provide on non-Lomiri
-      substituteInPlace $out/lib/systemd/user/"$service".service \
-        --replace-fail '/usr' "$out" \
-        --replace-warn 'Requires=ofono-setup.service' "" \
-        --replace-warn 'After=ofono-setup.service' "" \
-        --replace-warn 'WantedBy=ayatana-indicators.target' 'WantedBy=lomiri-indicators.target'
-    done
-
-    # Parses the call & SMS indicator desktop files & tries to find its own executable in PATH
-    wrapProgram $out/bin/telephony-service-indicator \
-      --prefix PATH : "$out/bin"
-  '';
-
-  passthru = {
-    ayatana-indicators = {
-      telephony-service-indicator = [ "lomiri" ];
-    };
-    tests.vm = nixosTests.ayatana-indicators;
-    updateScript = gitUpdater { };
-  };
-
-  meta = {
-    description = "Backend dispatcher service for various mobile phone related operations";
-    homepage = "https://gitlab.com/ubports/development/core/telephony-service";
-    changelog = "https://gitlab.com/ubports/development/core/telephony-service/-/blob/${finalAttrs.version}/ChangeLog";
-    license = lib.licenses.gpl3Only;
-    maintainers = lib.teams.lomiri.members;
-    platforms = lib.platforms.linux;
-  };
-})
