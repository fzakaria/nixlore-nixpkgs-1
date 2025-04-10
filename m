From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cramjam: disable broken test
Date: Thu, 10 Apr 2025 17:32:46 +0000
Message-ID: <397754.patch.a3902aace571@nixpkgs.nixlore.dev>
In-Reply-To: <397754@nixpkgs.nixlore.dev>
References: <397754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397754/commits/a3902aace571cbb8e8bdcefac4b66a192e9cf91b
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/development/python-modules/cramjam/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/cramjam/default.nix b/pkgs/development/python-modules/cramjam/default.nix
index 750ff3fa7076..2642b38697fc 100644
--- a/pkgs/development/python-modules/cramjam/default.nix
+++ b/pkgs/development/python-modules/cramjam/default.nix
@@ -54,6 +54,12 @@ buildPythonPackage rec {
     "benchmarks/test_bench.py"
   ];
 
+  disabledTests = [
+    # https://github.com/milesgranger/cramjam/issues/201
+    # https://github.com/HypothesisWorks/hypothesis/issues/4267
+    "test_variants_decompress_into"
+  ];
+
   pythonImportsCheck = [ "cramjam" ];
 
   meta = {
