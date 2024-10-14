From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] xwayland-satellite: format with nixfmt
Date: Mon, 14 Oct 2024 14:10:40 +0000
Message-ID: <348543.patch.5aa5a319b7d6@nixpkgs.nixlore.dev>
In-Reply-To: <348543@nixpkgs.nixlore.dev>
References: <348543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348543/commits/5aa5a319b7d6d2e1bf36967c9ead67be740dde5a
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/xw/xwayland-satellite/package.nix | 28 +++++++++++--------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/xw/xwayland-satellite/package.nix b/pkgs/by-name/xw/xwayland-satellite/package.nix
index 428cc3a86598..21acf3a1373a 100644
--- a/pkgs/by-name/xw/xwayland-satellite/package.nix
+++ b/pkgs/by-name/xw/xwayland-satellite/package.nix
@@ -1,12 +1,13 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, xwayland
-, xcb-util-cursor
-, libxcb
-, nix-update-script
-, makeWrapper
+{
+  lib,
+  fetchFromGitHub,
+  libxcb,
+  makeWrapper,
+  nix-update-script,
+  pkg-config,
+  rustPlatform,
+  xcb-util-cursor,
+  xwayland,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -23,9 +24,9 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-nKPSkHbh73xKWNpN/OpDmLnVmA3uygs3a+ejOhwU3yA=";
 
   nativeBuildInputs = [
+    makeWrapper
     pkg-config
     rustPlatform.bindgenHook
-    makeWrapper
   ];
 
   buildInputs = [
@@ -46,7 +47,7 @@ rustPlatform.buildRustPackage rec {
 
   postInstall = ''
     wrapProgram $out/bin/xwayland-satellite \
-      --prefix PATH : "${lib.makeBinPath [xwayland]}"
+      --prefix PATH : "${lib.makeBinPath [ xwayland ]}"
   '';
 
   passthru.updateScript = nix-update-script { };
@@ -55,7 +56,10 @@ rustPlatform.buildRustPackage rec {
     description = "Rootless Xwayland integration to any Wayland compositor implementing xdg_wm_base";
     homepage = "https://github.com/Supreeeme/xwayland-satellite";
     license = licenses.mpl20;
-    maintainers = with maintainers; [ if-loop69420 sodiboo ];
+    maintainers = with maintainers; [
+      if-loop69420
+      sodiboo
+    ];
     mainProgram = "xwayland-satellite";
     platforms = platforms.linux;
   };
