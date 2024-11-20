From: "Pierre-Etienne Meunier" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Cargo: add the dependency to libsecret on Linux
Date: Wed, 20 Nov 2024 09:25:52 +0000
Message-ID: <357513.patch.9fbec1a1f96f@nixpkgs.nixlore.dev>
In-Reply-To: <357513@nixpkgs.nixlore.dev>
References: <357513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357513/commits/9fbec1a1f96f2198ce34656c56c9e87404f73902
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Private registries may require libsecret. However, that dependency is missed by Nix, since Cargo loads it via dlopen.
---
 pkgs/development/compilers/rust/cargo.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
index 6ece7c304fc5..ad23a16ce815 100644
--- a/pkgs/development/compilers/rust/cargo.nix
+++ b/pkgs/development/compilers/rust/cargo.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, pkgsHostHost
-, file, curl, pkg-config, python3, openssl, cmake, zlib
+, file, curl, pkg-config, python3, openssl, cmake, zlib, libsecret
 , installShellFiles, makeWrapper, rustPlatform, rustc
 , CoreFoundation, Security
 , auditable ? !cargo-auditable.meta.broken
@@ -51,6 +51,8 @@ rustPlatform.buildRustPackage.override {
       src/tools/cargo/src/etc/cargo.bashcomp.sh
 
     installShellCompletion --zsh src/tools/cargo/src/etc/_cargo
+  '' + lib.optionalString stdenv.isLinux ''
+    patchelf --add-needed ${libsecret}/lib/libsecret-1.so.0 $out/bin/cargo
   '';
 
   checkPhase = ''
