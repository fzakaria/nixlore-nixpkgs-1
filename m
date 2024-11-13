From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.sigstore: 2.1.5 -> 3.5.1
Date: Wed, 13 Nov 2024 10:40:47 +0000
Message-ID: <355640.patch.1afe1f27d350@nixpkgs.nixlore.dev>
In-Reply-To: <355640@nixpkgs.nixlore.dev>
References: <355640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355640/commits/1afe1f27d35031f9e3366963181711e19a9e85df
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sigstore/default.nix            | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sigstore/default.nix b/pkgs/development/python-modules/sigstore/default.nix
index 52e6d927b82e..88ad6bb5d2f4 100644
--- a/pkgs/development/python-modules/sigstore/default.nix
+++ b/pkgs/development/python-modules/sigstore/default.nix
@@ -20,11 +20,14 @@
   sigstore-protobuf-specs,
   sigstore-rekor-types,
   tuf,
+  rfc8785,
+  pyasn1,
+  platformdirs,
 }:
 
 buildPythonPackage rec {
   pname = "sigstore-python";
-  version = "2.1.5";
+  version = "3.5.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -33,7 +36,7 @@ buildPythonPackage rec {
     owner = "sigstore";
     repo = "sigstore-python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-lqmrM4r1yPVCcvWNC9CKYMyryuIyliI2Y+TAYgAwA1Y=";
+    hash = "sha256-AMKe+R1sTXdxFAelJmRiEyDNe+T55KaGK3HUARqz3Tw=";
   };
 
   build-system = [ flit-core ];
@@ -46,6 +49,9 @@ buildPythonPackage rec {
     pydantic
     pyjwt
     pyopenssl
+    pyasn1
+    rfc8785
+    platformdirs
     requests
     rich
     securesystemslib
@@ -76,6 +82,10 @@ buildPythonPackage rec {
     "test_sign_rekor_entry_consistent"
     "test_verification_materials_retrieves_rekor_entry"
     "test_verifier"
+    "test_fix_bundle_fixes_missing_checkpoint"
+    "test_trust_root_bundled_get"
+    "test_fix_bundle_upgrades_bundle"
+    "test_trust_root_tuf_caches_and_requests"
   ];
 
   passthru.updateScript = nix-update-script { };
