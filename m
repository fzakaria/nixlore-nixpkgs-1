From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freejoy-configurator-qt: init at 1.7.1b5
Date: Mon, 06 Jan 2025 20:44:52 +0000
Message-ID: <371548.patch.bf415d38d0bf@nixpkgs.nixlore.dev>
In-Reply-To: <371548@nixpkgs.nixlore.dev>
References: <371548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371548/commits/bf415d38d0bf114862389980ed5cfcac1494dd91
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fr/freejoy-configurator-qt/package.nix    | 72 +++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/fr/freejoy-configurator-qt/package.nix

diff --git a/pkgs/by-name/fr/freejoy-configurator-qt/package.nix b/pkgs/by-name/fr/freejoy-configurator-qt/package.nix
new file mode 100644
index 000000000000..da999f6c0f10
--- /dev/null
+++ b/pkgs/by-name/fr/freejoy-configurator-qt/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeDesktopItem,
+  copyDesktopItems,
+  systemd,
+  qt6,
+}:
+
+let
+  inherit (qt6)
+    qtbase
+    wrapQtAppsHook
+    qmake
+    ;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "freejoy-configurator-qt";
+  version = "1.7.1b5";
+
+  src = fetchFromGitHub {
+    owner = "FreeJoy-Team";
+    repo = "FreeJoyConfiguratorQt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WlSBnUQb986tMFx0H/yXpW1Eb1kgUGujfgN+bZYh4ug=";
+  };
+
+  # Replace hardcoded bin path
+  postPatch = ''
+    substituteInPlace src/src.pro \
+      --replace-fail '/opt/$''${TARGET}/bin' "$out/bin"
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  separateDebugInfo = true;
+  nativeBuildInputs = [
+    wrapQtAppsHook
+    qmake
+    copyDesktopItems
+  ];
+  buildInputs = [
+    qtbase
+  ]
+  ++ lib.optionals stdenv.isLinux [ systemd ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "FreeJoy Configurator";
+      exec = "FreeJoyQt";
+      icon = "freejoy-configurator";
+      desktopName = "FreeJoy Configurator";
+      comment = "FreeJoy Configuration Tool";
+      categories = [ "Development" ];
+    })
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share/pixmaps
+    cp $src/src/Images/icon.png $out/share/pixmaps/freejoy-configurator.png
+  '';
+
+  meta = {
+    description = "Graphical utility to configure and set up FreeJoy controllers";
+    homepage = "https://github.com/FreeJoy-Team/FreeJoyConfiguratorQt";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "FreeJoyQt";
+    maintainers = with lib.maintainers; [ pandapip1 ];
+    platforms = lib.platforms.unix;
+  };
+})
