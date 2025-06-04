From: "Jakob Stechow" <jakob.stechow@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beammp-launcher: init at 2.4.0
Date: Wed, 04 Jun 2025 15:05:23 +0000
Message-ID: <413940.patch.13446dc495e2@nixpkgs.nixlore.dev>
In-Reply-To: <413940@nixpkgs.nixlore.dev>
References: <413940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413940/commits/13446dc495e2778bc6d85c78adf16d96c40b2fa5
X-GitHub-Login: invertedEcho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

beammp-launcher: use fetchFromGitHub

beammp-launcher: put meta at bottom and use version from finalAttrs instead of hardcoded string

beammp-launcher: use tag instead of rev in fetchFromGitHub

beammp-launcher: add desktop entry via makeDesktopItem

beammp-launcher: clean up various things, thanks to @keenanweaver
---
 pkgs/by-name/be/beammp-launcher/package.nix | 69 +++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/be/beammp-launcher/package.nix

diff --git a/pkgs/by-name/be/beammp-launcher/package.nix b/pkgs/by-name/be/beammp-launcher/package.nix
new file mode 100644
index 000000000000..2818ecbe6390
--- /dev/null
+++ b/pkgs/by-name/be/beammp-launcher/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  boost,
+  httplib,
+  openssl,
+  nlohmann_json,
+  curl,
+  makeDesktopItem,
+  copyDesktopItems,
+  installShellFiles,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "beammp-launcher";
+  version = "2.4.0";
+
+  src = fetchFromGitHub {
+    owner = "BeamMP";
+    repo = "BeamMP-Launcher";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aAQmgK03a3BY4YWuDyTmJzcePchD74SXfbkHwnaOYW8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    copyDesktopItems
+    installShellFiles
+  ];
+
+  buildInputs = [
+    boost
+    httplib
+    openssl
+    nlohmann_json
+    curl
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = finalAttrs.pname;
+      exec = finalAttrs.meta.mainProgram;
+      desktopName = finalAttrs.meta.mainProgram;
+      comment = finalAttrs.meta.description;
+      categories = [ "Game" ];
+      terminal = true;
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    installBin BeamMP-Launcher
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Launcher for the BeamMP mod for BeamNG.drive";
+    homepage = "https://github.com/BeamMP/BeamMP-Launcher";
+    mainProgram = "BeamMP-Launcher";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ invertedEcho ];
+    platforms = lib.platforms.linux;
+  };
+})
