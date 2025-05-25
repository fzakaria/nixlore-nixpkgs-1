From: "John Rodewald" <jnrodewald99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gex: fix Darwin build
Date: Sun, 25 May 2025 09:47:55 +0000
Message-ID: <410749.patch.d5c77fd3fb83@nixpkgs.nixlore.dev>
In-Reply-To: <410749@nixpkgs.nixlore.dev>
References: <410749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410749/commits/d5c77fd3fb83b3f983088ff516ca3b00c08c26dd
X-GitHub-Login: john-rodewald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`zlib` dependency was missing.
---
 pkgs/by-name/ge/gex/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ge/gex/package.nix b/pkgs/by-name/ge/gex/package.nix
index 0ecba4acd1e0..d0422f2b142c 100644
--- a/pkgs/by-name/ge/gex/package.nix
+++ b/pkgs/by-name/ge/gex/package.nix
@@ -5,6 +5,8 @@
   pkg-config,
   libgit2,
   nix-update-script,
+  zlib,
+  stdenv,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -24,7 +26,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     libgit2
-  ];
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ zlib ];
 
   env = {
     LIBGIT2_NO_VENDOR = 1;
