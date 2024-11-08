From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/40] cargo-update: use new darwin SDK pattern
Date: Fri, 08 Nov 2024 05:11:31 +0000
Message-ID: <354399.patch.c45e9ef09c02@nixpkgs.nixlore.dev>
In-Reply-To: <354399@nixpkgs.nixlore.dev>
References: <354399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354399/commits/c45e9ef09c022b59cda8c9aca504999f09d0478e
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-update/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-update/package.nix b/pkgs/by-name/ca/cargo-update/package.nix
index 781370c64684..5015c62d6cae 100644
--- a/pkgs/by-name/ca/cargo-update/package.nix
+++ b/pkgs/by-name/ca/cargo-update/package.nix
@@ -5,13 +5,11 @@
 , installShellFiles
 , pkg-config
 , ronn
-, stdenv
 , curl
 , libgit2
 , libssh2
 , openssl
 , zlib
-, darwin
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -38,8 +36,6 @@ rustPlatform.buildRustPackage rec {
     libssh2
     openssl
     zlib
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.Security
   ];
 
   postBuild = ''
