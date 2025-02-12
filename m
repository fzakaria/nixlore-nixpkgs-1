From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xwayland-satellite: 0.5 -> 0.5.1
Date: Wed, 12 Feb 2025 01:52:10 +0000
Message-ID: <381330.patch.ac568c8daf79@nixpkgs.nixlore.dev>
In-Reply-To: <381330@nixpkgs.nixlore.dev>
References: <381330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381330/commits/ac568c8daf7906cf5ea27ec86dc8e78ac37b44ed
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Supreeeme/xwayland-satellite/compare/v0.5...v0.5.1

Changelog: https://github.com/Supreeeme/xwayland-satellite/releases/tag/v0.5.1
(cherry picked from commit 86673af28a29d77fd59790b566425ba86f644ba0)
---
 pkgs/by-name/xw/xwayland-satellite/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xw/xwayland-satellite/package.nix b/pkgs/by-name/xw/xwayland-satellite/package.nix
index 829a4452de76..c63af00aec55 100644
--- a/pkgs/by-name/xw/xwayland-satellite/package.nix
+++ b/pkgs/by-name/xw/xwayland-satellite/package.nix
@@ -13,13 +13,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "xwayland-satellite";
-  version = "0.5";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "Supreeeme";
     repo = "xwayland-satellite";
     tag = "v${version}";
-    hash = "sha256-nq7bouXQXaaPPo/E+Jbq+wNHnatD4dY8OxSrRqzvy6s=";
+    hash = "sha256-/hBM43/Gd0/tW+egrhlWgOIISeJxEs2uAOIYVpfDKeU=";
   };
 
   postPatch = ''
@@ -27,7 +27,8 @@ rustPlatform.buildRustPackage rec {
       --replace-fail '/usr/local/bin' "$out/bin"
   '';
 
-  cargoHash = "sha256-KnkU+uLToD0cBNgPnRiR34XHIphQWoATjim1E/MVf48=";
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-1tt7YNornw9U9FRdsRkdWx3Al3FZtvtCBXn9Pln+gk4=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
