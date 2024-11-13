From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/50] cook-cli: migrate to new apple-sdk pattern
Date: Wed, 13 Nov 2024 01:03:40 +0000
Message-ID: <355564.patch.9d612859c8e6@nixpkgs.nixlore.dev>
In-Reply-To: <355564@nixpkgs.nixlore.dev>
References: <355564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355564/commits/9d612859c8e6d608faba6416cb30be1c8df0c957
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cook-cli/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/co/cook-cli/package.nix b/pkgs/by-name/co/cook-cli/package.nix
index 5990e30bfe5a..da6c89df80d1 100644
--- a/pkgs/by-name/co/cook-cli/package.nix
+++ b/pkgs/by-name/co/cook-cli/package.nix
@@ -1,12 +1,10 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   buildNpmPackage,
   rustPlatform,
   pkg-config,
   openssl,
-  darwin,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "cook-cli";
@@ -26,10 +24,7 @@ rustPlatform.buildRustPackage rec {
     openssl
   ];
 
-  buildInputs = [
-    openssl
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.SystemConfiguration ];
-
+  buildInputs = [ openssl ];
   postPatch = ''
     rm -rf "ui/public"
     ln -s ${passthru.ui} "ui/public"
