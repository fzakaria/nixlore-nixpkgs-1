From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/25] python312Packages.zope-location: refactor
Date: Mon, 30 Dec 2024 09:22:51 +0000
Message-ID: <369331.patch.04622d274f83@nixpkgs.nixlore.dev>
In-Reply-To: <369331@nixpkgs.nixlore.dev>
References: <369331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369331/commits/04622d274f83c2b2412067ede3833922850745c4
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zope-location/default.nix  | 52 ++++++++++++++-----
 1 file changed, 40 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/zope-location/default.nix b/pkgs/development/python-modules/zope-location/default.nix
index 19dfb93b98c9..8b4ff8bf7e88 100644
--- a/pkgs/development/python-modules/zope-location/default.nix
+++ b/pkgs/development/python-modules/zope-location/default.nix
@@ -1,32 +1,60 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  setuptools,
+  zope-interface,
   zope-proxy,
+  zope-schema,
+  zope-component,
+  zope-configuration,
+  unittestCheckHook,
 }:
 
 buildPythonPackage rec {
-  pname = "zope.location";
+  pname = "zope-location";
   version = "5.0";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-AW/qk0uX2tKwimTqfy+8PeVduwdMRh9m2HHHC/OqrqU=";
+  src = fetchFromGitHub {
+    owner = "zopefoundation";
+    repo = "zope.location";
+    tag = version;
+    hash = "sha256-C8tQ4qqzkQx+iU+Pm3iCEchtqOZT/qcYFSzJWzqlhnI=";
   };
 
-  propagatedBuildInputs = [ zope-proxy ];
+  build-system = [ setuptools ];
 
-  # ignore circular dependency on zope-schema
-  preBuild = ''
-    sed -i '/zope.schema/d' setup.py
+  dependencies = [
+    zope-interface
+    zope-proxy
+    zope-schema
+  ];
+
+  optional-dependencies = {
+    zcml = [ zope-configuration ];
+    component = [ zope-component ];
+  };
+
+  pythonImportsCheck = [ "zope.location" ];
+
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  # prevent cirtular import
+  preCheck = ''
+    rm src/zope/location/tests/test_configure.py
+    rm src/zope/location/tests/test_pickling.py
   '';
 
-  doCheck = false;
+  unittestFlagsArray = [ "src/zope/location/tests" ];
+
+  pythonNamespaces = [ "zope" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/zopefoundation/zope.location/";
     description = "Zope Location";
-    license = licenses.zpl20;
+    changelog = "https://github.com/zopefoundation/zope.location/blob/${src.tag}/CHANGES.rst";
+    license = lib.licenses.zpl21;
     maintainers = [ ];
   };
 }
