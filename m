From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] python313Packages.slixmpp: fix build and modernize
Date: Thu, 03 Apr 2025 21:35:23 +0000
Message-ID: <395862.patch.c7115c1fc3ae@nixpkgs.nixlore.dev>
In-Reply-To: <395862@nixpkgs.nixlore.dev>
References: <395862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395862/commits/c7115c1fc3aec28b024a75c8fbe4010bb23bdaae
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/slixmpp/default.nix        | 46 +++++++++++++++----
 1 file changed, 36 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/slixmpp/default.nix b/pkgs/development/python-modules/slixmpp/default.nix
index cad4defb2dfb..1a7d410e790d 100644
--- a/pkgs/development/python-modules/slixmpp/default.nix
+++ b/pkgs/development/python-modules/slixmpp/default.nix
@@ -3,19 +3,23 @@
   buildPythonPackage,
   aiodns,
   aiohttp,
+  cryptography,
+  defusedxml,
+  emoji,
   fetchPypi,
   gnupg,
   pyasn1,
   pyasn1-modules,
   pytestCheckHook,
   replaceVars,
+  rustPlatform,
   pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "slixmpp";
   version = "1.10.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.9";
 
@@ -24,25 +28,47 @@ buildPythonPackage rec {
     hash = "sha256-RrxdAVB8tChcglXOXHF8C19o5U38HxcSiDmY1tciV4o=";
   };
 
-  propagatedBuildInputs = [
+  patches = [
+    (replaceVars ./hardcode-gnupg-path.patch {
+      inherit gnupg;
+    })
+  ];
+
+  build-system = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname src;
+    hash = "sha256-CeuClBYEG2YCm5lnxFs5RhjIgYEOe76rzHpauLZeQR0=";
+  };
+
+  dependencies = [
     aiodns
-    aiohttp
     pyasn1
     pyasn1-modules
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  optional-dependencies = {
+    xep-0363 = [ aiohttp ];
+    xep-0444-compliance = [ emoji ];
+    xep-0464 = [ cryptography ];
+    safer-xml-parserig = [ defusedxml ];
+  };
 
-  patches = [
-    (replaceVars ./hardcode-gnupg-path.patch {
-      inherit gnupg;
-    })
-  ];
+  nativeCheckInputs = [ pytestCheckHook ] ++ lib.flatten (lib.attrValues optional-dependencies);
+
+  preCheck = ''
+    # don't test against pure python version in the source tree
+    rm -rf slixmpp
+  '';
 
   disabledTestPaths = [
+    # Exclude integration tests
+    "itests/"
     # Exclude live tests
     "tests/live_test.py"
-    "tests/test_xep_0454.py"
   ];
 
   pythonImportsCheck = [ "slixmpp" ];
