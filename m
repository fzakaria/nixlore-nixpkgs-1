From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] halloy: fix darwin build
Date: Tue, 25 Mar 2025 17:45:21 +0000
Message-ID: <393148.patch.d87463e5ada1@nixpkgs.nixlore.dev>
In-Reply-To: <393148@nixpkgs.nixlore.dev>
References: <393148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393148/commits/d87463e5ada1a4905e5e520e1436645e4ea8189f
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/halloy/package.nix | 51 ++++++++++++++----------------
 1 file changed, 24 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/ha/halloy/package.nix b/pkgs/by-name/ha/halloy/package.nix
index 17c92f3ef323..d7828f242201 100644
--- a/pkgs/by-name/ha/halloy/package.nix
+++ b/pkgs/by-name/ha/halloy/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  darwin,
   fetchFromGitHub,
   copyDesktopItems,
   makeDesktopItem,
@@ -38,25 +37,17 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs =
     [
+      openssl
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
       alsa-lib
       libxkbcommon
-      openssl
       vulkan-loader
+      wayland
       xorg.libX11
       xorg.libXcursor
       xorg.libXi
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      darwin.apple_sdk.frameworks.AppKit
-      darwin.apple_sdk.frameworks.CoreFoundation
-      darwin.apple_sdk.frameworks.CoreGraphics
-      darwin.apple_sdk.frameworks.Cocoa
-      darwin.apple_sdk.frameworks.Foundation
-      darwin.apple_sdk.frameworks.Metal
-      darwin.apple_sdk.frameworks.QuartzCore
-      darwin.apple_sdk.frameworks.Security
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ wayland ];
+    ];
 
   desktopItems = [
     (makeDesktopItem {
@@ -97,28 +88,34 @@ rustPlatform.buildRustPackage rec {
     ''
   );
 
-  postInstall = ''
-    install -Dm644 assets/linux/icons/hicolor/128x128/apps/org.squidowl.halloy.png \
-      $out/share/icons/hicolor/128x128/apps/org.squidowl.halloy.png
-  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    APP_DIR="$out/Applications/Halloy.app/Contents"
+  postInstall =
+    ''
+      install -Dm644 assets/linux/icons/hicolor/128x128/apps/org.squidowl.halloy.png \
+        $out/share/icons/hicolor/128x128/apps/org.squidowl.halloy.png
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      APP_DIR="$out/Applications/Halloy.app/Contents"
 
-    mkdir -p "$APP_DIR/MacOS"
-    cp -r ${src}/assets/macos/Halloy.app/Contents/* "$APP_DIR"
+      mkdir -p "$APP_DIR/MacOS"
+      cp -r ${src}/assets/macos/Halloy.app/Contents/* "$APP_DIR"
 
-    substituteInPlace "$APP_DIR/Info.plist" \
-      --replace-fail "{{ VERSION }}" "${version}" \
-      --replace-fail "{{ BUILD }}" "${version}-nixpkgs"
+      substituteInPlace "$APP_DIR/Info.plist" \
+        --replace-fail "{{ VERSION }}" "${version}" \
+        --replace-fail "{{ BUILD }}" "${version}-nixpkgs"
 
-    makeWrapper "$out/bin/halloy" "$APP_DIR/MacOS/halloy"
-  '';
+      makeWrapper "$out/bin/halloy" "$APP_DIR/MacOS/halloy"
+    '';
 
   meta = with lib; {
     description = "IRC application";
     homepage = "https://github.com/squidowl/halloy";
     changelog = "https://github.com/squidowl/halloy/blob/${version}/CHANGELOG.md";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ fab iivusly ivyfanchiang];
+    maintainers = with maintainers; [
+      fab
+      iivusly
+      ivyfanchiang
+    ];
     mainProgram = "halloy";
   };
 }
