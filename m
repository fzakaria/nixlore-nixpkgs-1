From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] telegram-desktop: 7.4.4 -> 7.5.3
Date: Mon, 30 Nov 2026 02:27:41 +0000
Message-ID: <595331.patch.62f5b1c7bb1b@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331/commits/62f5b1c7bb1b49da4e36d1504bad183f76ba226e
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GPT-6.2-Astra
---
 .../telegram/telegram-desktop/default.nix     | 21 +++++++---
 .../telegram/telegram-desktop/unwrapped.nix   | 38 ++++++++++++++++---
 2 files changed, 48 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
index 67f074899154..9ac8c84459e1 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
@@ -11,9 +11,11 @@
   kimageformats,
   wrapGAppsHook3,
   wrapQtAppsHook,
+  enchant_2,
   geoclue2,
   glib-networking,
   webkitgtk_4_1,
+  libpulseaudio,
   withWebkit ? true,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -42,19 +44,25 @@ stdenv.mkDerivation (finalAttrs: {
     glib-networking
   ];
 
-  qtWrapperArgs = lib.optionals (stdenv.hostPlatform.isLinux && withWebkit) [
+  qtWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
     "--prefix"
     "LD_LIBRARY_PATH"
     ":"
-    (lib.makeLibraryPath [
-      geoclue2
-      webkitgtk_4_1
-    ])
+    (lib.makeLibraryPath (
+      [
+        geoclue2
+        enchant_2
+        libpulseaudio
+      ]
+      ++ lib.optionals withWebkit [
+        webkitgtk_4_1
+      ]
+    ))
   ];
 
   dontUnpack = true;
   dontWrapGApps = true;
-  dontWrapQtApps = stdenv.hostPlatform.isDarwin;
+  dontWrapQtApps = true;
 
   installPhase = ''
     runHook preInstall
@@ -71,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
       wrapQtApp "$out/Applications/${finalAttrs.meta.mainProgram}.app/Contents/MacOS/${finalAttrs.meta.mainProgram}"
     ''
     + lib.optionalString stdenv.hostPlatform.isLinux ''
+      wrapQtApp "$out/bin/${finalAttrs.meta.mainProgram}"
       substituteInPlace $out/share/dbus-1/services/* \
         --replace-fail "$unwrapped" "$out"
     '';
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index 8040a301cf3e..138035db197d 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -3,6 +3,9 @@
   stdenv,
   fetchFromGitHub,
   callPackage,
+  rustPlatform,
+  cargo,
+  rustc,
   pkg-config,
   cmake,
   ninja,
@@ -27,9 +30,13 @@
   rnnoise,
   microsoft-gsl,
   boost,
-  ada,
   pango,
+  libpulseaudio,
   tlottie,
+  tinyasr,
+  tinylid,
+  tmath,
+  tmarkdown,
   libfido2,
   libavif,
   libheif,
@@ -38,6 +45,7 @@
   wallet-engine,
   apple-sdk_15,
   swift,
+  darwin,
   nix-update-script,
 }:
 
@@ -50,14 +58,26 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "telegram-desktop-unwrapped";
-  version = "7.4.4";
+  version = "7.5.3";
 
   src = fetchFromGitHub {
     owner = "telegramdesktop";
     repo = "tdesktop";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-qZx3zNIc1sehz1zi4lnDHB/9rO8SJ3Ovjhog2aXTbgg=";
+    hash = "sha256-/Kc6dHcjPkqWPBQZXca78bcSANC2BXY+Jcw3/pM4H9M=";
+  };
+
+  cargoRoot = "Telegram/ThirdParty/twidget/rust";
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      cargoRoot
+      ;
+    hash = "sha256-NAjFvRuwebJ3sWVNhnEfyzBa3i8MTFG3lHJ7f3Keqb4=";
   };
 
   postPatch = ''
@@ -68,6 +88,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
+    cargo
+    rustc
+    rustPlatform.cargoSetupHook
     cmake
     ninja
     python3
@@ -78,6 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     swift
+    darwin.sigtool
   ];
 
   buildInputs = [
@@ -94,10 +118,13 @@ stdenv.mkDerivation (finalAttrs: {
     tg_owt
     microsoft-gsl
     boost
-    ada
     libfido2
     (tdlib.override { tde2eOnly = true; })
     tlottie
+    tinyasr
+    tinylid
+    tmath
+    tmarkdown
     wallet-engine
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
@@ -106,6 +133,7 @@ stdenv.mkDerivation (finalAttrs: {
     kcoreaddons
     hunspell
     pango
+    libpulseaudio
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     apple-sdk_15
@@ -148,7 +176,7 @@ stdenv.mkDerivation (finalAttrs: {
       the MTProto secure protocol.
     '';
     license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.all;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     homepage = "https://desktop.telegram.org/";
     changelog = "https://github.com/telegramdesktop/tdesktop/releases/tag/v${finalAttrs.version}";
     maintainers = with lib.maintainers; [ nickcao ];
