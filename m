From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devenv: rm test binaries
Date: Thu, 08 Aug 2024 01:54:08 +0000
Message-ID: <333130.patch.e574a549ab5c@nixpkgs.nixlore.dev>
In-Reply-To: <333130@nixpkgs.nixlore.dev>
References: <333130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333130/commits/e574a549ab5c22d9d0405d2aed1ab4edeed5ad2e
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this change the devenv package contained "devenv-run-tests"
and "xtask" test binaries.
---
 pkgs/by-name/de/devenv/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
index 60e16f3c4c2a..68ebc9ff536e 100644
--- a/pkgs/by-name/de/devenv/package.nix
+++ b/pkgs/by-name/de/devenv/package.nix
@@ -43,6 +43,8 @@ in rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-fCXAFVmKns8uglbzyCznoVFGCU+Veq0t1h8T7i1P5XQ=";
 
+  buildAndTestSubdir = "devenv";
+
   nativeBuildInputs = [ makeWrapper pkg-config ];
 
   buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [
