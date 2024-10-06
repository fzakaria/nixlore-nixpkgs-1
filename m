From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.drf-yasg: refactor
Date: Sun, 06 Oct 2024 09:02:27 +0000
Message-ID: <346826.patch.7943dadc5ce7@nixpkgs.nixlore.dev>
In-Reply-To: <346826@nixpkgs.nixlore.dev>
References: <346826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346826/commits/7943dadc5ce78c6bb8165532af43662689cd5ab7
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/drf-yasg/default.nix       | 44 +++++++++++++------
 1 file changed, 30 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/drf-yasg/default.nix b/pkgs/development/python-modules/drf-yasg/default.nix
index 1463ae7880b9..5870655c5b07 100644
--- a/pkgs/development/python-modules/drf-yasg/default.nix
+++ b/pkgs/development/python-modules/drf-yasg/default.nix
@@ -2,21 +2,25 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  inflection,
-  ruamel-yaml,
+  setuptools,
   setuptools-scm,
-  six,
-  coreapi,
+  django,
   djangorestframework,
-  pytestCheckHook,
-  pytest-django,
+  inflection,
+  packaging,
+  pytz,
+  pyyaml,
+  uritemplate,
   datadiff,
+  dj-database-url,
+  pytest-django,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "drf-yasg";
   version = "1.21.7";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -28,23 +32,35 @@ buildPythonPackage rec {
     sed -i "/packaging/d" requirements/base.txt
   '';
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
-  propagatedBuildInputs = [
-    six
-    inflection
-    ruamel-yaml
-    coreapi
+  dependencies = [
+    django
     djangorestframework
+    inflection
+    packaging
+    pytz
+    pyyaml
+    uritemplate
   ];
 
   nativeCheckInputs = [
     pytestCheckHook
     pytest-django
     datadiff
+    dj-database-url
   ];
 
-  # ImportError: No module named 'testproj.settings'
+  env.DJANGO_SETTINGS_MODULE = "testproj.settings.local";
+
+  preCheck = ''
+    cd testproj
+  '';
+
+  # a lot of libraries are missing
   doCheck = false;
 
   pythonImportsCheck = [ "drf_yasg" ];
