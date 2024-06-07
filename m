From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] modrinth-app: don't use broken recursion structure
Date: Fri, 07 Jun 2024 22:39:30 +0000
Message-ID: <318117.patch.b5d7392cb186@nixpkgs.nixlore.dev>
In-Reply-To: <318117@nixpkgs.nixlore.dev>
References: <318117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318117/commits/b5d7392cb1862c7a125d7623fa211eb364736199
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/312345
---
 pkgs/by-name/mo/modrinth-app-unwrapped/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
index de85c96eb5a4..31fd7d98189f 100644
--- a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
+++ b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
@@ -5,7 +5,6 @@
   rustPlatform,
   buildGoModule,
   nix-update-script,
-  modrinth-app-unwrapped,
   cargo-tauri,
   desktop-file-utils,
   esbuild,
@@ -24,7 +23,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "modrinth";
     repo = "theseus";
-    rev = "v${modrinth-app-unwrapped.version}";
+    rev = "v${version}";
     sha256 = "sha256-JWR0e2vOBvOLosr22Oo2mAlR0KAhL+261RRybhNctlM=";
   };
 
@@ -73,7 +72,7 @@ rustPlatform.buildRustPackage rec {
         Darwin = "app";
       }
       .${stdenv.hostPlatform.uname.system}
-      or (builtins.throw "No tauri bundle available for ${stdenv.hostPlatform.uname.system}!");
+      or (throw "No tauri bundle available for ${stdenv.hostPlatform.uname.system}!");
 
     ESBUILD_BINARY_PATH = lib.getExe (
       esbuild.override {
@@ -133,14 +132,14 @@ rustPlatform.buildRustPackage rec {
       A unique, open source launcher that allows you to play your favorite mods,
       and keep them up to date, all in one neat little package
     '';
-    mainProgram = "modrinth-app";
     homepage = "https://modrinth.com";
-    changelog = "https://github.com/modrinth/theseus/releases/tag/v${modrinth-app-unwrapped.version}";
+    changelog = "https://github.com/modrinth/theseus/releases/tag/v${version}";
     license = with lib.licenses; [
       gpl3Plus
       unfreeRedistributable
     ];
     maintainers = with lib.maintainers; [ getchoo ];
+    mainProgram = "modrinth-app";
     platforms = with lib; platforms.linux ++ platforms.darwin;
     # this builds on architectures like aarch64, but the launcher itself does not support them yet
     broken = !stdenv.isx86_64;
