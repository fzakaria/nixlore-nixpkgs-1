From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fim-rs: format with nixfmt
Date: Wed, 22 May 2024 09:00:54 +0000
Message-ID: <313609.patch.1bbb8707fa03@nixpkgs.nixlore.dev>
In-Reply-To: <313609@nixpkgs.nixlore.dev>
References: <313609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313609/commits/1bbb8707fa03e901cf06fb5d9ba5c36cec73e5b4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fim-rs/package.nix | 23 ++++++++---------------
 1 file changed, 8 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/fi/fim-rs/package.nix b/pkgs/by-name/fi/fim-rs/package.nix
index a0a5ba26fa50..7a59b90878b7 100644
--- a/pkgs/by-name/fi/fim-rs/package.nix
+++ b/pkgs/by-name/fi/fim-rs/package.nix
@@ -1,11 +1,10 @@
-{ lib
-, bzip2
-, darwin
-, fetchFromGitHub
-, pkg-config
-, rustPlatform
-, stdenv
-, zstd
+{
+  lib,
+  bzip2,
+  fetchFromGitHub,
+  pkg-config,
+  rustPlatform,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -27,17 +26,11 @@ rustPlatform.buildRustPackage rec {
     ln -s ${./Cargo.lock} Cargo.lock
   '';
 
-  nativeBuildInputs = [
-    pkg-config
-  ];
+  nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
     bzip2
     zstd
-  ] ++ lib.optionals stdenv.isDarwin [
-    darwin.apple_sdk.frameworks.CoreFoundation
-    darwin.apple_sdk.frameworks.CoreServices
-    darwin.apple_sdk.frameworks.Security
   ];
 
   env = {
