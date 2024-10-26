From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wealthfolio: init at 1.0.18
Date: Sat, 26 Oct 2024 14:52:36 +0000
Message-ID: <351459.patch.c4be0fbe5125@nixpkgs.nixlore.dev>
In-Reply-To: <351459@nixpkgs.nixlore.dev>
References: <351459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351459/commits/c4be0fbe51257d5027e52ed5258922afab2c37ae
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/afadil/wealthfolio/releases/tag/v1.0.18
---
 pkgs/by-name/we/wealthfolio/package.nix | 64 +++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/we/wealthfolio/package.nix

diff --git a/pkgs/by-name/we/wealthfolio/package.nix b/pkgs/by-name/we/wealthfolio/package.nix
new file mode 100644
index 000000000000..6c9b99348071
--- /dev/null
+++ b/pkgs/by-name/we/wealthfolio/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cargo-tauri,
+  libsoup,
+  nodejs,
+  openssl,
+  pkg-config,
+  pnpm,
+  rustPlatform,
+  webkitgtk_4_0,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wealthfolio";
+  version = "1.0.18";
+
+  src = fetchFromGitHub {
+    owner = "afadil";
+    repo = "wealthfolio";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-AH0bwzsnGaGE82Ds1pDeZkVY2GXEB7RqHYw+WAt69/4=";
+  };
+
+  pnpmDeps = pnpm.fetchDeps {
+    inherit (finalAttrs) src pname version;
+    hash = "sha256-OpQg/ZZ4M2vszMZeCJAKzqGduxexZfIVe3Jy/hG3Yu0=";
+  };
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit (finalAttrs) pname version src;
+    sourceRoot = "${finalAttrs.src.name}/${finalAttrs.cargoRoot}";
+    hash = "sha256-jbdshb+Kjnh/yKQlCVaYT3/RQ6Zyo2dm72EToLsbqxc=";
+  };
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    nodejs
+    pkg-config
+    pnpm.configHook
+    rustPlatform.cargoSetupHook
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    libsoup
+    openssl
+    webkitgtk_4_0
+  ];
+
+  meta = {
+    description = "A Beautiful Private and Secure Desktop Investment Tracking Application";
+    homepage = "https://wealthfolio.app/";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "wealthfolio";
+    maintainers = with lib.maintainers; [ kilianar ];
+    platforms = lib.platforms.linux;
+  };
+})
