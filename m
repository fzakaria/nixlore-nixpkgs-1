From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] Revert "LPCNet: unbreak on clang"
Date: Mon, 05 May 2025 10:54:45 +0000
Message-ID: <404338.patch.a602bbe57cc0@nixpkgs.nixlore.dev>
In-Reply-To: <404338@nixpkgs.nixlore.dev>
References: <404338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404338/commits/a602bbe57cc0fc5de1d5c4986e4adefde3d54cc6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 4a48f9d497ef818a1f86157a5773dc9c55075e34.
---
 pkgs/by-name/lp/LPCNet/package.nix | 20 +-------------------
 1 file changed, 1 insertion(+), 19 deletions(-)

diff --git a/pkgs/by-name/lp/LPCNet/package.nix b/pkgs/by-name/lp/LPCNet/package.nix
index c7bf42a7d7e9..0fe4dbff872c 100644
--- a/pkgs/by-name/lp/LPCNet/package.nix
+++ b/pkgs/by-name/lp/LPCNet/package.nix
@@ -7,7 +7,6 @@
   codec2,
   # for tests
   octave,
-  sox,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -48,30 +47,13 @@ stdenv.mkDerivation (finalAttrs: {
     codec2
   ];
 
-  cmakeFlags = lib.optionals (stdenv.cc.isClang && stdenv.hostPlatform.isAarch64) [
-    # unsupported option '-mfpu=' for target 'x86_64-apple-darwin'
-    "-DNEON=OFF"
-  ];
-
   nativeCheckInputs = [
     octave
-    sox
-  ];
-
-  disabledTests = lib.optionals (stdenv.cc.isClang && stdenv.hostPlatform.isAarch64) [
-    # disable tests that require NEON
-    "SIMD_functions"
   ];
 
   doCheck = true;
-  checkPhase = ''
-    runHook preCheck
-
+  preCheck = ''
     export LD_LIBRARY_PATH="$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}/build/source/build/src"
-
-    ctest -j 1 --output-on-failure -E '^${lib.concatStringsSep "|" finalAttrs.disabledTests}$'
-
-    runHook postCheck
   '';
 
   meta = {
