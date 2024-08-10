From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bash-language-server: add version test
Date: Sat, 10 Aug 2024 14:55:28 +0000
Message-ID: <333701.patch.3c0b4d62a101@nixpkgs.nixlore.dev>
In-Reply-To: <333701@nixpkgs.nixlore.dev>
References: <333701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333701/commits/3c0b4d62a10151912b2b2d466229c2646d69407d
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bash-language-server/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ba/bash-language-server/package.nix b/pkgs/by-name/ba/bash-language-server/package.nix
index 46fd2fe26608..8b32874a30da 100644
--- a/pkgs/by-name/ba/bash-language-server/package.nix
+++ b/pkgs/by-name/ba/bash-language-server/package.nix
@@ -5,6 +5,7 @@
 , nodejs
 , makeBinaryWrapper
 , shellcheck
+, versionCheckHook
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,6 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     nodejs
     pnpm_8.configHook
     makeBinaryWrapper
+    versionCheckHook
   ];
   buildPhase = ''
     runHook preBuild
@@ -60,6 +62,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  doInstallCheck = true;
+
   meta = with lib; {
     description = "A language server for Bash";
     homepage = "https://github.com/bash-lsp/bash-language-server";
