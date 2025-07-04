From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bongocat: init at 0.6.2
Date: Fri, 04 Jul 2025 09:30:31 +0000
Message-ID: <422358.patch.dc45a9c7c449@nixpkgs.nixlore.dev>
In-Reply-To: <422358@nixpkgs.nixlore.dev>
References: <422358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422358/commits/dc45a9c7c4490a378e868e2fc4ab3945ff0ed5d5
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bongocat/package.nix | 124 +++++++++++++++++++++++++++
 1 file changed, 124 insertions(+)
 create mode 100644 pkgs/by-name/bo/bongocat/package.nix

diff --git a/pkgs/by-name/bo/bongocat/package.nix b/pkgs/by-name/bo/bongocat/package.nix
new file mode 100644
index 000000000000..5d3bc7582401
--- /dev/null
+++ b/pkgs/by-name/bo/bongocat/package.nix
@@ -0,0 +1,124 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  cargo-tauri,
+  nodejs,
+  pnpm_9,
+  pkg-config,
+  libayatana-appindicator,
+  glib,
+  gtk3,
+  webkitgtk_4_1,
+  wrapGAppsHook3,
+  glib-networking,
+  cacert,
+  libXtst,
+  xdg-utils,
+  jq,
+  makeWrapper,
+  writableTmpDirAsHomeHook,
+  makeDesktopItem,
+  copyDesktopItems,
+}:
+let
+  gappsWrapper = lib.optionalString stdenv.hostPlatform.isLinux "''\${gappsWrapperArgs[@]}";
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "bongocat";
+  version = "0.6.2";
+
+  src = fetchFromGitHub {
+    owner = "ayangweb";
+    repo = "BongoCat";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-k9RHO0t81AUV5I18EGfAUY7G/MgYyWHjoJVm+Of0oMc=";
+  };
+
+  pnpmDeps = pnpm_9.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    fetcherVersion = 1;
+    hash = "sha256-NI0kyXlARPjpSgmlDq8WiSBdd8WAh0c7TiskHQE1VGI=";
+  };
+
+  cargoHash = "sha256-8vU70ZIMTaypNhomest8u8wWBexXslF1lITY3bmPjTM=";
+
+  buildAndTestSubdir = "src-tauri";
+
+  nativeBuildInputs =
+    [
+      cargo-tauri.hook
+      nodejs
+      pnpm_9.configHook
+      pkg-config
+      xdg-utils
+      jq
+      makeWrapper
+      writableTmpDirAsHomeHook
+      copyDesktopItems
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      wrapGAppsHook3
+    ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    glib-networking
+    glib
+    gtk3
+    webkitgtk_4_1
+    libayatana-appindicator
+    cacert
+    libXtst
+  ];
+
+  postPatch = ''
+    jq '.bundle.createUpdaterArtifacts = false' src-tauri/tauri.conf.json \
+      > tmp.json && mv tmp.json src-tauri/tauri.conf.json
+  '';
+
+  preBuild = ''
+    pnpm install --frozen-lockfile
+    pnpm run build:icon
+    pnpm run build:vite
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "${finalAttrs.pname}";
+      exec = "bongocat";
+      icon = "bongocat";
+      desktopName = "BongoCat";
+      comment = "Desktop mascot app featuring animated cat drummer";
+      categories = [ "Utility" ];
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 target/${stdenv.hostPlatform.config}/release/bongo-cat $out/libexec/bongocat
+    install -Dm644 src-tauri/icons/32x32.png $out/share/icons/hicolor/32x32/apps/bongocat.png
+
+    mkdir -p $out/usr/lib/BongoCat/assets
+    cp -r src-tauri/assets/* $out/usr/lib/BongoCat/assets/
+
+    makeWrapper $out/libexec/bongocat $out/bin/bongocat \
+      ${gappsWrapper} \
+      --set APPDIR $out \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libayatana-appindicator ]}
+
+    runHook postInstall
+  '';
+
+  dontWrapGApps = true;
+
+  meta = {
+    description = "Desktop mascot app featuring animated cat drummer";
+    homepage = "https://github.com/ayangweb/BongoCat";
+    mainProgram = "bongocat";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ lonerOrz ];
+  };
+})
