From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] python312Packages.yarl: 1.9.4 -> 1.13.1
Date: Tue, 17 Sep 2024 21:40:18 +0000
Message-ID: <342653.patch.2c2d71985767@nixpkgs.nixlore.dev>
In-Reply-To: <342653@nixpkgs.nixlore.dev>
References: <342653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342653/commits/2c2d71985767f75fed36ac259aa574c49ad348a6
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aio-libs/yarl/compare/refs/tags/v1.9.4...v1.13.1

Changelog: https://github.com/aio-libs/yarl/blob/v1.13.1/CHANGES.rst
---
 .../python-modules/yarl/default.nix           | 27 +++++++++----------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/yarl/default.nix b/pkgs/development/python-modules/yarl/default.nix
index 0fd0f0ae6898..356e3f792639 100644
--- a/pkgs/development/python-modules/yarl/default.nix
+++ b/pkgs/development/python-modules/yarl/default.nix
@@ -1,45 +1,43 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   pythonOlder,
   cython,
   expandvars,
   setuptools,
   idna,
   multidict,
-  typing-extensions,
+  pytest-cov-stub,
   pytest-xdist,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "yarl";
-  version = "1.9.4";
+  version = "1.13.1";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-Vm24ZxfPgIC5m1iwg7dzqQiuQPBmgeh+WJqXb6+CRr8=";
+  src = fetchFromGitHub {
+    owner = "aio-libs";
+    repo = "yarl";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-I6/c5Q6/SRw8PIW4rPLKhVRVPRIC+n+Cz+UrKn5Pv/0=";
   };
 
-  postPatch = ''
-    sed -i '/cov/d' pytest.ini
-  '';
-
-  nativeBuildInputs = [
+  build-system = [
     cython
     expandvars
     setuptools
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     idna
     multidict
-  ] ++ lib.optionals (pythonOlder "3.8") [ typing-extensions ];
+  ];
 
   preCheck = ''
     # don't import yarl from ./ so the C extension is available
@@ -47,6 +45,7 @@ buildPythonPackage rec {
   '';
 
   nativeCheckInputs = [
+    pytest-cov-stub
     pytest-xdist
     pytestCheckHook
   ];
