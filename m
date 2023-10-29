From: "Guillaume Fournier" <35076723+giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] numbat: Add support for darwin
Date: Sun, 29 Oct 2023 21:52:20 +0000
Message-ID: <264241.patch.53da5fe99640@nixpkgs.nixlore.dev>
In-Reply-To: <264241@nixpkgs.nixlore.dev>
References: <264241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264241/commits/53da5fe99640c35bd7ed6dcce3adf77656a6c6ff
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/by-name/nu/numbat/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/nu/numbat/package.nix b/pkgs/by-name/nu/numbat/package.nix
index d5375b1ed434..f3b47f0c581c 100644
--- a/pkgs/by-name/nu/numbat/package.nix
+++ b/pkgs/by-name/nu/numbat/package.nix
@@ -1,6 +1,8 @@
 { lib
+, stdenv
 , fetchFromGitHub
 , rustPlatform
+, darwin
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -16,6 +18,10 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-MPqJjCfIwgK8QigWQYfWAYlg9RNMzF4x+0SprS0raKY=";
 
+  buildInputs = lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Security
+  ];
+
   meta = with lib; {
     description = "High precision scientific calculator with full support for physical units";
     longDescription = ''
