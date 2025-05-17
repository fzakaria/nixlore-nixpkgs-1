From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinny-desktop: make more dependencies optional, don't double wrap binary
Date: Sat, 17 May 2025 09:08:35 +0000
Message-ID: <407852.patch.fdb1dfbfe63d@nixpkgs.nixlore.dev>
In-Reply-To: <407852@nixpkgs.nixlore.dev>
References: <407852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407852/commits/fdb1dfbfe63d2f85c9b47f7ccd9f93af88bea82b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bdefe3b4c39dd7b64bfe84e7e75907e17206588a)
---
 pkgs/by-name/ci/cinny-desktop/package.nix | 35 ++++++++++-------------
 1 file changed, 15 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/ci/cinny-desktop/package.nix b/pkgs/by-name/ci/cinny-desktop/package.nix
index cb03aff15db3..c0238f2e22ad 100644
--- a/pkgs/by-name/ci/cinny-desktop/package.nix
+++ b/pkgs/by-name/ci/cinny-desktop/package.nix
@@ -7,11 +7,8 @@
   cinny,
   desktop-file-utils,
   wrapGAppsHook3,
-  makeBinaryWrapper,
   pkg-config,
   openssl,
-  dbus,
-  glib,
   glib-networking,
   webkitgtk_4_0,
   jq,
@@ -64,31 +61,29 @@ rustPlatform.buildRustPackage rec {
         --set-key="Categories" --set-value="Network;InstantMessaging;" \
         $out/share/applications/cinny.desktop
     '';
-  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    wrapProgram "$out/bin/cinny" \
-      --inherit-argv0 \
+
+  preFixup = ''
+    gappsWrapperArgs+=(
       --set-default WEBKIT_DISABLE_DMABUF_RENDERER "1"
+    )
   '';
 
-  nativeBuildInputs = [
-    wrapGAppsHook3
-    pkg-config
-    cargo-tauri_1.hook
-    desktop-file-utils
-    makeBinaryWrapper
-  ];
-
-  buildInputs =
+  nativeBuildInputs =
     [
-      openssl
+      cargo-tauri_1.hook
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
-      dbus
-      glib
-      glib-networking
-      webkitgtk_4_0
+      desktop-file-utils
+      pkg-config
+      wrapGAppsHook3
     ];
 
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    glib-networking
+    openssl
+    webkitgtk_4_0
+  ];
+
   meta = {
     description = "Yet another matrix client for desktop";
     homepage = "https://github.com/cinnyapp/cinny-desktop";
