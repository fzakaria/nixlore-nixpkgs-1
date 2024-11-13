From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/50] citations: format rfc style
Date: Wed, 13 Nov 2024 01:03:30 +0000
Message-ID: <355564.patch.7d07628315b2@nixpkgs.nixlore.dev>
In-Reply-To: <355564@nixpkgs.nixlore.dev>
References: <355564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355564/commits/7d07628315b2f7b30df63070d727cbbb5b95dc9e
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/citations/package.nix | 55 ++++++++++++++-------------
 1 file changed, 29 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/ci/citations/package.nix b/pkgs/by-name/ci/citations/package.nix
index 178a0e25cbf6..45320cc38ad2 100644
--- a/pkgs/by-name/ci/citations/package.nix
+++ b/pkgs/by-name/ci/citations/package.nix
@@ -1,23 +1,24 @@
-{ cargo
-, darwin
-, desktop-file-utils
-, fetchFromGitLab
-, gettext
-, glib
-, gtk4
-, gtksourceview5
-, lib
-, libadwaita
-, meson
-, ninja
-, pkg-config
-, poppler
-, rustPlatform
-, rustc
-, stdenv
-, testers
-, wrapGAppsHook4
-, clippy
+{
+  cargo,
+  darwin,
+  desktop-file-utils,
+  fetchFromGitLab,
+  gettext,
+  glib,
+  gtk4,
+  gtksourceview5,
+  lib,
+  libadwaita,
+  meson,
+  ninja,
+  pkg-config,
+  poppler,
+  rustPlatform,
+  rustc,
+  stdenv,
+  testers,
+  wrapGAppsHook4,
+  clippy,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -60,12 +61,14 @@ stdenv.mkDerivation (finalAttrs: {
     darwin.apple_sdk.frameworks.Foundation
   ];
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang (lib.concatStringsSep " " [
-    "-Wno-typedef-redefinition"
-    "-Wno-unused-parameter"
-    "-Wno-missing-field-initializers"
-    "-Wno-incompatible-function-pointer-types"
-  ]);
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang (
+    lib.concatStringsSep " " [
+      "-Wno-typedef-redefinition"
+      "-Wno-unused-parameter"
+      "-Wno-missing-field-initializers"
+      "-Wno-incompatible-function-pointer-types"
+    ]
+  );
 
   doCheck = true;
 
