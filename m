From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/50] c2patool: migrate to new apple-sdk pattern
Date: Wed, 13 Nov 2024 01:03:09 +0000
Message-ID: <355564.patch.586f115fc2a6@nixpkgs.nixlore.dev>
In-Reply-To: <355564@nixpkgs.nixlore.dev>
References: <355564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355564/commits/586f115fc2a639fb6fbc8abf3043cd334ec0f573
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c2/c2patool/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/c2/c2patool/package.nix b/pkgs/by-name/c2/c2patool/package.nix
index b86ab21f944d..5227bce3aeb7 100644
--- a/pkgs/by-name/c2/c2patool/package.nix
+++ b/pkgs/by-name/c2/c2patool/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   rustPlatform,
   libiconv,
-  darwin,
   openssl,
   pkg-config,
   git,
@@ -29,13 +28,8 @@ rustPlatform.buildRustPackage rec {
     git
     pkg-config
   ];
-  buildInputs =
-    [ openssl ]
-    ++ lib.optional stdenv.hostPlatform.isDarwin [
-      libiconv
-      darwin.apple_sdk.frameworks.CoreServices
-      darwin.apple_sdk.frameworks.Carbon
-    ];
+
+  buildInputs = [ openssl ];
 
   checkFlags = [
     # These tests rely on additional executables to be compiled to "target/debug/".
