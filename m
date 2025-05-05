From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] LPCNet: Remove unneeded octave from nativeCheckInputs
Date: Mon, 05 May 2025 10:54:46 +0000
Message-ID: <404338.patch.e664969a9c6b@nixpkgs.nixlore.dev>
In-Reply-To: <404338@nixpkgs.nixlore.dev>
References: <404338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404338/commits/e664969a9c6bb312c48ec869b4024a0d20ab80d1
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lp/LPCNet/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/lp/LPCNet/package.nix b/pkgs/by-name/lp/LPCNet/package.nix
index 0fe4dbff872c..4bfebeeef716 100644
--- a/pkgs/by-name/lp/LPCNet/package.nix
+++ b/pkgs/by-name/lp/LPCNet/package.nix
@@ -5,8 +5,6 @@
   fetchurl,
   cmake,
   codec2,
-  # for tests
-  octave,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -47,10 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
     codec2
   ];
 
-  nativeCheckInputs = [
-    octave
-  ];
-
   doCheck = true;
   preCheck = ''
     export LD_LIBRARY_PATH="$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}/build/source/build/src"
