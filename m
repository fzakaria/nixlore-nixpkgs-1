From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rustc: remove redundant libiconv dependency on darwin
Date: Thu, 15 May 2025 19:45:16 +0000
Message-ID: <407444.patch.4efa2ff7a1c0@nixpkgs.nixlore.dev>
In-Reply-To: <407444@nixpkgs.nixlore.dev>
References: <407444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407444/commits/4efa2ff7a1c0343a0a253fb02c7725d119a4321c
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libiconv is included in the SDK now.
---
 pkgs/development/compilers/rust/rustc.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 0e69639b0514..57cde4777efa 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -24,7 +24,6 @@
   xz,
   zlib,
   bintools,
-  libiconv,
   which,
   libffi,
   withBundledLLVM ? false,
@@ -350,7 +349,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs =
     [ openssl ]
     ++ optionals stdenv.hostPlatform.isDarwin [
-      libiconv
       zlib
     ]
     ++ optional (!withBundledLLVM) llvmShared.lib
