From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bustle: 0.9.2 -> 0.10.0
Date: Wed, 06 Nov 2024 08:54:42 +0000
Message-ID: <353974.patch.1baf5b786460@nixpkgs.nixlore.dev>
In-Reply-To: <353974@nixpkgs.nixlore.dev>
References: <353974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353974/commits/1baf5b786460a1693398016812fa920b7967e6b8
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No changelogs provided
---
 pkgs/by-name/bu/bustle/package.nix | 57 ++++++++++++++----------------
 1 file changed, 27 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/bu/bustle/package.nix b/pkgs/by-name/bu/bustle/package.nix
index 876d63ff014f..d4ea0f7117a3 100644
--- a/pkgs/by-name/bu/bustle/package.nix
+++ b/pkgs/by-name/bu/bustle/package.nix
@@ -1,39 +1,39 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-, buildPackages
-, cargo
-, meson
-, ninja
-, pkg-config
-, desktop-file-utils
-, rustPlatform
-, rustc
-, wrapGAppsHook4
-, darwin
-, gettext
-, glib
-, gtk4
-, libadwaita
-, libiconv
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  buildPackages,
+  cargo,
+  meson,
+  ninja,
+  pkg-config,
+  desktop-file-utils,
+  rustPlatform,
+  rustc,
+  wrapGAppsHook4,
+  darwin,
+  gettext,
+  glib,
+  gtk4,
+  libadwaita,
+  libiconv,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bustle";
-  version = "0.9.2";
+  version = "0.10.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "bustle";
     rev = finalAttrs.version;
-    hash = "sha256-/B1rY8epcP0OFv+kVgv4Jx6x/oK3XpNnZcpSGvdIPx0=";
+    hash = "sha256-5ZZiRD64OOMtTNxI0uvilGM22rsJv7vU3yPDY8ROrxU=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
-    inherit (finalAttrs) src;
-    name = "bustle-${finalAttrs.version}";
-    hash = "sha256-r29Z+6P+yuCpOBUE3vkESd15lcGXs5+ZTBiQ9nW6DJ4=";
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-tUSGldWeCLEHi35bDLMnfjnfofF2Qse5uBu2mDGJrsE=";
   };
 
   env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
@@ -60,17 +60,14 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     gtk4
     libadwaita
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.Foundation
-    libiconv
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Graphical D-Bus message analyser and profiler";
     homepage = "https://gitlab.gnome.org/World/bustle";
-    license = licenses.lgpl21Plus;
-    maintainers = with maintainers; [ jtojnar ];
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ jtojnar ];
     mainProgram = "bustle";
-    platforms = platforms.all;
+    platforms = lib.platforms.all;
   };
 })
