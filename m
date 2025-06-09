From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.paddle2onnx: 2.0.0 -> 2.0.1
Date: Mon, 09 Jun 2025 06:00:35 +0000
Message-ID: <415202.patch.462bc454090e@nixpkgs.nixlore.dev>
In-Reply-To: <415202@nixpkgs.nixlore.dev>
References: <415202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415202/commits/462bc454090e5f8ae97e37e0065d3994233a174b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/paddle2onnx/default.nix    | 23 +++++++++++--------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/paddle2onnx/default.nix b/pkgs/development/python-modules/paddle2onnx/default.nix
index 4a619b48b087..bf6dae50e388 100644
--- a/pkgs/development/python-modules/paddle2onnx/default.nix
+++ b/pkgs/development/python-modules/paddle2onnx/default.nix
@@ -6,10 +6,11 @@
   pythonAtLeast,
   python,
   onnx,
+  paddlepaddle,
 }:
 let
   pname = "paddle2onnx";
-  version = "2.0.0";
+  version = "2.0.1";
   format = "wheel";
   pyShortVersion = "cp${builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion}";
   src = fetchPypi {
@@ -17,8 +18,8 @@ let
     dist = pyShortVersion;
     python = pyShortVersion;
     abi = pyShortVersion;
-    platform = "manylinux_2_12_x86_64.manylinux2010_x86_64";
-    hash = "sha256-9lkQLBHd/EWiuRu40Z6bBCrmqCgCW3xAx/bxmeSJJ8g=";
+    platform = "manylinux_2_24_x86_64.manylinux_2_28_x86_64";
+    hash = "sha256-RCD6iTvzhGrFjW02lasTwQoM+Xa68Q5b6Ito3KvqdHg=";
   };
 in
 buildPythonPackage {
@@ -29,16 +30,20 @@ buildPythonPackage {
     format
     ;
 
-  disabled = pythonOlder "3.8" || pythonAtLeast "3.11";
+  disabled = pythonOlder "3.12" || pythonAtLeast "3.13";
 
-  propagatedBuildInputs = [ onnx ];
+  dependencies = [
+    onnx
+    paddlepaddle
+  ];
 
-  meta = with lib; {
+  meta = {
     description = "ONNX Model Exporter for PaddlePaddle";
     homepage = "https://github.com/PaddlePaddle/Paddle2ONNX";
     changelog = "https://github.com/PaddlePaddle/Paddle2ONNX/releases/tag/v${version}";
-    license = licenses.asl20;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ happysalada ];
+    mainProgram = "paddle2onnx";
+    license = lib.licenses.asl20;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ happysalada ];
   };
 }
