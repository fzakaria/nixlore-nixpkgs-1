From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ayatana-indicator-keyboard: init at 24.7.0
Date: Tue, 16 Apr 2024 19:41:32 +0000
Message-ID: <304614.patch.017e9cca9db6@nixpkgs.nixlore.dev>
In-Reply-To: <304614@nixpkgs.nixlore.dev>
References: <304614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304614/commits/017e9cca9db6193348848367c29185f85302bee2
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ayatana-indicators.nix            |  1 +
 .../ay/ayatana-indicator-keyboard/package.nix | 96 +++++++++++++++++++
 2 files changed, 97 insertions(+)
 create mode 100644 pkgs/by-name/ay/ayatana-indicator-keyboard/package.nix

diff --git a/nixos/tests/ayatana-indicators.nix b/nixos/tests/ayatana-indicators.nix
index 12223e52a0c5..dc8b8a378622 100644
--- a/nixos/tests/ayatana-indicators.nix
+++ b/nixos/tests/ayatana-indicators.nix
@@ -36,6 +36,7 @@ in
             ayatana-indicator-bluetooth
             ayatana-indicator-datetime
             ayatana-indicator-display
+            ayatana-indicator-keyboard
             ayatana-indicator-messages
             ayatana-indicator-power
             ayatana-indicator-session
diff --git a/pkgs/by-name/ay/ayatana-indicator-keyboard/package.nix b/pkgs/by-name/ay/ayatana-indicator-keyboard/package.nix
new file mode 100644
index 000000000000..557afcecdb68
--- /dev/null
+++ b/pkgs/by-name/ay/ayatana-indicator-keyboard/package.nix
@@ -0,0 +1,96 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  gitUpdater,
+  nixosTests,
+  accountsservice,
+  cmake,
+  glib,
+  intltool,
+  libayatana-common,
+  libX11,
+  libxkbcommon,
+  libxklavier,
+  lomiri,
+  pkg-config,
+  systemd,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ayatana-indicator-keyboard";
+  version = "24.7.0";
+
+  src = fetchFromGitHub {
+    owner = "AyatanaIndicators";
+    repo = "ayatana-indicator-keyboard";
+    rev = finalAttrs.version;
+    hash = "sha256-W7AvSU2k1vCz6drnm7MDTUNC1irljXjgnFsprYxKAg0=";
+  };
+
+  postPatch = ''
+    substituteInPlace data/CMakeLists.txt \
+      --replace-fail 'pkg_get_variable(SYSTEMD_USER_DIR systemd systemduserunitdir)' 'pkg_get_variable(SYSTEMD_USER_DIR systemd systemduserunitdir DEFINE_VARIABLES prefix=''${CMAKE_INSTALL_PREFIX})' \
+      --replace-fail 'XDG_AUTOSTART_DIR "/etc' 'XDG_AUTOSTART_DIR "''${CMAKE_INSTALL_FULL_SYSCONFDIR}'
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    intltool
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    accountsservice
+    lomiri.cmake-extras
+    glib
+    libayatana-common
+    libX11
+    libxkbcommon
+    libxklavier
+    systemd
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "GSETTINGS_LOCALINSTALL" true)
+    (lib.cmakeBool "GSETTINGS_COMPILE" true)
+  ];
+
+  # dlopens different libraries for DE-specific behaviour
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : "$out/lib"
+    )
+  '';
+
+  passthru = {
+    ayatana-indicators = {
+      ayatana-indicator-keyboard = [
+        "ayatana"
+        "lomiri"
+      ];
+    };
+    tests.vm = nixosTests.ayatana-indicators;
+    updateScript = gitUpdater { };
+  };
+
+  meta = {
+    description = "Ayatana Indicator Keyboard Applet";
+    longDescription = ''
+      A keyboard indicator, which should show as an
+      icon in the top panel of indicator-aware desktop environments.
+
+      It can be used to switch key layouts or languages, and helps the user
+      identifying which layouts are currently in use.
+    '';
+    homepage = "https://github.com/AyatanaIndicators/ayatana-indicator-keyboard";
+    changelog = "https://github.com/AyatanaIndicators/ayatana-indicator-keyboard/blob/${finalAttrs.version}/ChangeLog";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ OPNA2608 ];
+    platforms = lib.platforms.linux;
+  };
+})
