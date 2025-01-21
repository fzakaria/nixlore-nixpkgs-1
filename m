From: "uncenter" <47499684+uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lune: use new darwin sdk pattern
Date: Tue, 21 Jan 2025 11:48:57 +0000
Message-ID: <375508.patch.323827b6bf32@nixpkgs.nixlore.dev>
In-Reply-To: <375508@nixpkgs.nixlore.dev>
References: <375508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375508/commits/323827b6bf32f14ba44a9e9ce1f10c5fbdfdf693
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lune/package.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/by-name/lu/lune/package.nix b/pkgs/by-name/lu/lune/package.nix
index 698bc92994e2..f7bdc03cf466 100644
--- a/pkgs/by-name/lu/lune/package.nix
+++ b/pkgs/by-name/lu/lune/package.nix
@@ -4,13 +4,8 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
-  darwin,
   cmake,
 }:
-
-let
-  inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
-in
 rustPlatform.buildRustPackage rec {
   pname = "lune";
   version = "0.8.9";
@@ -30,11 +25,6 @@ rustPlatform.buildRustPackage rec {
     cmake # required for libz-ng-sys
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    Security
-    SystemConfiguration
-  ];
-
   # error: linker `aarch64-linux-gnu-gcc` not found
   postPatch = ''
     rm .cargo/config.toml
