From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] weaver: unpin apple-sdk
Date: Tue, 24 Dec 2024 09:34:59 +0000
Message-ID: <367860.patch.155d71f72093@nixpkgs.nixlore.dev>
In-Reply-To: <367860@nixpkgs.nixlore.dev>
References: <367860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367860/commits/155d71f72093127195b28971c5941e3ff6b82454
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weaver/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/we/weaver/package.nix b/pkgs/by-name/we/weaver/package.nix
index 59611d550bc0..0b6c27a36499 100644
--- a/pkgs/by-name/we/weaver/package.nix
+++ b/pkgs/by-name/we/weaver/package.nix
@@ -1,9 +1,7 @@
 {
   lib,
-  stdenv,
   rustPlatform,
   fetchFromGitHub,
-  darwin,
   testers,
   weaver,
 }:
@@ -21,10 +19,6 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-r7l6/xeClphOI9kz/r36P0tTNHmSTKDhRL6KTVZNmvk=";
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin (
-    with darwin.apple_sdk_11_0.frameworks; [ SystemConfiguration ]
-  );
-
   checkFlags = [
     # Skip tests requiring network
     "--skip=test_cli_interface"
