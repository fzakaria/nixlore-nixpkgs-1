From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xplorer: use cargo-tauri.hook, fix icon loading
Date: Wed, 14 May 2025 19:22:27 +0000
Message-ID: <407130.patch.e848b507818d@nixpkgs.nixlore.dev>
In-Reply-To: <407130@nixpkgs.nixlore.dev>
References: <407130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407130/commits/e848b507818d5eae8e281c876e9835a6b4d162f8
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xplorer/package.nix | 86 ++++++++++++-----------------
 1 file changed, 35 insertions(+), 51 deletions(-)

diff --git a/pkgs/by-name/xp/xplorer/package.nix b/pkgs/by-name/xp/xplorer/package.nix
index 33bc53e5ecae..6ec4e2656437 100644
--- a/pkgs/by-name/xp/xplorer/package.nix
+++ b/pkgs/by-name/xp/xplorer/package.nix
@@ -1,92 +1,76 @@
 {
   lib,
-  cmake,
-  dbus,
+  rustPlatform,
+
   fetchFromGitHub,
   fetchYarnDeps,
+
+  cargo-tauri_1,
+  cmake,
+  nodejs,
+  pkg-config,
+  wrapGAppsHook3,
+  yarn,
+  yarnConfigHook,
+
+  dbus,
   freetype,
   gtk3,
   libsoup_2_4,
-  stdenvNoCC,
-  yarnConfigHook,
-  yarnBuildHook,
-  nodejs,
   openssl,
-  pkg-config,
-  rustPlatform,
   webkitgtk_4_0,
 }:
 
-let
-
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "xplorer";
-  version = "unstable-2023-03-19";
+  version = "0.3.1-unstable-2023-03-19";
 
   src = fetchFromGitHub {
     owner = "kimlimjustin";
     repo = "xplorer";
     rev = "8d69a281cbceda277958796cb6b77669fb062ee3";
-    sha256 = "sha256-VFRdkSfe2mERaYYtZlg9dvH1loGWVBGwiTRj4AoNEAo=";
+    hash = "sha256-VFRdkSfe2mERaYYtZlg9dvH1loGWVBGwiTRj4AoNEAo=";
   };
 
-  frontend-build = stdenvNoCC.mkDerivation (finalAttrs: {
-    inherit version src;
-    pname = "xplorer-ui";
-
-    offlineCache = fetchYarnDeps {
-      yarnLock = src + "/yarn.lock";
-      sha256 = "sha256-H37vD0GTSsWV5UH7C6UANDWnExTGh8yqajLn3y7P2T8=";
-    };
-    nativeBuildInputs = [
-      yarnConfigHook
-      yarnBuildHook
-      nodejs
-    ];
-    yarnBuildScript = "prebuild";
-    installPhase = ''
-      cp -r out $out
-    '';
-  });
-in
-
-rustPlatform.buildRustPackage {
-  inherit version src pname;
-
-  sourceRoot = "${src.name}/src-tauri";
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = "src-tauri";
 
   cargoHash = "sha256-D7qgmxDYQEgOkEYKDSLA875bXeTKDvAntF7kB4esn24=";
 
-  # copy the frontend static resources to final build directory
-  # Also modify tauri.conf.json so that it expects the resources at the new location
-  postPatch = ''
-    mkdir -p frontend-build
-    cp -R ${frontend-build}/src frontend-build
-
-    substituteInPlace tauri.conf.json --replace '"distDir": "../out/src",' '"distDir": "frontend-build/src",'
-  '';
+  yarnOfflineCache = fetchYarnDeps {
+    inherit (finalAttrs) src;
+    hash = "sha256-H37vD0GTSsWV5UH7C6UANDWnExTGh8yqajLn3y7P2T8=";
+  };
 
   nativeBuildInputs = [
+    cargo-tauri_1.hook
     cmake
+    nodejs
     pkg-config
+    wrapGAppsHook3
+    yarn
+    yarnConfigHook
   ];
+
   buildInputs = [
     dbus
-    openssl
     freetype
-    libsoup_2_4
     gtk3
+    libsoup_2_4
+    openssl
     webkitgtk_4_0
   ];
 
+  preBuild = ''
+    # upstream doesn't run this automatically
+    yarn --offline run prebuild
+  '';
+
   checkFlags = [
     # tries to mutate the parent directory
     "--skip=test_file_operation"
   ];
 
-  postInstall = ''
-    mv $out/bin/app $out/bin/xplorer
-  '';
-
   meta = with lib; {
     description = "Customizable, modern file manager";
     homepage = "https://xplorer.space";
@@ -94,4 +78,4 @@ rustPlatform.buildRustPackage {
     maintainers = with maintainers; [ dit7ya ];
     mainProgram = "xplorer";
   };
-}
+})
