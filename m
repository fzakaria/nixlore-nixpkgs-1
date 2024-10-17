From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cwltool: 3.1.20240708091337 -> 3.1.20241024121129
Date: Thu, 17 Oct 2024 22:49:51 +0000
Message-ID: <349418.patch.5f587e764d38@nixpkgs.nixlore.dev>
In-Reply-To: <349418@nixpkgs.nixlore.dev>
References: <349418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349418/commits/5f587e764d381cacb1c1f06d368ebfe591dbfb79
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/common-workflow-language/cwltool/compare/refs/tags/3.1.20241024121129...3.1.20241024121129

Changelog: https://github.com/common-workflow-language/cwltool/releases/tag/3.1.20241024121129
---
 .../science/misc/cwltool/default.nix          | 45 ++++++++++---------
 1 file changed, 24 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/science/misc/cwltool/default.nix b/pkgs/applications/science/misc/cwltool/default.nix
index 1c616866a173..3557406e52b0 100644
--- a/pkgs/applications/science/misc/cwltool/default.nix
+++ b/pkgs/applications/science/misc/cwltool/default.nix
@@ -1,41 +1,44 @@
-{ lib
-, fetchFromGitHub
-, git
-, nodejs
-, python3
+{
+  lib,
+  fetchFromGitHub,
+  git,
+  nodejs,
+  python3,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "cwltool";
-  version = "3.1.20240708091337";
+  version = "3.1.20241024121129";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "common-workflow-language";
     repo = "cwltool";
     rev = "refs/tags/${version}";
-    hash = "sha256-Umxh8sRBy7fC6+GrcN1q4iO0KVpmUhGPtnqZZK/6c9M=";
+    hash = "sha256-MocgfELgis9b+byeDU7mDQcXnLhaWBtvGbqm7MtRdf8=";
   };
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace "ruamel.yaml >= 0.16, < 0.19" "ruamel.yaml" \
-      --replace "prov == 1.5.1" "prov" \
-      --replace '"schema-salad >= 8.4.20230426093816, < 9",' "" \
-      --replace "PYTEST_RUNNER + " ""
+      --replace-fail "ruamel.yaml >= 0.16, < 0.19" "ruamel.yaml" \
+      --replace-fail "prov == 1.5.1" "prov" \
+      --replace-fail '"schema-salad >= 8.7, < 9",' '"schema-salad",' \
+      --replace-fail "PYTEST_RUNNER + " ""
     substituteInPlace pyproject.toml \
-      --replace "ruamel.yaml>=0.16.0,<0.18" "ruamel.yaml" \
-      --replace "mypy==1.10.0" "mypy==1.10.*"
+      --replace-fail "ruamel.yaml>=0.16.0,<0.18" "ruamel.yaml" \
+      --replace-fail "mypy==1.13.0" "mypy"
   '';
 
-  nativeBuildInputs = [
-    git
-  ] ++ (with python3.pkgs; [
-    setuptools
-    setuptools-scm
-  ]);
+  nativeBuildInputs =
+    [
+      git
+    ]
+    ++ (with python3.pkgs; [
+      setuptools
+      setuptools-scm
+    ]);
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     argcomplete
     bagit
     coloredlogs
@@ -84,10 +87,10 @@ python3.pkgs.buildPythonApplication rec {
 
   meta = with lib; {
     description = "Common Workflow Language reference implementation";
-    mainProgram = "cwltool";
     homepage = "https://www.commonwl.org";
     changelog = "https://github.com/common-workflow-language/cwltool/releases/tag/${version}";
     license = with licenses; [ asl20 ];
     maintainers = with maintainers; [ veprbl ];
+    mainProgram = "cwltool";
   };
 }
