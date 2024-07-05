From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.mohawk: refactor and remove nose
Date: Fri, 05 Jul 2024 05:33:47 +0000
Message-ID: <324732.patch.3c24ed54d9b8@nixpkgs.nixlore.dev>
In-Reply-To: <324732@nixpkgs.nixlore.dev>
References: <324732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324732/commits/3c24ed54d9b8907cb49fe8b80aff4fac76248569
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mohawk/default.nix         | 23 +++++++++++--------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/mohawk/default.nix b/pkgs/development/python-modules/mohawk/default.nix
index 4fab29c45967..7ce4e098086f 100644
--- a/pkgs/development/python-modules/mohawk/default.nix
+++ b/pkgs/development/python-modules/mohawk/default.nix
@@ -2,33 +2,36 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   mock,
-  nose,
-  pytest,
+  pynose,
+  pytestCheckHook,
   six,
 }:
 
 buildPythonPackage rec {
   pname = "mohawk";
   version = "1.1.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "08wppsv65yd0gdxy5zwq37yp6jmxakfz4a2yx5wwq2d222my786j";
+    hash = "sha256-0qDjqxCiCcx56V4o8t1UvUpz/RmY/+J7e6D5Yra+lyM=";
   };
 
-  propagatedBuildInputs = [ six ];
+  build-system = [ setuptools ];
+
+  dependencies = [ six ];
+
+  pythonImportsCheck = [ "mohawk" ];
 
   nativeCheckInputs = [
     mock
-    nose
-    pytest
+    pynose
+    pytestCheckHook
   ];
 
-  checkPhase = ''
-    pytest mohawk/tests.py
-  '';
+  pytestFlagsArray = [ "mohawk/tests.py" ];
 
   meta = {
     description = "Python library for Hawk HTTP authorization";
