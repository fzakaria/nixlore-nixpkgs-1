From: =?utf-8?q?Pierre-=C3=89tienne_Meunier?= <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crate2nix: adding a hidden dependency to libsecret (loaded with dlopen) on Linux
Date: Fri, 25 Oct 2024 03:55:09 +0000
Message-ID: <351068.patch.2907b224d59c@nixpkgs.nixlore.dev>
In-Reply-To: <351068@nixpkgs.nixlore.dev>
References: <351068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351068/commits/2907b224d59c9dc52fedcec400df50ffa28469b2
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crate2nix/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/cr/crate2nix/package.nix b/pkgs/by-name/cr/crate2nix/package.nix
index 8016d2db2fe2..a53a6853d1f9 100644
--- a/pkgs/by-name/cr/crate2nix/package.nix
+++ b/pkgs/by-name/cr/crate2nix/package.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , rustPlatform
 , fetchFromGitHub
 , makeWrapper
@@ -6,6 +7,7 @@
 , nix
 , nix-prefetch-git
 , installShellFiles
+, libsecret
 ,
 }:
 
@@ -33,6 +35,9 @@ rustPlatform.buildRustPackage rec {
   doCheck = false;
 
   postInstall = ''
+    ${lib.optionalString stdenv.isLinux ''
+      patchelf --add-needed ${libsecret}/lib/libsecret-1.so.0 $out/bin/crate2nix
+    ''}
     wrapProgram $out/bin/crate2nix \
       --prefix PATH ":" ${
         lib.makeBinPath [
