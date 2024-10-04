From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] craft-store: 2.6.1 -> 3.0.2
Date: Fri, 04 Oct 2024 10:33:02 +0000
Message-ID: <346400.patch.b5ffce12e8e8@nixpkgs.nixlore.dev>
In-Reply-To: <346400@nixpkgs.nixlore.dev>
References: <346400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346400/commits/b5ffce12e8e8d8ff2c4e0b9b94ee04bc4bfb6b45
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/craft-store/default.nix      | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/craft-store/default.nix b/pkgs/development/python-modules/craft-store/default.nix
index 4011b01d60d0..f9f8f73e8eb0 100644
--- a/pkgs/development/python-modules/craft-store/default.nix
+++ b/pkgs/development/python-modules/craft-store/default.nix
@@ -7,7 +7,7 @@
   setuptools-scm,
   pytest-check,
   pytest-mock,
-  pydantic_1,
+  pydantic,
   pyyaml,
   pytestCheckHook,
   keyring_24,
@@ -20,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "craft-store";
-  version = "2.6.2";
+  version = "3.0.2";
 
   pyproject = true;
 
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "canonical";
     repo = "craft-store";
     rev = "refs/tags/${version}";
-    hash = "sha256-QKfXOgAWMV1mVm32ZP3HQTJmWKm82dEDmy3fo5d67TU=";
+    hash = "sha256-l8WnuaMJN4/nZRkWoU6omgbd4hKR2m7YC+YVcvAqzcA=";
   };
 
   postPatch = ''
@@ -36,16 +36,13 @@ buildPythonPackage rec {
       --replace-fail "setuptools==" "setuptools>="
   '';
 
-  nativeBuildInputs = [
-    setuptools
-    setuptools-scm
-  ];
+  build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     keyring_24
     macaroonbakery
     overrides
-    pydantic_1
+    pydantic
     pyxdg
     requests
     requests-toolbelt
@@ -56,7 +53,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "craft_store" ];
 
   nativeCheckInputs = [
-    pydantic_1
+    pydantic
     pytest-check
     pytest-mock
     pytestCheckHook
