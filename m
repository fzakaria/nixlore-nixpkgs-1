From: "rucadi" <ruben.cano96@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatsapp-electron: init at 1.1.1
Date: Tue, 03 Jun 2025 19:20:55 +0000
Message-ID: <413696.patch.09983006bff5@nixpkgs.nixlore.dev>
In-Reply-To: <413696@nixpkgs.nixlore.dev>
References: <413696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413696/commits/09983006bff5263ba2923131c32968fcdf664009
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: emaryn <197520219+emaryn@users.noreply.github.com>
---
 pkgs/by-name/wh/whatsapp-electron/icon.patch  | 13 +++
 pkgs/by-name/wh/whatsapp-electron/package.nix | 98 +++++++++++++++++++
 2 files changed, 111 insertions(+)
 create mode 100644 pkgs/by-name/wh/whatsapp-electron/icon.patch
 create mode 100644 pkgs/by-name/wh/whatsapp-electron/package.nix

diff --git a/pkgs/by-name/wh/whatsapp-electron/icon.patch b/pkgs/by-name/wh/whatsapp-electron/icon.patch
new file mode 100644
index 000000000000..7a110bb3c156
--- /dev/null
+++ b/pkgs/by-name/wh/whatsapp-electron/icon.patch
@@ -0,0 +1,13 @@
+diff --git a/src/index.js b/src/index.js
+index cf77b75..4ceb2da 100644
+--- a/src/index.js
++++ b/src/index.js
+@@ -14,7 +14,7 @@ class WhatsAppElectron
+ {
+ 	constructor() {
+ 		this.store    = new Store();
+-		this.baseIcon = isDev ? path.join(__dirname, "../assets/whatsapp-icon-512x512.png") : path.join(process.resourcesPath, "app.asar.unpacked/assets/whatsapp-icon-512x512.png");
++		this.baseIcon = isDev ? path.join(__dirname, "../assets/whatsapp-icon-512x512.png") : path.join(app.getAppPath(), "assets/whatsapp-icon-512x512.png");
+ 		this.isQuit   = false;
+ 
+ 		this.bounds = this.store.get("bounds");
diff --git a/pkgs/by-name/wh/whatsapp-electron/package.nix b/pkgs/by-name/wh/whatsapp-electron/package.nix
new file mode 100644
index 000000000000..33017c7e3d0c
--- /dev/null
+++ b/pkgs/by-name/wh/whatsapp-electron/package.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  fetchFromGitHub,
+  makeWrapper,
+  electron,
+  stdenv,
+  copyDesktopItems,
+  nodejs,
+  fetchNpmDeps,
+  makeDesktopItem,
+  npmHooks,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "whatsapp";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "dagmoller";
+    repo = "whatsapp-electron";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-i3rk/wAr2MtJqXv7Z9uG0YzIsvaxrDvcXsXQhDEmzxw=";
+  };
+
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-5AlnAtxiQDbJEbxthGT8DQhZG5tdkrFk0+47czalnlU=";
+  };
+
+  patches = [ ./icon.patch ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    nodejs
+    npmHooks.npmConfigHook
+  ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ copyDesktopItems ];
+
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
+
+  buildPhase = ''
+    runHook preBuild
+
+    npm install
+    ./node_modules/.bin/electron-builder \
+      --dir \
+      -c.electronDist=${if stdenv.hostPlatform.isDarwin then "." else electron.dist} \
+      -c.electronVersion=${electron.version}
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/share/whatsapp-electron"
+    cp -r dist/*-unpacked/{locales,resources{,.pak}} "$out/share/whatsapp-electron"
+
+    install -D assets/whatsapp-icon-512x512.png $out/share/pixmaps/whatsapp.png
+    install -D assets/whatsapp-icon-512x512.svg $out/share/icons/hicolor/scalable/apps/whatsapp.svg
+    runHook postInstall
+  '';
+
+  postFixup = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+    makeWrapper ${electron}/bin/electron $out/bin/whatsapp-electron \
+      --add-flags $out/share/whatsapp-electron/resources/app.asar \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
+      --set-default ELECTRON_IS_DEV 0 \
+      --inherit-argv0
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "com.github.dagmoller.whatsapp-electron";
+      exec = "whatsapp-electron %u";
+      icon = "whatsapp";
+      desktopName = "Whatsapp";
+      startupWMClass = "com.github.dagmoller.whatsapp-electron";
+      categories = [
+        "Network"
+        "InstantMessaging"
+      ];
+    })
+  ];
+
+  meta = {
+    description = "Electron wrapper around Whatsapp";
+    homepage = "https://github.com/dagmoller/whatsapp-electron";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [
+      rucadi
+    ];
+    mainProgram = "whatsapp-electron";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
