From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] LPCNet: Remove not doing anything prePatch
Date: Mon, 05 May 2025 10:54:47 +0000
Message-ID: <404338.patch.1aa107b5fc0f@nixpkgs.nixlore.dev>
In-Reply-To: <404338@nixpkgs.nixlore.dev>
References: <404338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404338/commits/1aa107b5fc0f44ebf6233ff9374cae326201123e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lp/LPCNet/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/lp/LPCNet/package.nix b/pkgs/by-name/lp/LPCNet/package.nix
index 4bfebeeef716..0af7e7e3fb94 100644
--- a/pkgs/by-name/lp/LPCNet/package.nix
+++ b/pkgs/by-name/lp/LPCNet/package.nix
@@ -33,10 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
       build/${finalAttrs.finalPackage.passthru.nnmodel.name}
   '';
 
-  prePatch = ''
-    patchShebangs *.sh unittest/*.sh
-  '';
-
   nativeBuildInputs = [
     cmake
   ];
