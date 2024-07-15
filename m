From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] efibootmgr: add version test
Date: Mon, 15 Jul 2024 17:45:12 +0000
Message-ID: <327436.patch.5b71d6c0d083@nixpkgs.nixlore.dev>
In-Reply-To: <327436@nixpkgs.nixlore.dev>
References: <327436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327436/commits/5b71d6c0d083c969ce9660f3be0c0dc57d4995ac
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ef/efibootmgr/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ef/efibootmgr/package.nix b/pkgs/by-name/ef/efibootmgr/package.nix
index 51f8391d37f7..c4bf04b5db32 100644
--- a/pkgs/by-name/ef/efibootmgr/package.nix
+++ b/pkgs/by-name/ef/efibootmgr/package.nix
@@ -2,20 +2,21 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  pkg-config,
   efivar,
   nix-update-script,
+  pkg-config,
   popt,
+  testers,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "efibootmgr";
   version = "18";
 
   src = fetchFromGitHub {
     owner = "rhboot";
     repo = "efibootmgr";
-    rev = version;
+    rev = finalAttrs.version;
     hash = "sha256-DYYQGALEn2+mRHgqCJsA7OQCF7xirIgQlWexZ9uoKcg=";
   };
 
@@ -34,16 +35,17 @@ stdenv.mkDerivation rec {
   installFlags = [ "prefix=${placeholder "out"}" ];
 
   passthru = {
+    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
     updateScript = nix-update-script { };
   };
 
   meta = {
     description = "Linux user-space application to modify the Intel Extensible Firmware Interface (EFI) Boot Manager";
     homepage = "https://github.com/rhboot/efibootmgr";
-    changelog = "https://github.com/rhboot/efibootmgr/releases/tag/${src.rev}";
+    changelog = "https://github.com/rhboot/efibootmgr/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ getchoo ];
     mainProgram = "efibootmgr";
     platforms = lib.platforms.linux;
   };
-}
+})
