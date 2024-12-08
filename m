From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] cwltool: 3.1.20241024121129 -> 3.1.20241217163858
Date: Sun, 08 Dec 2024 17:48:13 +0000
Message-ID: <363303.patch.1e37779abba7@nixpkgs.nixlore.dev>
In-Reply-To: <363303@nixpkgs.nixlore.dev>
References: <363303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363303/commits/1e37779abba780aa938dc0b2deb0600f33f9f7ce
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/common-workflow-language/cwltool/releases/tag/3.1.20241217163858
---
 pkgs/by-name/cw/cwltool/package.nix | 48 ++++++++++++++++++-----------
 1 file changed, 30 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/cw/cwltool/package.nix b/pkgs/by-name/cw/cwltool/package.nix
index 3557406e52b0..70df85bbb630 100644
--- a/pkgs/by-name/cw/cwltool/package.nix
+++ b/pkgs/by-name/cw/cwltool/package.nix
@@ -6,39 +6,50 @@
   python3,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+let
+  py = python3.override {
+    packageOverrides = final: prev: {
+      # Requires "pydot >= 1.4.1, <3",
+      pydot = prev.pydot.overridePythonAttrs (old: rec {
+        version = "2.0.0";
+        src = old.src.override {
+          inherit version;
+          hash = "sha256-YCRq8hUSP6Bi8hzXkb5n3aI6bygN8J9okZ5jeh5PMjU=";
+        };
+        doCheck = false;
+      });
+    };
+  };
+in
+with py.pkgs;
+
+py.pkgs.buildPythonApplication rec {
   pname = "cwltool";
-  version = "3.1.20241024121129";
+  version = "3.1.20241217163858";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "common-workflow-language";
     repo = "cwltool";
     rev = "refs/tags/${version}";
-    hash = "sha256-MocgfELgis9b+byeDU7mDQcXnLhaWBtvGbqm7MtRdf8=";
+    hash = "sha256-46x/7ewnt1eTu+1GdmPUExpiFfYE3mN8N8VFMM4r1Vk=";
   };
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace-fail "ruamel.yaml >= 0.16, < 0.19" "ruamel.yaml" \
       --replace-fail "prov == 1.5.1" "prov" \
       --replace-fail '"schema-salad >= 8.7, < 9",' '"schema-salad",' \
       --replace-fail "PYTEST_RUNNER + " ""
-    substituteInPlace pyproject.toml \
-      --replace-fail "ruamel.yaml>=0.16.0,<0.18" "ruamel.yaml" \
-      --replace-fail "mypy==1.13.0" "mypy"
   '';
 
-  nativeBuildInputs =
-    [
-      git
-    ]
-    ++ (with python3.pkgs; [
-      setuptools
-      setuptools-scm
-    ]);
+  build-system = with py.pkgs; [
+    setuptools
+    setuptools-scm
+  ];
+
+  nativeBuildInputs = [ git ];
 
-  dependencies = with python3.pkgs; [
+  dependencies = with py.pkgs; [
     argcomplete
     bagit
     coloredlogs
@@ -50,6 +61,7 @@ python3.pkgs.buildPythonApplication rec {
     pydot
     rdflib
     requests
+    rich-argparse
     ruamel-yaml
     schema-salad
     shellescape
@@ -60,7 +72,7 @@ python3.pkgs.buildPythonApplication rec {
     typing-extensions
   ];
 
-  nativeCheckInputs = with python3.pkgs; [
+  nativeCheckInputs = with py.pkgs; [
     mock
     nodejs
     pytest-mock
@@ -89,7 +101,7 @@ python3.pkgs.buildPythonApplication rec {
     description = "Common Workflow Language reference implementation";
     homepage = "https://www.commonwl.org";
     changelog = "https://github.com/common-workflow-language/cwltool/releases/tag/${version}";
-    license = with licenses; [ asl20 ];
+    license = licenses.asl20;
     maintainers = with maintainers; [ veprbl ];
     mainProgram = "cwltool";
   };
