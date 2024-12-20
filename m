From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] {synergy,synergyWithoutGUI}: drop
Date: Fri, 20 Dec 2024 16:25:47 +0000
Message-ID: <366863.patch.41a12d5b299b@nixpkgs.nixlore.dev>
In-Reply-To: <366863@nixpkgs.nixlore.dev>
References: <366863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366863/commits/41a12d5b299b067edf70e337d48e53b780ae2f35
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

synergy upstream repository was deleted
---
 .../synergy/darwin-non-static-openssl.patch   |  14 --
 pkgs/applications/misc/synergy/default.nix    | 164 ------------------
 pkgs/top-level/aliases.nix                    |   2 +
 pkgs/top-level/all-packages.nix               |   7 -
 4 files changed, 2 insertions(+), 185 deletions(-)
 delete mode 100644 pkgs/applications/misc/synergy/darwin-non-static-openssl.patch
 delete mode 100644 pkgs/applications/misc/synergy/default.nix

diff --git a/pkgs/applications/misc/synergy/darwin-non-static-openssl.patch b/pkgs/applications/misc/synergy/darwin-non-static-openssl.patch
deleted file mode 100644
index b886f51e725f..000000000000
--- a/pkgs/applications/misc/synergy/darwin-non-static-openssl.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 63764a75..46db60f4 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -339,9 +339,6 @@ endif()
- # Apple has to use static libraries because
- # "Use of the Apple-provided OpenSSL libraries by apps is strongly discouraged."
- # https://developer.apple.com/library/archive/documentation/Security/Conceptual/cryptoservices/SecureNetworkCommunicationAPIs/SecureNetworkCommunicationAPIs.html
--if(APPLE OR DEFINED ENV{SYNERGY_STATIC_OPENSSL})
--    set(OPENSSL_USE_STATIC_LIBS TRUE)
--endif()
- find_package(OpenSSL REQUIRED)
-
- #
diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
deleted file mode 100644
index df841710a11c..000000000000
--- a/pkgs/applications/misc/synergy/default.nix
+++ /dev/null
@@ -1,164 +0,0 @@
-{
-  withGUI ? true,
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  wrapQtAppsHook,
-
-  cmake,
-  openssl,
-  pcre,
-  util-linux,
-  libselinux,
-  libsepol,
-  pkg-config,
-  gdk-pixbuf,
-  libnotify,
-  qttools,
-  libICE,
-  libSM,
-  libX11,
-  libxkbfile,
-  libXi,
-  libXtst,
-  libXrandr,
-  libXinerama,
-  xkeyboardconfig,
-  xinput,
-  avahi-compat,
-
-  # MacOS / darwin
-  ApplicationServices,
-  Carbon,
-  Cocoa,
-  CoreServices,
-  ScreenSaver,
-  UserNotifications,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "synergy";
-  version = "1.14.6.19-stable";
-
-  src = fetchFromGitHub {
-    owner = "symless";
-    repo = "synergy-core";
-    rev = version;
-    hash = "sha256-0QqklfSsvcXh7I2jaHk82k0nY8gQOj9haA4WOjGqBqY=";
-    fetchSubmodules = true;
-  };
-
-  patches = [
-    # Without this OpenSSL from nixpkgs is not detected
-    ./darwin-non-static-openssl.patch
-  ];
-
-  postPatch =
-    ''
-      substituteInPlace src/gui/src/SslCertificate.cpp \
-        --replace 'kUnixOpenSslCommand[] = "openssl";' 'kUnixOpenSslCommand[] = "${openssl}/bin/openssl";'
-    ''
-    + lib.optionalString stdenv.hostPlatform.isLinux ''
-      substituteInPlace src/lib/synergy/unix/AppUtilUnix.cpp \
-        --replace "/usr/share/X11/xkb/rules/evdev.xml" "${xkeyboardconfig}/share/X11/xkb/rules/evdev.xml"
-    '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ] ++ lib.optional withGUI wrapQtAppsHook;
-
-  buildInputs =
-    [
-      qttools # Used for translations even when not building the GUI
-      openssl
-      pcre
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      ApplicationServices
-      Carbon
-      Cocoa
-      CoreServices
-      ScreenSaver
-      UserNotifications
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      util-linux
-      libselinux
-      libsepol
-      libICE
-      libSM
-      libX11
-      libXi
-      libXtst
-      libXrandr
-      libXinerama
-      libxkbfile
-      xinput
-      avahi-compat
-      gdk-pixbuf
-      libnotify
-    ];
-
-  # Silences many warnings
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-inconsistent-missing-override";
-
-  cmakeFlags =
-    lib.optional (!withGUI) "-DSYNERGY_BUILD_LEGACY_GUI=OFF"
-    # NSFilenamesPboardType is deprecated in 10.14+
-    ++ lib.optional stdenv.hostPlatform.isDarwin "-DCMAKE_OSX_DEPLOYMENT_TARGET=${
-      if stdenv.hostPlatform.isAarch64 then "10.13" else stdenv.hostPlatform.darwinSdkVersion
-    }";
-
-  doCheck = true;
-
-  checkPhase =
-    ''
-      runHook preCheck
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      # filter out tests failing with sandboxing on darwin
-      export GTEST_FILTER=-ServerConfigTests.serverconfig_will_deem_equal_configs_with_same_cell_names:NetworkAddress.hostname_valid_parsing
-    ''
-    + ''
-      bin/unittests
-      runHook postCheck
-    '';
-
-  installPhase =
-    ''
-      runHook preInstall
-
-      mkdir -p $out/bin
-      cp bin/{synergyc,synergys,synergyd,syntool} $out/bin/
-    ''
-    + lib.optionalString withGUI ''
-      cp bin/synergy $out/bin/
-    ''
-    + lib.optionalString stdenv.hostPlatform.isLinux ''
-      mkdir -p $out/share/{applications,icons/hicolor/scalable/apps}
-      cp ../res/synergy.svg $out/share/icons/hicolor/scalable/apps/
-      substitute ../res/synergy.desktop $out/share/applications/synergy.desktop \
-        --replace "/usr/bin" "$out/bin"
-    ''
-    + lib.optionalString (stdenv.hostPlatform.isDarwin && withGUI) ''
-      mkdir -p $out/Applications
-      cp -r bundle/Synergy.app $out/Applications
-      ln -s $out/bin $out/Applications/Synergy.app/Contents/MacOS
-    ''
-    + ''
-      runHook postInstall
-    '';
-
-  dontWrapQtApps = lib.optional (!withGUI) true;
-
-  meta = with lib; {
-    description = "Share one mouse and keyboard between multiple computers";
-    homepage = "https://symless.com/synergy";
-    changelog = "https://github.com/symless/synergy-core/blob/${version}/ChangeLog";
-    mainProgram = lib.optionalString (!withGUI) "synergyc";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ talyz ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 07f24b38e6c6..01b6e729f1d4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1269,6 +1269,8 @@ mapAliases {
   sync = taler-sync; # Added 2024-09-04
   syncthing-cli = throw "'syncthing-cli' has been renamed to/replaced by 'syncthing'"; # Converted to throw 2024-10-17
   syncthingtray-qt6 = syncthingtray; # Added 2024-03-06
+  synergy = throw "'synergy' has been removed from nixpkgs, as the repository is deleted"; # Added 2024-12-20
+  synergyWithoutGUI = throw "'synergyWithoutGUI' has been removed from nixpkgs, as the repository is deleted"; # Added 2024-12-20
 
   ### T ###
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c83fa3e94c3..7357d1732b82 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15533,13 +15533,6 @@ with pkgs;
     systemdSupport = true;
   };
 
-  synergy = libsForQt5.callPackage ../applications/misc/synergy {
-    stdenv = if stdenv.hostPlatform.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;
-    inherit (darwin.apple_sdk_11_0.frameworks) ApplicationServices Carbon Cocoa CoreServices ScreenSaver UserNotifications;
-  };
-
-  synergyWithoutGUI = synergy.override { withGUI = false; };
-
   tabbed = callPackage ../applications/window-managers/tabbed {
     # if you prefer a custom config, write the config.h in tabbed.config.h
     # and enable
