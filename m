From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] pixelflasher: mark as broken for python 3.11
Date: Tue, 20 Aug 2024 23:06:37 +0000
Message-ID: <336191.patch.2f562d46aba7@nixpkgs.nixlore.dev>
In-Reply-To: <336191@nixpkgs.nixlore.dev>
References: <336191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336191/commits/2f562d46aba7f1a575e824789720de28d6aa168d
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixelflasher/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pixelflasher/package.nix b/pkgs/by-name/pi/pixelflasher/package.nix
index 3532bae73ea7..ae74e453f9f2 100644
--- a/pkgs/by-name/pi/pixelflasher/package.nix
+++ b/pkgs/by-name/pi/pixelflasher/package.nix
@@ -22,8 +22,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-bksTk6Zbj8/4FQ7gUGXfJa+kkJE/bFbJF7A4AY6zIRk=";
   };
 
-  disabled = python3.pythonOlder "3.11";
-
   nativeBuildInputs = [
     copyDesktopItems
     python3.pkgs.pyinstaller
@@ -102,6 +100,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     mainProgram = "pixelflasher";
     platforms = lib.platforms.all;
-    broken = stdenv.hostPlatform.isDarwin;
+    broken = lib.versionOlder python3.version "3.11" || stdenv.hostPlatform.isDarwin;
   };
 })
