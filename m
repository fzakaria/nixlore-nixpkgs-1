From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] python312Packages.eth-utils: tidy code up
Date: Mon, 13 Jan 2025 21:43:19 +0000
Message-ID: <373563.patch.4ee019941b6e@nixpkgs.nixlore.dev>
In-Reply-To: <373563@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563/commits/4ee019941b6efe7e69c98dae0a7744a0afda6961
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/eth-utils/default.nix      | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/eth-utils/default.nix b/pkgs/development/python-modules/eth-utils/default.nix
index feb07cbac013..b170e2443b30 100644
--- a/pkgs/development/python-modules/eth-utils/default.nix
+++ b/pkgs/development/python-modules/eth-utils/default.nix
@@ -1,33 +1,33 @@
 {
   lib,
-  fetchFromGitHub,
   buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  isPyPy,
+  # dependencies
   eth-hash,
   eth-typing,
   cytoolz,
-  hypothesis,
-  isPyPy,
-  pytestCheckHook,
-  pythonOlder,
-  setuptools,
   toolz,
+  # nativeCheckInputs
+  hypothesis,
   mypy,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "eth-utils";
   version = "5.1.0";
   pyproject = true;
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "eth-utils";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-uPzg1gUEsulQL2u22R/REHWx1ZtbMxvcXf6UgWqkDF4=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
   propagatedBuildInputs =
     [
@@ -39,8 +39,8 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     hypothesis
-    pytestCheckHook
     mypy
+    pytestCheckHook
   ] ++ eth-hash.optional-dependencies.pycryptodome;
 
   pythonImportsCheck = [ "eth_utils" ];
