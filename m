From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brainflow: Remove with lib
Date: Thu, 18 Jul 2024 09:38:33 +0000
Message-ID: <328128.patch.878d821e4611@nixpkgs.nixlore.dev>
In-Reply-To: <328128@nixpkgs.nixlore.dev>
References: <328128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328128/commits/878d821e461170ea0a884f22f076399272ebd0af
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brainflow/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/br/brainflow/package.nix b/pkgs/by-name/br/brainflow/package.nix
index a2f43ab9005f..0c7f03ec4aad 100644
--- a/pkgs/by-name/br/brainflow/package.nix
+++ b/pkgs/by-name/br/brainflow/package.nix
@@ -47,13 +47,13 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  cmakeFlags = with lib; [
-    (cmakeBool "USE_LIBFTDI" useLibFTDI)
-    (cmakeBool "USE_OPENMP" useOpenMP)
-    (cmakeBool "BUILD_OYMOTION_SDK" false) # Needs a "GFORCE_SDK"
-    (cmakeBool "BUILD_BLUETOOTH" buildBluetooth)
-    (cmakeBool "BUILD_BLE" buildBluetoothLowEnergy)
-    (cmakeBool "BUILD_ONNX" buildONNX)
+  cmakeFlags = [
+    (lib.cmakeBool "USE_LIBFTDI" useLibFTDI)
+    (lib.cmakeBool "USE_OPENMP" useOpenMP)
+    (lib.cmakeBool "BUILD_OYMOTION_SDK" false) # Needs a "GFORCE_SDK"
+    (lib.cmakeBool "BUILD_BLUETOOTH" buildBluetooth)
+    (lib.cmakeBool "BUILD_BLE" buildBluetoothLowEnergy)
+    (lib.cmakeBool "BUILD_ONNX" buildONNX)
   ];
 
   buildInputs =
