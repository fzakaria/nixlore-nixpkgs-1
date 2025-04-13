From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.cramjam: fix eval
Date: Sun, 13 Apr 2025 14:21:05 +0000
Message-ID: <398382.patch.62adbc19f0cb@nixpkgs.nixlore.dev>
In-Reply-To: <398382@nixpkgs.nixlore.dev>
References: <398382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398382/commits/62adbc19f0cbe8b4e067bdd4a195ca25f5d6edb3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cramjam/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/cramjam/default.nix b/pkgs/development/python-modules/cramjam/default.nix
index c9f410ea3cea..76a8825b703e 100644
--- a/pkgs/development/python-modules/cramjam/default.nix
+++ b/pkgs/development/python-modules/cramjam/default.nix
@@ -56,12 +56,6 @@ buildPythonPackage rec {
     "benchmarks/test_bench.py"
   ];
 
-  disabledTests = [
-    # https://github.com/milesgranger/cramjam/issues/201
-    # https://github.com/HypothesisWorks/hypothesis/issues/4267
-    "test_variants_decompress_into"
-  ];
-
   pythonImportsCheck = [ "cramjam" ];
 
   meta = {
