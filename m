From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] overlayed: combine webui into main derivation
Date: Wed, 14 May 2025 22:32:30 +0000
Message-ID: <407188.patch.3721f50c6db7@nixpkgs.nixlore.dev>
In-Reply-To: <407188@nixpkgs.nixlore.dev>
References: <407188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407188/commits/3721f50c6db7ed9af656d0853abefe9a19676e8d
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/overlayed/package.nix | 29 ++++++++++---------
 pkgs/by-name/ov/overlayed/webui.nix   | 40 ---------------------------
 2 files changed, 16 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/by-name/ov/overlayed/webui.nix

diff --git a/pkgs/by-name/ov/overlayed/package.nix b/pkgs/by-name/ov/overlayed/package.nix
index 0180aaa78cc8..3e50a9d5b16e 100644
--- a/pkgs/by-name/ov/overlayed/package.nix
+++ b/pkgs/by-name/ov/overlayed/package.nix
@@ -1,14 +1,16 @@
 {
-  rustPlatform,
   lib,
-  callPackage,
+  rustPlatform,
+  fetchFromGitHub,
+
+  nodejs,
   pkg-config,
-  openssl,
+  pnpm_9,
+
+  libayatana-appindicator,
   libsoup_3,
+  openssl,
   webkitgtk_4_1,
-  fetchFromGitHub,
-  libayatana-appindicator,
-  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -22,23 +24,27 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-3GFg8czBf1csojXUNC51xFXJnGuXltP6D46fCt6q24I=";
   };
 
-  sourceRoot = "${src.name}/apps/desktop/src-tauri";
+  cargoRoot = "apps/desktop/src-tauri";
+  buildAndTestSubdir = "apps/desktop/src-tauri";
 
   useFetchCargoVendor = true;
   cargoHash = "sha256-6wN4nZQWrY0J5E+auj17B3iJ/84hzBXYA/bJsX/N5pk=";
 
-  webui = callPackage ./webui.nix {
-    inherit meta src version;
+  pnpmDeps = pnpm_9.fetchDeps {
+    inherit pname version src;
+    hash = "sha256-+yyxoodcDfqJ2pkosd6sMk77/71RDsGthedo1Oigwto=";
   };
 
   nativeBuildInputs = [
+    nodejs
     pkg-config
+    pnpm_9.configHook
   ];
 
   buildInputs = [
+    libsoup_3
     openssl
     webkitgtk_4_1
-    libsoup_3
   ];
 
   env = {
@@ -48,9 +54,6 @@ rustPlatform.buildRustPackage rec {
   postPatch = ''
     substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
       --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
-    substituteInPlace ./tauri.conf.json \
-      --replace-fail '../dist' '${webui}' \
-      --replace-fail 'pnpm build' ' '
   '';
 
   meta = {
diff --git a/pkgs/by-name/ov/overlayed/webui.nix b/pkgs/by-name/ov/overlayed/webui.nix
deleted file mode 100644
index 482aeba5f2f4..000000000000
--- a/pkgs/by-name/ov/overlayed/webui.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  src,
-  meta,
-  version,
-  stdenv,
-  nodejs,
-  pnpm_9,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  inherit version src meta;
-  pname = "overlayed-webui";
-
-  pnpmDeps = pnpm_9.fetchDeps {
-    inherit (finalAttrs) src pname version;
-    hash = "sha256-+yyxoodcDfqJ2pkosd6sMk77/71RDsGthedo1Oigwto=";
-  };
-
-  nativeBuildInputs = [
-    nodejs
-    pnpm_9.configHook
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    cd apps/desktop
-    node --max_old_space_size=1024000 ./node_modules/vite/bin/vite.js build
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    cp -r dist $out
-
-    runHook postInstall
-  '';
-})
