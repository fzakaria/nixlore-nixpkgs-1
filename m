From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] [wip] tinycc: try the default Darwin stdenv
Date: Sat, 16 Mar 2024 23:40:44 +0000
Message-ID: <296526.patch.502c5d07a278@nixpkgs.nixlore.dev>
In-Reply-To: <296526@nixpkgs.nixlore.dev>
References: <296526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296526/commits/502c5d07a278cc6b79bfcbfad3bf887063a92028
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/tinycc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/tinycc/default.nix b/pkgs/development/compilers/tinycc/default.nix
index 3103c0d90d90..5645e37012f3 100644
--- a/pkgs/development/compilers/tinycc/default.nix
+++ b/pkgs/development/compilers/tinycc/default.nix
@@ -12,7 +12,7 @@
 let
   inherit
     (if stdenv.isDarwin
-     then darwin.apple_sdk_11_0.stdenv
+     then darwin.apple_sdk.stdenv
      else stdenv) mkDerivation;
 in
 mkDerivation (finalAttrs: {
