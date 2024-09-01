From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitify: init at 5.16.1
Date: Sun, 01 Sep 2024 04:59:52 +0000
Message-ID: <338744.patch.1e44a426213f@nixpkgs.nixlore.dev>
In-Reply-To: <338744@nixpkgs.nixlore.dev>
References: <338744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338744/commits/1e44a426213f8b986493af7a002de9036c991353
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitify/package.nix | 113 +++++++++++++++++++++++++++++
 1 file changed, 113 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitify/package.nix

diff --git a/pkgs/by-name/gi/gitify/package.nix b/pkgs/by-name/gi/gitify/package.nix
new file mode 100644
index 000000000000..ae2d4cfdb7cc
--- /dev/null
+++ b/pkgs/by-name/gi/gitify/package.nix
@@ -0,0 +1,113 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pnpm,
+  nodejs,
+  electron,
+  makeDesktopItem,
+  copyDesktopItems,
+  imagemagick,
+  makeWrapper,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gitify";
+  version = "5.16.1";
+
+  src = fetchFromGitHub {
+    owner = "gitify-app";
+    repo = "gitify";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-mTe3Nl0ZxUfzS06oETOh/gdcjVWeXSoyXmvKKHJ2rVw=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm.configHook
+    copyDesktopItems
+    imagemagick
+    makeWrapper
+  ];
+
+  pnpmDeps = pnpm.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-xgS7MaiILErKHCSI/f2lQif8Hf3RPQEC/DGGGmOBRzk=";
+  };
+
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
+
+  postPatch = ''
+    substituteInPlace package.json \
+      --replace-fail '"Emmanouil Konstantinidis (3YP8SXP3BF)"' null \
+      --replace-fail '"scripts/notarize.js"' null
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    # electronDist needs to be modifiable on Darwin
+    cp -r ${electron.dist} electron-dist
+    chmod -R u+w electron-dist
+
+    pnpm build
+    pnpm exec electron-builder \
+        --dir \
+        -c.electronDist=electron-dist \
+        -c.electronVersion="${electron.version}" \
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    ${
+      if stdenv.hostPlatform.isDarwin then
+        ''
+          mkdir -p $out/Applications
+          cp -r dist/mac*/Gitify.app $out/Applications
+          makeWrapper $out/Applications/Gitify.app/Contents/MacOS/gitify $out/bin/gitify
+        ''
+      else
+        ''
+          mkdir -p $out/share/gitify
+          cp -r dist/*-unpacked/{locales,resources{,.pak}} $out/share/gitify
+
+          mkdir -p $out/share/icons/hicolor/256x256/apps
+          magick assets/images/app-icon.ico $out/share/icons/hicolor/256x256/apps/gitify.png
+
+          makeWrapper ${lib.getExe electron} $out/bin/gitify \
+              --add-flags $out/share/gitify/resources/app.asar \
+              --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
+              --inherit-argv0
+        ''
+    }
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "gitify";
+      desktopName = "Gitify";
+      exec = "gitify %U";
+      icon = "gitify";
+      comment = "GitHub Notifications on your menu bar.";
+      categories = [ "Development" ];
+      startupWMClass = "Gitify";
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://www.gitify.io/";
+    changelog = "https://github.com/gitify-app/gitify/releases/tag/v${finalAttrs.version}";
+    description = "GitHub Notifications on your menu bar";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pineapplehunter ];
+    platforms = lib.platforms.all;
+  };
+})
