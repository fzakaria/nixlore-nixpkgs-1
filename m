From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dynisland: 0.1.3 -> 0.1.4
Date: Thu, 03 Jul 2025 22:40:30 +0000
Message-ID: <422240.patch.cb74bd28e246@nixpkgs.nixlore.dev>
In-Reply-To: <422240@nixpkgs.nixlore.dev>
References: <422240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422240/commits/cb74bd28e246936c4c4f1888f06174737173fbfd
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cr3eperall/dynisland/releases/tag/0.1.4
Diff: https://github.com/cr3eperall/dynisland/compare/0.1.3...0.1.4
---
 pkgs/by-name/dy/dynisland/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/dy/dynisland/package.nix b/pkgs/by-name/dy/dynisland/package.nix
index 3096cb8f0047..5c779283b2e5 100644
--- a/pkgs/by-name/dy/dynisland/package.nix
+++ b/pkgs/by-name/dy/dynisland/package.nix
@@ -6,26 +6,27 @@
   openssl,
   gtk4,
   gtk4-layer-shell,
+  mimalloc,
   glib,
   pkg-config,
   wrapGAppsHook4,
   installShellFiles,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dynisland";
-  version = "0.1.3";
+  version = "0.1.4";
 
   src = fetchFromGitHub {
     owner = "cr3eperall";
     repo = "dynisland";
-    tag = version;
-    hash = "sha256-HqwykR6BXxtYSxNUYdegmjCwSVTW29pqP7qLWbcqLeg=";
+    tag = finalAttrs.version;
+    hash = "sha256-gO6QniPcv/250CD/cjEJPKijb4cg5R1mUvdrOqamEzk=";
     fetchSubmodules = true;
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-91dQG0NvEL28gHxn6zk3vLODNft8C5ymkLddMT+PB0Q=";
+  cargoHash = "sha256-cvGsRFaqeMdp2cxgfZZcB2r67Si2K6En4or9HVG4WwA=";
 
   buildFeatures = [ "completions" ];
 
@@ -34,6 +35,7 @@ rustPlatform.buildRustPackage rec {
     openssl
     gtk4
     gtk4-layer-shell
+    mimalloc
   ];
 
   nativeBuildInputs = [
@@ -55,10 +57,10 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Dynamic and extensible GTK4 layer-shell, written in Rust";
     homepage = "https://github.com/cr3eperall/dynisland";
-    changelog = "https://github.com/cr3eperall/dynisland/releases/tag/${version}";
+    changelog = "https://github.com/cr3eperall/dynisland/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ryand56 ];
     mainProgram = "dynisland";
     platforms = lib.platforms.linux;
   };
-}
+})
