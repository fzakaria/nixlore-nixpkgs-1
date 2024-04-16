From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python312Packages.sigstore: 2.1.5 -> 3.0.0
Date: Tue, 16 Apr 2024 20:16:46 +0000
Message-ID: <304626.patch.1a2ceb8558de@nixpkgs.nixlore.dev>
In-Reply-To: <304626@nixpkgs.nixlore.dev>
References: <304626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304626/commits/1a2ceb8558de24178b876b9a81102af261c3b18a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sigstore/sigstore-python/compare/refs/tags/v2.1.5...v3.0.0

Changelog: https://github.com/sigstore/sigstore-python/blob/3.0.0/CHANGELOG.md
---
 .../python-modules/sigstore/default.nix          | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sigstore/default.nix b/pkgs/development/python-modules/sigstore/default.nix
index 56d7ecd6c5e9..90627a31b05a 100644
--- a/pkgs/development/python-modules/sigstore/default.nix
+++ b/pkgs/development/python-modules/sigstore/default.nix
@@ -7,13 +7,16 @@
   flit-core,
   id,
   importlib-resources,
+  platformdirs,
   pretend,
+  pyasn1,
   pydantic,
   pyjwt,
   pyopenssl,
   pytestCheckHook,
   pythonOlder,
   requests,
+  rfc8785,
   rich,
   securesystemslib,
   sigstore-protobuf-specs,
@@ -23,7 +26,7 @@
 
 buildPythonPackage rec {
   pname = "sigstore-python";
-  version = "2.1.5";
+  version = "3.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -32,7 +35,7 @@ buildPythonPackage rec {
     owner = "sigstore";
     repo = "sigstore-python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-lqmrM4r1yPVCcvWNC9CKYMyryuIyliI2Y+TAYgAwA1Y=";
+    hash = "sha256-AL1YXlgXRxA4tobPdSDfDGTYWhs/BS4bVrYBVQ9P6yM=";
   };
 
   build-system = [ flit-core ];
@@ -42,16 +45,19 @@ buildPythonPackage rec {
     cryptography
     id
     importlib-resources
+    platformdirs
+    pyasn1
     pydantic
     pyjwt
     pyopenssl
     requests
+    rfc8785
     rich
     securesystemslib
     sigstore-protobuf-specs
     sigstore-rekor-types
     tuf
-  ];
+  ] ++ lib.optionals (pythonOlder "3.11") [ importlib-resources ];
 
   nativeCheckInputs = [
     pretend
@@ -72,7 +78,11 @@ buildPythonPackage rec {
     "test_init_url"
     "test_production"
     "test_sct_verify_keyring"
+    "test_sign_dsse"
+    "test_sign_prehashed"
     "test_sign_rekor_entry_consistent"
+    "test_store_reads_root_json"
+    "test_store_reads_targets_json"
     "test_verification_materials_retrieves_rekor_entry"
     "test_verifier"
   ];
