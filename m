From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alexandria: 0.12.0 -> 0.13.1
Date: Sun, 08 Dec 2024 13:38:37 +0000
Message-ID: <363217.patch.cfff820b3b6b@nixpkgs.nixlore.dev>
In-Reply-To: <363217@nixpkgs.nixlore.dev>
References: <363217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363217/commits/cfff820b3b6b74e4149e2a2f69ad561e48f7a6ae
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 263fcff3e9f7fec036ac9c7d20e8510f1d4cf250)
---
 pkgs/by-name/al/alexandria/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/al/alexandria/package.nix b/pkgs/by-name/al/alexandria/package.nix
index 41707c2e58f6..7acc0ca83b85 100644
--- a/pkgs/by-name/al/alexandria/package.nix
+++ b/pkgs/by-name/al/alexandria/package.nix
@@ -2,7 +2,6 @@
   rustPlatform,
   lib,
   fetchFromGitHub,
-  libsoup,
   pkg-config,
   webkitgtk_4_0,
   openssl,
@@ -12,17 +11,19 @@
   gtk3,
   wrapGAppsHook3,
   cargo-tauri_1,
+  librsvg,
+  libappindicator-gtk3,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "alexandria";
-  version = "0.12";
+  version = "0.13.1";
 
   src = fetchFromGitHub {
     owner = "btpf";
     repo = "Alexandria";
     rev = "refs/tags/v${version}";
-    hash = "sha256-NX89Sg639dSwUcUGrpgmdcO4tXl2iszctiRDcBVLbUA=";
+    hash = "sha256-18i3/HLTfhBSa9/c55dCOfFal+V40wcHcLoYt1dU+d0=";
     fetchSubmodules = true;
   };
 
@@ -33,10 +34,10 @@ rustPlatform.buildRustPackage rec {
   npmDeps = fetchNpmDeps {
     inherit src;
     sourceRoot = "${src.name}";
-    hash = "sha256-/RGaZMCJftjzvFLp8J/d9+MsxQwe7P0WfISz0JE3fn4=";
+    hash = "sha256-6r9bEY7e1Eef/0/CJ26ITpFJcCVUEKLrFx+TNEomLPE=";
   };
 
-  cargoHash = "sha256-W8HCpGuDkq8XfdrSvYfAHyX+oh30/bX29qdclN4P5yo=";
+  cargoHash = "sha256-AsR2BJuz4RdPX1lmORwn6nK+8cm2Xmm1EOsxYkWx3hc=";
 
   env = {
     OPENSSL_NO_VENDOR = 1;
@@ -55,7 +56,8 @@ rustPlatform.buildRustPackage rec {
     openssl
     webkitgtk_4_0
     gtk3
-    libsoup
+    librsvg
+    libappindicator-gtk3
   ];
 
   npmRoot = "..";
