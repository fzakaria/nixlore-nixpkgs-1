From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiny-rdm: init at 1.2.3
Date: Sun, 13 Apr 2025 14:48:11 +0000
Message-ID: <398390.patch.cdc85f24171a@nixpkgs.nixlore.dev>
In-Reply-To: <398390@nixpkgs.nixlore.dev>
References: <398390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398390/commits/cdc85f24171a41a4e4b7ed4ba9ce5d0493c3a40a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiny-rdm/package.nix | 101 +++++++++++++++++++++++++++
 1 file changed, 101 insertions(+)
 create mode 100644 pkgs/by-name/ti/tiny-rdm/package.nix

diff --git a/pkgs/by-name/ti/tiny-rdm/package.nix b/pkgs/by-name/ti/tiny-rdm/package.nix
new file mode 100644
index 000000000000..17b95f7dbdeb
--- /dev/null
+++ b/pkgs/by-name/ti/tiny-rdm/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  npmHooks,
+  nodejs,
+  wails,
+  webkitgtk_4_0,
+  pkg-config,
+  libsoup_3,
+  copyDesktopItems,
+  makeDesktopItem,
+  autoPatchelfHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "tiny-rdm";
+  version = "1.2.3";
+
+  src = fetchFromGitHub {
+    owner = "tiny-craft";
+    repo = "tiny-rdm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7e+thMIEYmPHJAePJdEQo1q/Zzf+iKPhlkqrrr2O9iE=";
+  };
+
+  postPatch = ''
+    substituteInPlace frontend/src/App.vue \
+      --replace-fail "prefStore.autoCheckUpdate" "false"
+  '';
+
+  vendorHash = "sha256-LWa0eZibFc7bXYMWgm+/awOaerd6kBrFpk/dDSGoKlE=";
+
+  env = {
+    CGO_ENABLED = 1;
+    npmDeps = fetchNpmDeps {
+      src = "${finalAttrs.src}/frontend";
+      hash = "sha256-/kkLabtYXcipyiBpY2UFYBbbbNYHaFqYSNgLYiwErGc=";
+    };
+    npmRoot = "frontend";
+  };
+
+  nativeBuildInputs = [
+    wails
+    pkg-config
+    autoPatchelfHook
+    nodejs
+    npmHooks.npmConfigHook
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    webkitgtk_4_0
+    libsoup_3
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    wails build -m -trimpath -devtools -tags webkit2_40 -o tiny-rdm
+
+    runHook postBuild
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "tiny-rdm";
+      exec = "tiny-rdm %U";
+      icon = "tiny-rdm";
+      type = "Application";
+      terminal = false;
+      desktopName = "Tiny RDM";
+      startupWMClass = "tinyrdm";
+      categories = [ "Office" ];
+      mimeTypes = [ "x-scheme-handler/tinyrdm" ];
+      comment = "Tiny Redis Desktop Manager";
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm 0755 build/bin/tiny-rdm $out/bin/tiny-rdm
+    install -Dm 0644 frontend/src/assets/images/icon.png $out/share/pixmaps/tiny-rdm.png
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Modern, colorful, super lightweight Redis GUI client";
+    homepage = "https://github.com/tiny-craft/tiny-rdm";
+    mainProgram = "tiny-rdm";
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ emaryn ];
+    platforms = lib.platforms.linux;
+  };
+})
