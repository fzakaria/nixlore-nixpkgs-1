From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.outcome: refactor
Date: Tue, 21 May 2024 18:34:16 +0000
Message-ID: <313453.patch.992009876f15@nixpkgs.nixlore.dev>
In-Reply-To: <313453@nixpkgs.nixlore.dev>
References: <313453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313453/commits/992009876f150963b38c8e828b84714745d2c55b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/outcome/default.nix        | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/outcome/default.nix b/pkgs/development/python-modules/outcome/default.nix
index 7aa65b2d1d22..b5c0b4ba1b9b 100644
--- a/pkgs/development/python-modules/outcome/default.nix
+++ b/pkgs/development/python-modules/outcome/default.nix
@@ -1,32 +1,42 @@
 { lib
+, attrs
 , buildPythonPackage
 , fetchPypi
+, pythonOlder
 , setuptools
-, attrs
-, pytest
 }:
 
 buildPythonPackage rec {
   pname = "outcome";
   version = "1.3.0.post0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-nc8C5l8pcbgAR7N3Ro5yomjhXArzzxI45v8U9/kRQ7g=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
   ];
 
-  nativeCheckInputs = [ pytest ];
-  propagatedBuildInputs = [ attrs ];
+  dependencies = [
+    attrs
+  ];
+
   # Has a test dependency on trio, which depends on outcome.
   doCheck = false;
 
+  pythonImportsCheck = [
+    "outcome"
+  ];
+
   meta = {
-    description = "Capture the outcome of Python function calls.";
+    description = "Capture the outcome of Python function calls";
     homepage = "https://github.com/python-trio/outcome";
+    changelog = "https://github.com/python-trio/outcome/releases/tag/v${version}";
     license = with lib.licenses; [ mit asl20 ];
     maintainers = with lib.maintainers; [ catern ];
   };
