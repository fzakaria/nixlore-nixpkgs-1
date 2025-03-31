From: "osbm" <osmanfbayram@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coverage: 7.6.10 -> 7.8.0
Date: Mon, 31 Mar 2025 05:49:39 +0000
Message-ID: <394811.patch.f82f3d178494@nixpkgs.nixlore.dev>
In-Reply-To: <394811@nixpkgs.nixlore.dev>
References: <394811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394811/commits/f82f3d178494890e534b449e61e9a9fb098ef619
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/coverage/default.nix       | 27 ++++++++++---------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/coverage/default.nix b/pkgs/development/python-modules/coverage/default.nix
index 459887dc7fc1..33c60755a2fe 100644
--- a/pkgs/development/python-modules/coverage/default.nix
+++ b/pkgs/development/python-modules/coverage/default.nix
@@ -1,34 +1,37 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   mock,
-  pythonOlder,
   setuptools,
+  tox
 }:
 
 buildPythonPackage rec {
   pname = "coverage";
-  version = "7.6.10";
+  version = "7.8.0";
   pyproject = true;
 
-  # uses f strings
-  disabled = pythonOlder "3.5";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-f7EFMnyPjwaC4phD4v+Wr53L5bq47rSzmMajOhbYCiM=";
+  src = fetchFromGitHub {
+    owner = "nedbat";
+    repo = "coveragepy";
+    tag = version;
+    hash = "sha256-clnwx9Fa75aLfGe/MZVtIzE8Ah5EY7MQf8g11TSkl/c=";
   };
 
   nativeBuildInputs = [ setuptools ];
 
-  # No tests in archive
-  doCheck = false;
-  nativeCheckInputs = [ mock ];
+  nativeCheckInputs = [
+    mock
+    tox
+  ];
+
+  pythonImportsCheck = [ "coverage" ];
 
   meta = {
     description = "Code coverage measurement for python";
     homepage = "https://coverage.readthedocs.io/";
     license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ osbm ];
   };
 }
