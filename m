From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] bat: unvendor zlib; fix darwin
Date: Wed, 04 Dec 2024 21:21:06 +0000
Message-ID: <361878.patch.2ae4f94054dd@nixpkgs.nixlore.dev>
In-Reply-To: <361878@nixpkgs.nixlore.dev>
References: <361878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361878/commits/2ae4f94054dd18d61e01beb2dade7d1631fd99a6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bat fails with
> error: failed to run custom build command for `libz-sys v1.1.8`
due to the vendored libz failing to build with clang-19

the apple-sdk_11 can also be removed as that is now the default for both
darwin x64 and aarch64
---
 pkgs/by-name/ba/bat/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ba/bat/package.nix b/pkgs/by-name/ba/bat/package.nix
index 2084af6469fa..d40bc370aeee 100644
--- a/pkgs/by-name/ba/bat/package.nix
+++ b/pkgs/by-name/ba/bat/package.nix
@@ -5,10 +5,9 @@
   fetchFromGitHub,
   pkg-config,
   less,
-  libiconv,
   installShellFiles,
   makeWrapper,
-  apple-sdk_11,
+  zlib,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -29,9 +28,8 @@ rustPlatform.buildRustPackage rec {
     makeWrapper
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    libiconv
-    apple-sdk_11
+  buildInputs = [
+    zlib
   ];
 
   postInstall = ''
