From: "goatastronaut0212" <goatastronaut0212@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remotegamepad: init at 0-unstable-2025-03-27
Date: Sun, 02 Feb 2025 15:30:10 +0000
Message-ID: <378852.patch.ff4d030ee096@nixpkgs.nixlore.dev>
In-Reply-To: <378852@nixpkgs.nixlore.dev>
References: <378852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378852/commits/ff4d030ee09687353b215a362f876f5295d4d54c
X-GitHub-Login: goatastronaut0212
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remotegamepad/package.nix | 68 +++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/re/remotegamepad/package.nix

diff --git a/pkgs/by-name/re/remotegamepad/package.nix b/pkgs/by-name/re/remotegamepad/package.nix
new file mode 100644
index 000000000000..44013a5f334c
--- /dev/null
+++ b/pkgs/by-name/re/remotegamepad/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  makeDesktopItem,
+  copyDesktopItems,
+  wrapGAppsHook3,
+  cairo,
+  libxcrypt-legacy,
+}:
+
+stdenv.mkDerivation {
+  pname = "remotegamepad";
+  version = "0-unstable-2025-03-27";
+  src = fetchurl {
+    url = "https://archive.org/download/remotegamepad_amd64.tar_20250327/remotegamepad_amd64.tar.gz";
+    hash = "sha256-nZ/oStf/vsw2lD1rDscvZTDDi1ID4QqZUEpZRVpnnjU=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    wrapGAppsHook3
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    cairo
+    libxcrypt-legacy
+  ];
+
+  sourceRoot = ".";
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "Remote Gamepad";
+      exec = "remotegamepad";
+      icon = "remotegamepad";
+      desktopName = "Remote Gamepad";
+      genericName = "Remote Gamepad";
+      categories = [ "Game" ];
+      terminal = false;
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -m 755 -D remotegamepad $out/bin/remotegamepad
+    install -m 644 -D 60-remotegamepad.rules $out/lib/udev/rules.d/60-remotegamepad.rules
+    install -m 644 -D icon.png $out/share/icons/hicolor/256x256/apps/remotegamepad.png
+
+    cp -r notices $out/bin
+    cp -r icon.png $out/bin
+
+    runHook postInstal
+  '';
+
+  meta = {
+    description = "Use your phone as a gamepad for your PC";
+    homepage = "https://remotegamepad.com/";
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ astronaut0212 ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "remotegamepad";
+  };
+}
