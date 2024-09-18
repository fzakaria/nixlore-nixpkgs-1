From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] python312Packages.eth-keys: 0.5.0 -> 0.5.1
Date: Wed, 18 Sep 2024 08:02:12 +0000
Message-ID: <342749.patch.ae5710ae8403@nixpkgs.nixlore.dev>
In-Reply-To: <342749@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749/commits/ae5710ae8403e1aa122408a93a4ac6660a1e4af1
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/eth-keys/default.nix       | 30 +++++++------------
 1 file changed, 10 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/eth-keys/default.nix b/pkgs/development/python-modules/eth-keys/default.nix
index 964f4f08326d..566160e80fcb 100644
--- a/pkgs/development/python-modules/eth-keys/default.nix
+++ b/pkgs/development/python-modules/eth-keys/default.nix
@@ -18,20 +18,22 @@
 
 buildPythonPackage rec {
   pname = "eth-keys";
-  version = "0.5.0";
+  version = "0.5.1";
+
   pyproject = true;
+
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "eth-keys";
-    rev = "v${version}";
-    hash = "sha256-vyyaLCG2uIHXX0t93DmFq8/u0rZL+nsBsH2gfgjziyo=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-KRIN3Yxu0N+XL7zpkNJHaIoSB6YODus7LIQEgX9U0bI=";
   };
 
   build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     eth-typing
     eth-utils
   ];
@@ -48,29 +50,17 @@ buildPythonPackage rec {
     ++ lib.optional (!isPyPy) eth-hash.optional-dependencies.pysha3
     ++ lib.optional isPyPy eth-hash.optional-dependencies.pycryptodome;
 
-  disabledTests = [
-    # tests are broken
-    "test_compress_decompress_inversion"
-    "test_public_key_generation_is_equal"
-    "test_signing_is_equal"
-    "test_native_to_coincurve_recover"
-    "test_public_key_compression_is_equal"
-    "test_public_key_decompression_is_equal"
-    "test_signatures_with_high_s"
-    # timing sensitive
-    "test_encode_decode_pairings"
-  ];
-
   pythonImportsCheck = [ "eth_keys" ];
 
   passthru.optional-dependencies = {
     coincurve = [ coincurve ];
   };
 
-  meta = with lib; {
+  meta = {
+    changelog = "https://github.com/ethereum/eth-keys/blob/v${version}/CHANGELOG.rst";
     description = "Common API for Ethereum key operations";
     homepage = "https://github.com/ethereum/eth-keys";
-    license = licenses.mit;
-    maintainers = [ ];
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.FlorianFranzen ];
   };
 }
