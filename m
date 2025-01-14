From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appium-inspector: init at 2024.12.1
Date: Tue, 14 Jan 2025 09:15:55 +0000
Message-ID: <373677.patch.b4e1783a4879@nixpkgs.nixlore.dev>
In-Reply-To: <373677@nixpkgs.nixlore.dev>
References: <373677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373677/commits/b4e1783a48795353f8683c7e6e0a1f176e7e2cde
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 98fdeec1614acab1c15cd878300e6bd61c9c4af5)
---
 pkgs/by-name/ap/appium-inspector/package.nix | 87 ++++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/ap/appium-inspector/package.nix

diff --git a/pkgs/by-name/ap/appium-inspector/package.nix b/pkgs/by-name/ap/appium-inspector/package.nix
new file mode 100644
index 000000000000..ac17e91e8eb6
--- /dev/null
+++ b/pkgs/by-name/ap/appium-inspector/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  buildNpmPackage,
+  copyDesktopItems,
+  electron_33,
+  fetchFromGitHub,
+  makeDesktopItem,
+  makeWrapper,
+  nix-update-script,
+}:
+
+let
+  electron = electron_33;
+  version = "2024.12.1";
+in
+
+buildNpmPackage {
+  pname = "appium-inspector";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "appium";
+    repo = "appium-inspector";
+    tag = "v${version}";
+    hash = "sha256-O2rBODsZuW6M3dM1zL2TVTPxnTPaReD+yOyBLywnxIU=";
+  };
+
+  npmDepsHash = "sha256-RhRa0VgEfVv9kW+EY7yhmm6k/waYAVcvom55xUbfhDs=";
+  npmFlags = [ "--ignore-scripts" ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    npm run build:electron
+    npm exec electron-builder -- \
+      --dir \
+      -c.electronDist=${electron.dist} \
+      -c.electronVersion=${electron.version}
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/share/appium-inspector"
+    cp -r release/*-unpacked/resources "$out/share/appium-inspector/"
+
+    makeWrapper '${electron}/bin/electron' "$out/bin/appium-inspector" \
+      --add-flags "$out/share/appium-inspector/resources/app.asar" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --set NODE_ENV production
+
+    install -m 444 -D 'app/common/renderer/assets/images/icon.png' \
+      $out/share/icons/hicolor/512x512/apps/appium-inspector.png
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "appium-inspector";
+      exec = "appium-inspector";
+      desktopName = "Appium Inspector";
+      comment = "A GUI inspector for mobile apps and more, powered by a (separately installed) Appium server";
+      categories = [ "Development" ];
+      icon = "appium-inspector";
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "GUI inspector for the appium UI automation tool";
+    homepage = "https://appium.github.io/appium-inspector";
+    changelog = "https://github.com/appium/appium-inspector/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    mainProgram = "appium-inspector";
+    maintainers = with lib.maintainers; [ marie ];
+    inherit (electron.meta) platforms;
+  };
+}
