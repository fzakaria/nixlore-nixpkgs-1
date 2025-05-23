From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.tinygrad: skip failing test
Date: Fri, 23 May 2025 15:11:54 +0000
Message-ID: <410199.patch.1e43d85c3e09@nixpkgs.nixlore.dev>
In-Reply-To: <410199@nixpkgs.nixlore.dev>
References: <410199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410199/commits/1e43d85c3e09ce042269a035f2640ee475a70dd5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinygrad/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
index cf4e0c43162a..c7b75ac452ab 100644
--- a/pkgs/development/python-modules/tinygrad/default.nix
+++ b/pkgs/development/python-modules/tinygrad/default.nix
@@ -178,6 +178,11 @@ buildPythonPackage rec {
       # AssertionError: 2.1376906810000946 not less than 2.0
       "test_recursive_pad"
 
+      # Since updated onnx to 1.18.0:
+      # onnxruntime.capi.onnxruntime_pybind11_state.Fail: [ONNXRuntimeError] : 1 : FAIL : Load model from ...
+      # Unsupported model IR version: 11, max supported IR version: 10
+      "test_quant_128"
+
       # Require internet access
       "test_benchmark_openpilot_model"
       "test_bn_alone"
