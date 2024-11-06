From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] biome: migrate to new apple sdk structure
Date: Wed, 06 Nov 2024 22:43:44 +0000
Message-ID: <354097.patch.b1840e418cd3@nixpkgs.nixlore.dev>
In-Reply-To: <354097@nixpkgs.nixlore.dev>
References: <354097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354097/commits/b1840e418cd373e470552419e17fb027ae416f5c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/biome/package.nix | 24 +++++++-----------------
 1 file changed, 7 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/bi/biome/package.nix b/pkgs/by-name/bi/biome/package.nix
index 6fe531b2df0d..993e087d6dec 100644
--- a/pkgs/by-name/bi/biome/package.nix
+++ b/pkgs/by-name/bi/biome/package.nix
@@ -6,8 +6,6 @@
   libgit2,
   rust-jemalloc-sys,
   zlib,
-  stdenv,
-  darwin,
   git,
 }:
 rustPlatform.buildRustPackage rec {
@@ -23,24 +21,16 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-4vITbsXfgNFoeWMHz7a9Rk7FrsEZRe75nHiyHSMujEQ=";
 
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs =
-    [
-      libgit2
-      rust-jemalloc-sys
-      zlib
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      darwin.apple_sdk.frameworks.Security
-    ];
+  nativeBuildInputs = [ pkg-config ];
 
-  nativeCheckInputs = [
-    git
+  buildInputs = [
+    libgit2
+    rust-jemalloc-sys
+    zlib
   ];
 
+  nativeCheckInputs = [ git ];
+
   cargoBuildFlags = [ "-p=biome_cli" ];
   cargoTestFlags =
     cargoBuildFlags
