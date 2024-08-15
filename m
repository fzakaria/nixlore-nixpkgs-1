From: "uncenter" <47499684+uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jnv: fix darwin build
Date: Thu, 15 Aug 2024 11:03:06 +0000
Message-ID: <334827.patch.59fe871ed738@nixpkgs.nixlore.dev>
In-Reply-To: <334827@nixpkgs.nixlore.dev>
References: <334827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334827/commits/59fe871ed738a42de3e211d805ae07d1c39d1af2
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jn/jnv/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/jn/jnv/package.nix b/pkgs/by-name/jn/jnv/package.nix
index 22762a7bbd53..2c391ad4a94f 100644
--- a/pkgs/by-name/jn/jnv/package.nix
+++ b/pkgs/by-name/jn/jnv/package.nix
@@ -1,6 +1,8 @@
 { lib
 , rustPlatform
 , fetchFromGitHub
+, stdenv
+, darwin
 }:
 rustPlatform.buildRustPackage rec {
   pname = "jnv";
@@ -15,6 +17,8 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-xF0sxoSo7z7lxrF3wFAmU7edREoWKBFBnZ6Xq22c8q0=";
 
+  buildInputs = lib.optional stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ CoreGraphics AppKit ]);
+
   meta = with lib; {
     description = "Interactive JSON filter using jq";
     mainProgram = "jnv";
