From: "Nevil Seong" <nevil.seong@buzzvil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] unison-fsmonitor: switch new darwin SDK pattern
Date: Sun, 10 Nov 2024 03:47:16 +0000
Message-ID: <354907.patch.98c25c9a6e08@nixpkgs.nixlore.dev>
In-Reply-To: <354907@nixpkgs.nixlore.dev>
References: <354907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354907/commits/98c25c9a6e083d55968b166e4fe8dba82041422a
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unison-fsmonitor/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/un/unison-fsmonitor/package.nix b/pkgs/by-name/un/unison-fsmonitor/package.nix
index c52fe1e6aad6..c784772fb70e 100644
--- a/pkgs/by-name/un/unison-fsmonitor/package.nix
+++ b/pkgs/by-name/un/unison-fsmonitor/package.nix
@@ -1,9 +1,7 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   rustPlatform,
-  darwin,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -18,10 +16,6 @@ rustPlatform.buildRustPackage rec {
   };
   cargoHash = "sha256-i5FRTdilY1T25KefZjVS2aVQjfH6KrvO0c4Wwes6zYQ=";
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.CoreServices
-  ];
-
   checkFlags = [
     # accesses /usr/bin/env
     "--skip=test_follow_link"
