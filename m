From: "aktaboot" <akhtaboot@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] watchmate: formatting
Date: Fri, 06 Sep 2024 12:15:12 +0000
Message-ID: <340066.patch.09882242d16e@nixpkgs.nixlore.dev>
In-Reply-To: <340066@nixpkgs.nixlore.dev>
References: <340066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340066/commits/09882242d16e99c36d8f8d3eef45a53975e95447
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/watchmate/default.nix | 114 +++++++++----------
 1 file changed, 57 insertions(+), 57 deletions(-)

diff --git a/pkgs/applications/misc/watchmate/default.nix b/pkgs/applications/misc/watchmate/default.nix
index 723a01ea03b6..eebcc3cce011 100644
--- a/pkgs/applications/misc/watchmate/default.nix
+++ b/pkgs/applications/misc/watchmate/default.nix
@@ -1,66 +1,66 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, gtk4
-, libadwaita
-, bluez
-, dbus
-, openssl
-, wrapGAppsHook4
-, glib
-}:
-let
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  gtk4,
+  libadwaita,
+  bluez,
+  dbus,
+  openssl,
+  wrapGAppsHook4,
+  glib,
+}: let
   releaseVersion = "0.5.2";
 in
-rustPlatform.buildRustPackage rec {
-  pname = "watchmate";
-  version = "${releaseVersion}-unstable-2024-08-13";
+  rustPlatform.buildRustPackage rec {
+    pname = "watchmate";
+    version = "${releaseVersion}-unstable-2024-08-13";
 
-  src = fetchFromGitHub {
-    owner = "azymohliad";
-    repo = "watchmate";
-    rev = "e05edfae94a1973110c6f40f25133d5979f485ab";
-    hash = "sha256-fHWxn7hFx/9cnLlCHIC6hIJaLd1U3Ii9mJgTJ+Hw63M=";
-  };
+    src = fetchFromGitHub {
+      owner = "azymohliad";
+      repo = "watchmate";
+      rev = "e05edfae94a1973110c6f40f25133d5979f485ab";
+      hash = "sha256-fHWxn7hFx/9cnLlCHIC6hIJaLd1U3Ii9mJgTJ+Hw63M=";
+    };
 
-  cargoLock = {
-    lockFile = ./Cargo.lock;
-    outputHashes = {
-      "mpris2-zbus-0.1.0" = "sha256-a/cvbB0M9cUd8RP5XxgHRbJ/i/UKAEK4DTwwUU69IuY=";
+    cargoLock = {
+      lockFile = ./Cargo.lock;
+      outputHashes = {
+        "mpris2-zbus-0.1.0" = "sha256-a/cvbB0M9cUd8RP5XxgHRbJ/i/UKAEK4DTwwUU69IuY=";
+      };
     };
-  };
 
-  nativeBuildInputs = [
-    pkg-config
-    wrapGAppsHook4
-    glib
-  ];
+    nativeBuildInputs = [
+      pkg-config
+      wrapGAppsHook4
+      glib
+    ];
 
-  buildInputs = [
-    gtk4
-    libadwaita
-    bluez
-    dbus
-    openssl
-  ];
+    buildInputs = [
+      gtk4
+      libadwaita
+      bluez
+      dbus
+      openssl
+    ];
 
-  postInstall = ''
-    install -Dm444 assets/io.gitlab.azymohliad.WatchMate.desktop -t $out/share/applications/
-    install -Dm444 assets/io.gitlab.azymohliad.WatchMate.metainfo.xml -t $out/share/metainfo/
-    install -Dm444 assets/io.gitlab.azymohliad.WatchMate.gschema.xml -t $out/share/glib-2.0/schemas/
-    glib-compile-schemas $out/share/glib-2.0/schemas/
-    install -Dm444 assets/icons/io.gitlab.azymohliad.WatchMate.svg -t $out/share/icons/hicolor/scalable/apps/
-    install -Dm444 assets/icons/io.gitlab.azymohliad.WatchMate-symbolic.svg -t $out/share/icons/hicolor/scalable/apps/
-  '';
+    postInstall = ''
+      install -Dm444 assets/io.gitlab.azymohliad.WatchMate.desktop -t $out/share/applications/
+      install -Dm444 assets/io.gitlab.azymohliad.WatchMate.metainfo.xml -t $out/share/metainfo/
+      install -Dm444 assets/io.gitlab.azymohliad.WatchMate.gschema.xml -t $out/share/glib-2.0/schemas/
+      glib-compile-schemas $out/share/glib-2.0/schemas/
+      install -Dm444 assets/icons/io.gitlab.azymohliad.WatchMate.svg -t $out/share/icons/hicolor/scalable/apps/
+      install -Dm444 assets/icons/io.gitlab.azymohliad.WatchMate-symbolic.svg -t $out/share/icons/hicolor/scalable/apps/
+    '';
 
-  meta = with lib; {
-    description = "PineTime smart watch companion app for Linux phone and desktop";
-    mainProgram = "watchmate";
-    homepage = "https://github.com/azymohliad/watchmate";
-    changelog = "https://github.com/azymohliad/watchmate/raw/v${releaseVersion}/CHANGELOG.md";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ chuangzhu ];
-    platforms = platforms.linux;
-  };
-}
+    meta = with lib; {
+      description = "PineTime smart watch companion app for Linux phone and desktop";
+      mainProgram = "watchmate";
+      homepage = "https://github.com/azymohliad/watchmate";
+      changelog = "https://github.com/azymohliad/watchmate/raw/v${releaseVersion}/CHANGELOG.md";
+      license = licenses.gpl3Plus;
+      maintainers = with maintainers; [chuangzhu];
+      platforms = platforms.linux;
+    };
+  }
