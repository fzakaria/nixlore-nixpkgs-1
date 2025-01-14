From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] am32-config-tool: init at 0-unstable-2024-12-29
Date: Tue, 14 Jan 2025 19:18:23 +0000
Message-ID: <373815.patch.aef1306e611d@nixpkgs.nixlore.dev>
In-Reply-To: <373815@nixpkgs.nixlore.dev>
References: <373815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373815/commits/aef1306e611d923f3abe681cd2e8feb2e4f88c05
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/am32-config-tool/logo.nix    | 34 ++++++++
 pkgs/by-name/am/am32-config-tool/package.nix | 81 ++++++++++++++++++++
 2 files changed, 115 insertions(+)
 create mode 100644 pkgs/by-name/am/am32-config-tool/logo.nix
 create mode 100644 pkgs/by-name/am/am32-config-tool/package.nix

diff --git a/pkgs/by-name/am/am32-config-tool/logo.nix b/pkgs/by-name/am/am32-config-tool/logo.nix
new file mode 100644
index 000000000000..9b963548f56f
--- /dev/null
+++ b/pkgs/by-name/am/am32-config-tool/logo.nix
@@ -0,0 +1,34 @@
+{
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  name = "am32-logo.svg";
+
+  src = fetchFromGitHub {
+    owner = "am32-firmware";
+    repo = "am32-configurator";
+    rev = "9cf7a8434b22d2d0d941c96fca1e3ed0661d2936";
+    hash = "sha256-szlPKuVZldIV+J0o4a6SBOPEVvCnA9EaNuzW0uKAeRU=";
+  };
+
+  # Apply styling like how it's displayed at https://am32.ca/
+  # Note: not exact, as the rounding radius depends on the browser default font size (why do you do this to me?!?!)
+  postPatch = ''
+    width=$(sed -n 's/.*width="\([0-9]\+\)".*/\1/p' assets/icons/am32-logo.svg)
+    rx=$(( width * 16 / 180 ))
+    sed -i -z "s|\(<svg[^>]*>\)|\1<rect width='100%' height='100%' fill='#991b1b' rx='$rx' ry='$rx'/>|" assets/icons/am32-logo.svg
+  '';
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    cp assets/icons/am32-logo.svg $out
+
+    runHook postInstall
+  '';
+})
diff --git a/pkgs/by-name/am/am32-config-tool/package.nix b/pkgs/by-name/am/am32-config-tool/package.nix
new file mode 100644
index 000000000000..f1dd0e20f110
--- /dev/null
+++ b/pkgs/by-name/am/am32-config-tool/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  fetchFromGitHub,
+  makeDesktopItem,
+  copyDesktopItems,
+  librsvg,
+  qmake ? qt6.qmake,
+  wrapQtAppsHook ? qt6.wrapQtAppsHook,
+  qtbase ? qt6.qtbase,
+  qtserialport ? qt6.qtserialport,
+  nix-update-script,
+  qt6,
+}:
+
+stdenv.mkDerivation {
+  pname = "am32-config-tool";
+  version = "0-unstable-2024-12-29";
+
+  src = fetchFromGitHub {
+    owner = "am32-firmware";
+    repo = "ConfigTool";
+    rev = "3dc3b25b17c88a30e147c1c7c15279c586b6f3fa";
+    hash = "sha256-bADGdIe1Mw/j/Vh7/ecuEloOyMlietUMLEHltt101dQ=";
+  };
+
+  # Replace hardcoded install path
+  postPatch = ''
+    substituteInPlace SerialPortConnector.pro \
+      --replace-fail '/opt/$''${TARGET}/bin' "$out/bin"
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  separateDebugInfo = true;
+  nativeBuildInputs = [
+    qmake
+    wrapQtAppsHook
+    copyDesktopItems
+    librsvg # For converting the svg logo to png
+  ];
+  buildInputs = [
+    qtbase
+    qtserialport
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "AM32 Configurator";
+      exec = "SerialPortConnector";
+      icon = "am32";
+      desktopName = "AM32 Configurator";
+      comment = "AM32 Offline Configuration Tool";
+      categories = [ "Development" ];
+    })
+  ];
+
+  qmakeFlags = [
+    "./SerialPortConnector.pro"
+  ];
+
+  logo = callPackage ./logo.nix { };
+
+  postInstall = ''
+    mkdir -p $out/share/pixmaps
+    rsvg-convert -w 256 -h 256 -o $out/share/pixmaps/am32.png $logo
+    cp $logo $out/share/pixmaps/am32.svg
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "AM32 Offline Configuration Tool";
+    homepage = "https://github.com/am32-firmware/ConfigTool";
+    mainProgram = "SerialPortConnector";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+}
