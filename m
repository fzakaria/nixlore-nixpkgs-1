From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cinny-desktop: optimize darwin closure size
Date: Mon, 09 Sep 2024 20:16:16 +0000
Message-ID: <340860.patch.8f962131c86c@nixpkgs.nixlore.dev>
In-Reply-To: <340860@nixpkgs.nixlore.dev>
References: <340860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340860/commits/8f962131c86cfae1dd0df5ebf072d701a50fa25b
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cinny-desktop/package.nix | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ci/cinny-desktop/package.nix b/pkgs/by-name/ci/cinny-desktop/package.nix
index eaba2e8e40b4..879ef067c996 100644
--- a/pkgs/by-name/ci/cinny-desktop/package.nix
+++ b/pkgs/by-name/ci/cinny-desktop/package.nix
@@ -74,26 +74,29 @@ rustPlatform.buildRustPackage rec {
       ln -sf "$out/Applications/Cinny.app/Contents/MacOS/Cinny" "$out/bin/cinny"
     '';
 
-  nativeBuildInputs = [
-    copyDesktopItems
-    wrapGAppsHook3
-    pkg-config
-    cargo-tauri
-  ];
+  nativeBuildInputs =
+    [
+      cargo-tauri
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      copyDesktopItems
+      wrapGAppsHook3
+      pkg-config
+    ];
 
   buildInputs =
     [
       openssl
-      dbus
-      glib
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
+      dbus
+      glib
       glib-networking
       libayatana-appindicator
       webkitgtk
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      darwin.DarwinTools
+      darwin.apple_sdk.frameworks.Cocoa
       darwin.apple_sdk.frameworks.WebKit
     ];
 
