From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/40] cargo-update: replace vendored with system libcurl
Date: Fri, 08 Nov 2024 05:11:30 +0000
Message-ID: <354399.patch.e84c8e1700eb@nixpkgs.nixlore.dev>
In-Reply-To: <354399@nixpkgs.nixlore.dev>
References: <354399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354399/commits/e84c8e1700eb09c399a013ca0ef06271a4e9d2e2
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-update/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-update/package.nix b/pkgs/by-name/ca/cargo-update/package.nix
index 2a41ee0cfae6..781370c64684 100644
--- a/pkgs/by-name/ca/cargo-update/package.nix
+++ b/pkgs/by-name/ca/cargo-update/package.nix
@@ -30,17 +30,15 @@ rustPlatform.buildRustPackage rec {
     installShellFiles
     pkg-config
     ronn
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    curl
   ];
 
   buildInputs = [
+    curl
     libgit2
     libssh2
     openssl
     zlib
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    curl
     darwin.apple_sdk.frameworks.Security
   ];
 
