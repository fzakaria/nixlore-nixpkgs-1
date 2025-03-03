From: "nayeko" <nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thedesk: 24.2.1 -> 25.0.15
Date: Mon, 03 Mar 2025 00:49:05 +0000
Message-ID: <386528.patch.7f7912da65a0@nixpkgs.nixlore.dev>
In-Reply-To: <386528@nixpkgs.nixlore.dev>
References: <386528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386528/commits/7f7912da65a01f6f227f4859d8a25f3ea85731f4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thedesk/package.nix | 105 +++++++++++++++++-----------
 1 file changed, 65 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/th/thedesk/package.nix b/pkgs/by-name/th/thedesk/package.nix
index 7d91dd87ca17..5a9b616f92b5 100644
--- a/pkgs/by-name/th/thedesk/package.nix
+++ b/pkgs/by-name/th/thedesk/package.nix
@@ -1,69 +1,94 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  dpkg,
-  autoPatchelfHook,
+  fetchFromGitHub,
+  pnpm_9,
   makeWrapper,
-  electron,
-  alsa-lib,
-  gtk3,
-  libxshmfence,
-  libgbm,
-  nss,
+  electron_27,
+  nodejs_18,
+  makeDesktopItem,
+  copyDesktopItems,
+  nix-update-script,
+  commandLineArgs ? "",
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "thedesk";
-  version = "24.2.1";
+  version = "25.0.15";
 
-  src = fetchurl {
-    url = "https://github.com/cutls/TheDesk/releases/download/v${version}/${pname}_${version}_amd64.deb";
-    sha256 = "sha256-AdjygNnQ3qQB03cGcQ5EB0cY3XXWLrzfCqw/U8tq1Yo=";
+  src = fetchFromGitHub {
+    owner = "cutls";
+    repo = "thedesk-next";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-41uDThFA1U5cig9z5bCs4q50cNNs7Z7rz3bvFkdnWy0=";
+  };
+
+  pnpmDeps = pnpm_9.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-KVfkB54oj4DSDUQ2HxmDV9juIYt4+8mAfrbJtu/M3Is=";
   };
 
   nativeBuildInputs = [
-    dpkg
-    autoPatchelfHook
+    nodejs_18
+    pnpm_9.configHook
+    copyDesktopItems
     makeWrapper
   ];
 
-  buildInputs = [
-    alsa-lib
-    gtk3
-    libxshmfence
-    libgbm
-    nss
-  ];
+  buildPhase = ''
+    runHook preBuild
 
-  dontBuild = true;
-  dontConfigure = true;
+    cp -r node_modules/.pnpm/jsonfile@6.1.0/node_modules/jsonfile node_modules/jsonfile
+    cp -r node_modules/.pnpm/universalify@2.0.1/node_modules/universalify node_modules/universalify
+    cp -r node_modules/.pnpm/mkdirp@1.0.4/node_modules/mkdirp node_modules/mkdirp
+    cp -r node_modules/.pnpm/app-root-path@3.1.0/node_modules/app-root-path node_modules/app-root-path
+    pnpm run thirdparty
+    pnpm run build-renderer
+    pnpm run build-electron
+    pnpm exec electron-builder --linux --dir \
+      -c.electronDist="${electron_27}/libexec/electron" \
+      -c.electronVersion=${electron_27.version}
 
-  installPhase = ''
-    runHook preInstall
+    runHook postBuild
+  '';
 
-    mv usr $out
-    mv opt $out
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
-    # binary is not used and probably vulnerable to CVE(s)
-    rm $out/opt/TheDesk/thedesk
+  desktopItems = [
+    (makeDesktopItem {
+      name = "thedesk";
+      desktopName = "TheDesk";
+      exec = "thedesk %U";
+      terminal = false;
+      icon = "thedesk";
+      startupWMClass = "TheDesk";
+      categories = [ "Utility" ];
+    })
+  ];
 
-    substituteInPlace $out/share/applications/thedesk.desktop \
-      --replace '/opt/TheDesk' $out/bin
+  installPhase = ''
+    runHook preInstall
 
-    makeWrapper ${electron}/bin/electron $out/bin/thedesk \
-      --add-flags $out/opt/TheDesk/resources/app.asar
+    mkdir -p $out/lib/thedesk
+    cp -r dist/linux-unpacked/{resources,LICENSE*} $out/lib/thedesk
+    install -Dm644 assets/desk.png $out/share/pixmaps/thedesk.png
+    makeWrapper "${lib.getExe electron_27}" $out/bin/thedesk \
+      --inherit-argv0 \
+      --add-flags $out/lib/thedesk/resources/app.asar \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --add-flags ${lib.escapeShellArg commandLineArgs}
 
     runHook postInstall
   '';
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     description = "Mastodon/Misskey Client for PC";
     homepage = "https://thedesk.top";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.gpl3Only;
+    license = lib.licenses.gpl3Only;
     maintainers = [ ];
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux;
     mainProgram = "thedesk";
   };
-}
+})
