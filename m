From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nixos-option: format
Date: Sun, 29 Dec 2024 15:15:04 +0000
Message-ID: <369151.patch.44ca368667b7@nixpkgs.nixlore.dev>
In-Reply-To: <369151@nixpkgs.nixlore.dev>
References: <369151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369151/commits/44ca368667b72c6b8719647aca29f0e43a71241c
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-option/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-option/package.nix b/pkgs/by-name/ni/nixos-option/package.nix
index 6170004a7aa1..1c84ce36b53e 100644
--- a/pkgs/by-name/ni/nixos-option/package.nix
+++ b/pkgs/by-name/ni/nixos-option/package.nix
@@ -1,13 +1,13 @@
 {
   lib,
-  makeWrapper,
-  stdenvNoCC,
+  coreutils,
   installShellFiles,
-  shellcheck,
-  nix,
   jq,
+  makeWrapper,
   man-db,
-  coreutils,
+  nix,
+  shellcheck,
+  stdenvNoCC,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -44,7 +44,9 @@ stdenvNoCC.mkDerivation {
   doInstallCheck = true;
   installCheckPhase = ''
     runHook preInstallCheck
+
     shellcheck $out/bin/nixos-option
+
     runHook postInstallCheck
   '';
 
@@ -52,10 +54,10 @@ stdenvNoCC.mkDerivation {
     wrapProgram $out/bin/nixos-option \
       --prefix PATH : ${
         lib.makeBinPath [
-          nix
+          coreutils
           jq
           man-db
-          coreutils
+          nix
         ]
       }
   '';
