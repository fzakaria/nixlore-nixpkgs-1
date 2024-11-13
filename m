From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/50] caligula: migrate to new apple-sdk pattern
Date: Wed, 13 Nov 2024 01:03:11 +0000
Message-ID: <355564.patch.a69ce092a04f@nixpkgs.nixlore.dev>
In-Reply-To: <355564@nixpkgs.nixlore.dev>
References: <355564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355564/commits/a69ce092a04fe2551d580a66dfa56d0257143ec3
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caligula/package.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/by-name/ca/caligula/package.nix b/pkgs/by-name/ca/caligula/package.nix
index 7f5d2208e2a6..3ca824eea497 100644
--- a/pkgs/by-name/ca/caligula/package.nix
+++ b/pkgs/by-name/ca/caligula/package.nix
@@ -3,8 +3,6 @@
   rustPlatform,
   fetchFromGitHub,
   llvmPackages,
-  stdenv,
-  darwin,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -24,16 +22,6 @@ rustPlatform.buildRustPackage rec {
     LIBCLANG_PATH = "${lib.getLib llvmPackages.libclang}/lib";
   };
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin (
-    with darwin.apple_sdk.frameworks;
-    [
-      Cocoa
-      IOKit
-      Foundation
-      DiskArbitration
-    ]
-  );
-
   RUSTFLAGS = "--cfg tracing_unstable";
 
   meta = with lib; {
