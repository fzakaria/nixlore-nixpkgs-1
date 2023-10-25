From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] syncstorage-rs: remove unused openssl input
Date: Wed, 25 Oct 2023 20:27:18 +0000
Message-ID: <263432.patch.bc6de050b407@nixpkgs.nixlore.dev>
In-Reply-To: <263432@nixpkgs.nixlore.dev>
References: <263432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263432/commits/bc6de050b4071a6a39ec879a0eeda729776b182a
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it was necessary in the past, but apparently no longer. must've been
removed in 0.14 and forgotten there.
---
 pkgs/servers/syncstorage-rs/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/servers/syncstorage-rs/default.nix b/pkgs/servers/syncstorage-rs/default.nix
index 9285e18f09b3..399c56376ecf 100644
--- a/pkgs/servers/syncstorage-rs/default.nix
+++ b/pkgs/servers/syncstorage-rs/default.nix
@@ -2,7 +2,6 @@
 , rustPlatform
 , pkg-config
 , python3
-, openssl
 , cmake
 , libmysqlclient
 , makeBinaryWrapper
@@ -39,7 +38,6 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     libmysqlclient
-    openssl
   ];
 
   preFixup = ''
