From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayvr-dashboard: init at 0.3.5
Date: Sun, 23 Feb 2025 13:33:46 +0000
Message-ID: <384514.patch.f514ce3fb5e2@nixpkgs.nixlore.dev>
In-Reply-To: <384514@nixpkgs.nixlore.dev>
References: <384514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384514/commits/f514ce3fb5e275d58613ee3c0af07866ef0311fa
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: nanoyaki <hanakretzer@gmail.com>
Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/wa/wayvr-dashboard/package.nix | 83 +++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/wa/wayvr-dashboard/package.nix

diff --git a/pkgs/by-name/wa/wayvr-dashboard/package.nix b/pkgs/by-name/wa/wayvr-dashboard/package.nix
new file mode 100644
index 000000000000..ba67b89c900f
--- /dev/null
+++ b/pkgs/by-name/wa/wayvr-dashboard/package.nix
@@ -0,0 +1,83 @@
+# SPDX-FileCopyrightText: 2025 Hana Kretzer <hanakretzer@gmail.com>
+#
+# SPDX-License-Identifier: MIT
+{
+  alsa-lib,
+  cargo-tauri,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  gdk-pixbuf,
+  glib,
+  lib,
+  librsvg,
+  nodejs,
+  npmHooks,
+  openssl,
+  pkg-config,
+  pulseaudio,
+  rustPlatform,
+  webkitgtk_4_1,
+  wrapGAppsHook4,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "wayvr-dashboard";
+  version = "0.3.5";
+
+  src = fetchFromGitHub {
+    owner = "olekolek1000";
+    repo = "wayvr-dashboard";
+    tag = version;
+    hash = "sha256-C23O9EFOpGwamJuKjluBAMFF7YaNDqd61JVDkWyoy+E=";
+  };
+
+  cargoHash = "sha256-aljJ+N47rFSMAxdW4plqhHggLYHD+sJNUCcG/tWzUxU=";
+
+  npmDeps = fetchNpmDeps {
+    inherit src;
+    hash = "sha256-kyb4xzBkNTCIzOEUTuPeESDOAqfWseoouUkZjqI/NhQ=";
+  };
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    nodejs
+    npmHooks.npmConfigHook
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    alsa-lib
+    gdk-pixbuf
+    glib
+    librsvg
+    openssl
+    webkitgtk_4_1
+  ];
+
+  preBuild = ''
+    # using sass-embedded fails at executing node_modules/sass-embedded-linux-x64/dart-sass/src/dart
+    rm -r node_modules/sass-embedded*
+  '';
+
+  postInstall = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : "${lib.makeBinPath [ pulseaudio ]}}"
+    )
+    install -Dm644 wayvr-dashboard.svg $out/share/icons/hicolor/scalable/apps/wayvr-dashboard.svg
+  '';
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = cargoRoot;
+
+  meta = {
+    description = "Work-in-progress overlay application for launching various applications and games directly into a VR desktop environment";
+    homepage = "https://github.com/olekolek1000/wayvr-dashboard";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      nanoyaki
+      Scrumplex
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "wayvr-dashboard";
+  };
+}
