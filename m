From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pysnmpcrypto: 0.0.4 -> 0.1.0
Date: Sat, 12 Oct 2024 18:15:44 +0000
Message-ID: <348125.patch.b2827916cdaa@nixpkgs.nixlore.dev>
In-Reply-To: <348125@nixpkgs.nixlore.dev>
References: <348125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348125/commits/b2827916cdaa3de54bf4b2146cd0af1ed87f2e20
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/etingof/pysnmpcrypto/blob/0.1.0/CHANGES.txt
---
 .../python-modules/pysnmpcrypto/default.nix   | 42 +++++++------------
 1 file changed, 15 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/python-modules/pysnmpcrypto/default.nix b/pkgs/development/python-modules/pysnmpcrypto/default.nix
index 73e3ed2e17b3..5aef1be75123 100644
--- a/pkgs/development/python-modules/pysnmpcrypto/default.nix
+++ b/pkgs/development/python-modules/pysnmpcrypto/default.nix
@@ -1,42 +1,30 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-
-  # build-system
-  setuptools,
-
-  # dependencies
   cryptography,
-  pycryptodomex,
-
-  # tests
+  fetchFromGitHub,
+  poetry-core,
   pytestCheckHook,
+  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "pysnmpcrypto";
-  version = "0.0.4";
+  version = "0.1.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-tjX7Ox7GY3uaADP1BQYhThbrhFdLHSWrAnu95MqlUSk=";
-  };
+  disabled = pythonOlder "3.8";
 
-  postPatch = ''
-    # ValueError: invalid literal for int() with base 10: 'post0' in File "<string>", line 104, in <listcomp>
-    substituteInPlace setup.py --replace \
-      "observed_version = [int(x) for x in setuptools.__version__.split('.')]" \
-      "observed_version = [36, 2, 0]"
-  '';
+  src = fetchFromGitHub {
+    owner = "lextudio";
+    repo = "pysnmpcrypto";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-gNRD8mSWVVLXwJjb3nT7IKnjTdwTutFDnQybgZTY2b0=";
+  };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
-    cryptography
-    pycryptodomex
-  ];
+  dependencies = [ cryptography ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -44,8 +32,8 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Strong crypto support for Python SNMP library";
-    homepage = "https://github.com/etingof/pysnmpcrypto";
-    changelog = "https://github.com/etingof/pysnmpcrypto/blob/${version}/CHANGES.txt";
+    homepage = "https://github.com/lextudio/pysnmpcrypto";
+    changelog = "https://github.com/lextudio/pysnmpcrypto/blob/v${version}/CHANGES.txt";
     license = licenses.bsd2;
     maintainers = [ ];
   };
