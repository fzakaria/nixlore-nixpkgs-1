From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] squirreldisk: add darwin support, reorder dependencies
Date: Wed, 14 May 2025 01:51:39 +0000
Message-ID: <406914.patch.6e0bcfca24a7@nixpkgs.nixlore.dev>
In-Reply-To: <406914@nixpkgs.nixlore.dev>
References: <406914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406914/commits/6e0bcfca24a7f5f17864ffa942d9718cb41ff4ca
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/squirreldisk/package.nix | 68 ++++++++++++++----------
 1 file changed, 41 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/sq/squirreldisk/package.nix b/pkgs/by-name/sq/squirreldisk/package.nix
index a09266e1f901..81fd8702ec15 100644
--- a/pkgs/by-name/sq/squirreldisk/package.nix
+++ b/pkgs/by-name/sq/squirreldisk/package.nix
@@ -1,21 +1,25 @@
 {
+  lib,
+  stdenv,
+  rustPlatform,
+
+  fetchFromGitHub,
+  fetchNpmDeps,
+
+  cargo-tauri_1,
+  makeBinaryWrapper,
+  nodejs,
+  npmHooks,
+  pkg-config,
+  wrapGAppsHook3,
+
   dbus,
-  openssl,
   freetype,
-  libsoup_2_4,
   gtk3,
-  webkitgtk_4_0,
-  pkg-config,
-  wrapGAppsHook3,
+  libsoup_2_4,
+  openssl,
   parallel-disk-usage,
-  fetchFromGitHub,
-  fetchNpmDeps,
-  npmHooks,
-  nodejs,
-  rustPlatform,
-  cargo-tauri_1,
-  lib,
-  stdenv,
+  webkitgtk_4_0,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -53,20 +57,26 @@ rustPlatform.buildRustPackage rec {
     cp ${parallel-disk-usage}/bin/pdu src-tauri/bin/pdu-${stdenv.hostPlatform.rust.rustcTarget}
   '';
 
-  nativeBuildInputs = [
-    pkg-config
-    wrapGAppsHook3
-    npmHooks.npmConfigHook
-    nodejs
-    cargo-tauri_1.hook
-  ];
+  nativeBuildInputs =
+    [
+      cargo-tauri_1.hook
+      npmHooks.npmConfigHook
+      nodejs
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      pkg-config
+      wrapGAppsHook3
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      makeBinaryWrapper
+    ];
 
-  buildInputs = [
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     dbus
-    openssl
     freetype
-    libsoup_2_4
     gtk3
+    libsoup_2_4
+    openssl
     webkitgtk_4_0
   ];
 
@@ -77,10 +87,14 @@ rustPlatform.buildRustPackage rec {
   dontWrapGApps = true;
 
   # WEBKIT_DISABLE_COMPOSITING_MODE essential in NVIDIA + compositor https://github.com/NixOS/nixpkgs/issues/212064#issuecomment-1400202079
-  postFixup = ''
-    wrapGApp "$out/bin/squirrel-disk" \
-      --set WEBKIT_DISABLE_COMPOSITING_MODE 1
-  '';
+  postFixup =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      wrapGApp "$out/bin/squirrel-disk" \
+        --set WEBKIT_DISABLE_COMPOSITING_MODE 1
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      makeWrapper "$out/Applications/SquirrelDisk.app/Contents/MacOS/SquirrelDisk" "$out/bin/squirrel-disk"
+    '';
 
   meta = with lib; {
     description = "Cross-platform disk usage analysis tool";
