From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] desktop-postflop: use cargo-tauri_1.hook
Date: Tue, 10 Sep 2024 19:07:33 +0000
Message-ID: <341073.patch.ac94a7e818c2@nixpkgs.nixlore.dev>
In-Reply-To: <341073@nixpkgs.nixlore.dev>
References: <341073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341073/commits/ac94a7e818c2df985b09ba33eec74911dbd06f91
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/desktop-postflop/package.nix | 59 +++++++-------------
 1 file changed, 19 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/de/desktop-postflop/package.nix b/pkgs/by-name/de/desktop-postflop/package.nix
index 0aa7d96ce5f7..d0c878d354c6 100644
--- a/pkgs/by-name/de/desktop-postflop/package.nix
+++ b/pkgs/by-name/de/desktop-postflop/package.nix
@@ -1,12 +1,15 @@
 {
   lib,
+  stdenv,
   rustPlatform,
-  buildNpmPackage,
   fetchFromGitHub,
-  copyDesktopItems,
-  makeDesktopItem,
+  fetchNpmDeps,
+
+  cargo-tauri_1,
+  nodejs,
+  npmHooks,
   pkg-config,
-  gtk3,
+
   libsoup_2_4,
   webkitgtk_4_0,
 }:
@@ -18,68 +21,44 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "b-inary";
     repo = "desktop-postflop";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-pOPxNHM4mseIuyyWNoU0l+dGvfURH0+9+rmzRIF0I5s=";
   };
 
-  npmDist = buildNpmPackage {
-    name = "${pname}-${version}-dist";
+  npmDeps = fetchNpmDeps {
+    name = "${pname}-${version}-npm-deps";
     inherit src;
-
-    npmDepsHash = "sha256-HWZLicyKL2FHDjZQj9/CRwVi+uc/jHmVNxtlDuclf7s=";
-
-    installPhase = ''
-      mkdir -p $out
-      cp -r dist/* $out
-    '';
+    hash = "sha256-HWZLicyKL2FHDjZQj9/CRwVi+uc/jHmVNxtlDuclf7s=";
   };
 
-  sourceRoot = "${src.name}/src-tauri";
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = cargoRoot;
 
   useFetchCargoVendor = true;
   cargoHash = "sha256-pMvh2Rr+rMe0nMB9yRDrGatrS36+VM7os0eeBR31oCM=";
 
-  postPatch = ''
-    substituteInPlace tauri.conf.json \
-        --replace "../dist" "${npmDist}"
-  '';
-
   # postflop-solver requires unstable rust features
   env.RUSTC_BOOTSTRAP = 1;
 
   nativeBuildInputs = [
-    copyDesktopItems
+    cargo-tauri_1.hook
+    nodejs
+    npmHooks.npmConfigHook
     pkg-config
   ];
 
-  buildInputs = [
-    gtk3
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     libsoup_2_4
     webkitgtk_4_0
   ];
 
-  postInstall = ''
-    install -Dm644 ${src}/public/favicon.png $out/share/icons/hicolor/128x128/apps/desktop-postflop.png
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "desktop-postflop";
-      exec = "desktop-postflop";
-      icon = "desktop-postflop";
-      desktopName = "Desktop Postflop";
-      comment = meta.description;
-      categories = [ "Utility" ];
-      terminal = false;
-    })
-  ];
-
   meta = {
-    changelog = "https://github.com/b-inary/desktop-postflop/releases/tag/${src.rev}";
+    changelog = "https://github.com/b-inary/desktop-postflop/releases/tag/${src.tag}";
     description = "Free, open-source GTO solver for Texas hold'em poker";
     homepage = "https://github.com/b-inary/desktop-postflop";
     license = lib.licenses.agpl3Plus;
     mainProgram = "desktop-postflop";
     maintainers = with lib.maintainers; [ tomasajt ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 }
