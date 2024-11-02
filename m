From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bitwarden: 2024.9.0 -> 2024.10.2
Date: Sat, 02 Nov 2024 20:59:24 +0000
Message-ID: <353215.patch.4b4bc9e01ff2@nixpkgs.nixlore.dev>
In-Reply-To: <353215@nixpkgs.nixlore.dev>
References: <353215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353215/commits/4b4bc9e01ff2ea02e73f0be4f81d79d3f5576f48
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/bitwarden/clients/compare/desktop-v2024.9.0...desktop-v2024.10.2

Changelog:
https://github.com/bitwarden/clients/releases/tag/desktop-v2024.10.2
---
 pkgs/by-name/bi/bitwarden-desktop/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index bd023bcb76c8..53b29ba7e623 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -35,13 +35,13 @@ let
 
 in buildNpmPackage rec {
   pname = "bitwarden-desktop";
-  version = "2024.9.0";
+  version = "2024.10.2";
 
   src = fetchFromGitHub {
     owner = "bitwarden";
     repo = "clients";
     rev = "desktop-v${version}";
-    hash = "sha256-o5nRG2j73qheDOyeFfSga64D8HbTn1EUrCiN0W+Xn0w=";
+    hash = "sha256-7kjLytLkM9Ta/INsMCYESJIMWNFPMYEASlWkAR134AY=";
   };
 
   patches = [
@@ -58,7 +58,7 @@ in buildNpmPackage rec {
   makeCacheWritable = true;
   npmFlags = [ "--engine-strict" "--legacy-peer-deps" ];
   npmWorkspace = "apps/desktop";
-  npmDepsHash = "sha256-L7/frKCNlq0xr6T+aSqyEQ44yrIXwcpdU/djrhCJNNk=";
+  npmDepsHash = "sha256-2thF3dp1oSlqk6aHfgk8uyWFUifXHbCZ52Ajo9b3bGA=";
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     name = "${pname}-${version}";
@@ -74,7 +74,7 @@ in buildNpmPackage rec {
       patches;
     patchFlags = [ "-p4" ];
     sourceRoot = "${src.name}/${cargoRoot}";
-    hash = "sha256-y+6vaESiOeVrFJpZoOJ75onOpldqSsT2kqkMMzTDUmM=";
+    hash = "sha256-tmp2VWxR++v7VKNpXqg+IJx/twnxX23+dM0HTLGZGEg=";
   };
   cargoRoot = "apps/desktop/desktop_native";
 
