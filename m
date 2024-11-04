From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] sile: use finalAttrs.finalPackage when needed
Date: Mon, 04 Nov 2024 09:01:57 +0000
Message-ID: <353607.patch.fca1f18de944@nixpkgs.nixlore.dev>
In-Reply-To: <353607@nixpkgs.nixlore.dev>
References: <353607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353607/commits/fca1f18de9448d0861879ac454b5382bc32d221f
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sile/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/sile/package.nix b/pkgs/by-name/si/sile/package.nix
index 1ac53835d37e..c032f9381a0b 100644
--- a/pkgs/by-name/si/sile/package.nix
+++ b/pkgs/by-name/si/sile/package.nix
@@ -15,7 +15,6 @@
   makeFontsConf,
   gentium,
   runCommand,
-  sile,
 }:
 
 let
@@ -86,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
         {
           nativeBuildInputs = [
             poppler_utils
-            sile
+            finalAttrs.finalPackage
           ];
           inherit (finalAttrs) FONTCONFIG_FILE;
         }
