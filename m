From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] commit: run meson checks & cleanup
Date: Thu, 07 Nov 2024 20:07:20 +0000
Message-ID: <354309.patch.9341dc94dd33@nixpkgs.nixlore.dev>
In-Reply-To: <354309@nixpkgs.nixlore.dev>
References: <354309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354309/commits/9341dc94dd3364112badb26f8ed2cd099db43c38
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `rec` -> `finalAttrs`
- `strictDeps`
---
 pkgs/by-name/co/commit/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/commit/package.nix b/pkgs/by-name/co/commit/package.nix
index dc241c7df00f..7f4992c77a32 100644
--- a/pkgs/by-name/co/commit/package.nix
+++ b/pkgs/by-name/co/commit/package.nix
@@ -18,14 +18,14 @@
   wrapGAppsHook4,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "commit";
   version = "4.2";
 
   src = fetchFromGitHub {
     owner = "sonnyp";
     repo = "Commit";
-    rev = "refs/tags/v${version}";
+    rev = "refs/tags/v${finalAttrs.version}";
     hash = "sha256-L8CI8SAGWhhJyTc8aMPV0s+UevEJGE7n1l7fFnTjdPw=";
     fetchSubmodules = true;
   };
@@ -46,10 +46,13 @@ stdenv.mkDerivation rec {
     patchShebangs {,.}*
   '';
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     appstream
     blueprint-compiler
     desktop-file-utils # for `desktop-file-validate` & `update-desktop-database`
+    gjs
     glib # for `glib-compile-schemas`
     gtk4 # for `gtk-update-icon-cache`
     meson
@@ -65,6 +68,8 @@ stdenv.mkDerivation rec {
     libspelling
   ];
 
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
   passthru = {
     updateScript = nix-update-script { };
   };
@@ -77,4 +82,4 @@ stdenv.mkDerivation rec {
     mainProgram = "re.sonny.Commit";
     platforms = lib.platforms.linux;
   };
-}
+})
