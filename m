From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.re-assert: refactor
Date: Wed, 01 Jan 2025 06:50:05 +0000
Message-ID: <369879.patch.a6910e210f03@nixpkgs.nixlore.dev>
In-Reply-To: <369879@nixpkgs.nixlore.dev>
References: <369879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369879/commits/a6910e210f038b198cac9542e88789edf036bca7
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/re-assert/default.nix      | 24 ++++++++++++-------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/re-assert/default.nix b/pkgs/development/python-modules/re-assert/default.nix
index 5dc156b15053..497908e994c2 100644
--- a/pkgs/development/python-modules/re-assert/default.nix
+++ b/pkgs/development/python-modules/re-assert/default.nix
@@ -1,23 +1,31 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  setuptools,
   regex,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
-  pname = "re_assert";
+  pname = "re-assert";
   version = "1.1.0";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "5172dfbd2047a15dff2347735dea7e495479cc7e58841199a4a4973256b20464";
+  src = fetchFromGitHub {
+    owner = "asottile";
+    repo = "re-assert";
+    tag = "v${version}";
+    hash = "sha256-UTXFTD3QOKIzjq05J9Ontv5h9aClOwlPYKFXfDnBWuc=";
   };
 
-  # No tests in archive
-  doCheck = false;
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ regex ];
+  dependencies = [ regex ];
+
+  pythonImportsCheck = [ "re_assert" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
     description = "Show where your regex match assertion failed";
