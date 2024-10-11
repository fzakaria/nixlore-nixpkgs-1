From: "Winston R. Milling" <Winston@Milli.ng>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] legcord: init at 1.0.0
Date: Fri, 11 Oct 2024 19:12:04 +0000
Message-ID: <347971.patch.b09274abf6c7@nixpkgs.nixlore.dev>
In-Reply-To: <347971@nixpkgs.nixlore.dev>
References: <347971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347971/commits/b09274abf6c7a65789c06935eefa1915ddb21413
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Legcord/Legcord/releases/tag/v1.0.0
---
 pkgs/by-name/le/legcord/package.nix | 84 +++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/le/legcord/package.nix

diff --git a/pkgs/by-name/le/legcord/package.nix b/pkgs/by-name/le/legcord/package.nix
new file mode 100644
index 000000000000..0dcad5b24399
--- /dev/null
+++ b/pkgs/by-name/le/legcord/package.nix
@@ -0,0 +1,84 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, pnpm
+, nodejs
+, electron_32
+, makeWrapper
+, copyDesktopItems
+, makeDesktopItem
+}:
+stdenv.mkDerivation rec {
+  pname = "legcord";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "Legcord";
+    repo = "Legcord";
+    rev = "v${version}";
+    hash = "sha256-/HwKxl3wiLSS7gmEQSddBkE2z1mmcexMgacUynLhdtg=";
+  };
+
+  nativeBuildInputs = [ pnpm.configHook nodejs makeWrapper copyDesktopItems ];
+
+  pnpmDeps = pnpm.fetchDeps {
+    inherit pname version src;
+    hash = "sha256-e6plwWf5eFaGsP3/cvIkGTV1nbcw8VRM30E5rwVX1RI=";
+  };
+
+  ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm build
+
+    npm exec electron-builder -- \
+      --dir \
+      -c.electronDist="${electron_32.dist}" \
+      -c.electronVersion="${electron_32.version}"
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/share/lib/legcord"
+    cp -r ./dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/legcord"
+
+    install -Dm644 "build/icon.png" "$out/share/icons/hicolor/256x256/apps/legcord.png"
+
+    makeShellWrapper "${lib.getExe electron_32}" "$out/bin/legcord" \
+      --add-flags "$out/share/lib/legcord/resources/app.asar" \
+      "''${gappsWrapperArgs[@]}" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
+      --set-default ELECTRON_IS_DEV 0 \
+      --inherit-argv0
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "legcord";
+      desktopName = "Legcord";
+      exec = "legcord %U";
+      icon = "legcord";
+      comment = meta.description;
+      categories = [ "Network" ];
+      startupWMClass = "Legcord";
+      terminal = false;
+    })
+  ];
+
+  meta = with lib; {
+    description = "Lightweight, alternative desktop client for Discord";
+    homepage = "https://legcord.app";
+    downloadPage = "https://github.com/Legcord/Legcord";
+    license = licenses.osl3;
+    maintainers = with maintainers; [ wrmilling water-sucks ];
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
+    mainProgram = "legcord";
+  };
+}
