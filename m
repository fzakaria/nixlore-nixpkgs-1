From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] LPCNet: unbreak on clang
Date: Fri, 02 May 2025 14:14:07 +0000
Message-ID: <403639.patch.4a48f9d497ef@nixpkgs.nixlore.dev>
In-Reply-To: <403639@nixpkgs.nixlore.dev>
References: <403639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403639/commits/4a48f9d497ef818a1f86157a5773dc9c55075e34
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Zexin Yuan <git@yzx9.xyz>
---
 pkgs/by-name/lp/LPCNet/package.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lp/LPCNet/package.nix b/pkgs/by-name/lp/LPCNet/package.nix
index 0fe4dbff872c..c7bf42a7d7e9 100644
--- a/pkgs/by-name/lp/LPCNet/package.nix
+++ b/pkgs/by-name/lp/LPCNet/package.nix
@@ -7,6 +7,7 @@
   codec2,
   # for tests
   octave,
+  sox,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -47,13 +48,30 @@ stdenv.mkDerivation (finalAttrs: {
     codec2
   ];
 
+  cmakeFlags = lib.optionals (stdenv.cc.isClang && stdenv.hostPlatform.isAarch64) [
+    # unsupported option '-mfpu=' for target 'x86_64-apple-darwin'
+    "-DNEON=OFF"
+  ];
+
   nativeCheckInputs = [
     octave
+    sox
+  ];
+
+  disabledTests = lib.optionals (stdenv.cc.isClang && stdenv.hostPlatform.isAarch64) [
+    # disable tests that require NEON
+    "SIMD_functions"
   ];
 
   doCheck = true;
-  preCheck = ''
+  checkPhase = ''
+    runHook preCheck
+
     export LD_LIBRARY_PATH="$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}/build/source/build/src"
+
+    ctest -j 1 --output-on-failure -E '^${lib.concatStringsSep "|" finalAttrs.disabledTests}$'
+
+    runHook postCheck
   '';
 
   meta = {
