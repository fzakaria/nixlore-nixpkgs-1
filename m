From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.rapidocr-onnxruntime: unbreak, recreate the patch
Date: Thu, 06 Feb 2025 12:24:42 +0000
Message-ID: <379820.patch.9ea2a1de240a@nixpkgs.nixlore.dev>
In-Reply-To: <379820@nixpkgs.nixlore.dev>
References: <379820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379820/commits/9ea2a1de240a92529d6b481c22513676cadf1db2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-py-override-version-checking.patch  | 27 ++++++++++---------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/rapidocr-onnxruntime/setup-py-override-version-checking.patch b/pkgs/development/python-modules/rapidocr-onnxruntime/setup-py-override-version-checking.patch
index 227618c2a60c..3800ded38c6a 100644
--- a/pkgs/development/python-modules/rapidocr-onnxruntime/setup-py-override-version-checking.patch
+++ b/pkgs/development/python-modules/rapidocr-onnxruntime/setup-py-override-version-checking.patch
@@ -1,22 +1,23 @@
-diff --git a/setup_onnxruntime.py b/setup_onnxruntime.py
-index cd698d1..c6e8a33 100644
---- a/setup_onnxruntime.py
-+++ b/setup_onnxruntime.py
+diff --git i/setup_onnxruntime.py w/setup_onnxruntime.py
+index e9572e9..f5f3b32 100644
+--- i/setup_onnxruntime.py
++++ w/setup_onnxruntime.py
 @@ -6,7 +6,6 @@ from pathlib import Path
  from typing import List, Union
- 
+
  import setuptools
 -from get_pypi_latest_version import GetPyPiLatestVersion
- 
- 
+
+
  def read_txt(txt_path: Union[Path, str]) -> List[str]:
-@@ -26,16 +25,7 @@ def get_readme():
- 
+@@ -25,17 +24,7 @@ def get_readme():
+
+
  MODULE_NAME = "rapidocr_onnxruntime"
- 
+-
 -obtainer = GetPyPiLatestVersion()
 -latest_version = obtainer(MODULE_NAME)
--VERSION_NUM = obtainer.version_add_one(latest_version)
+-VERSION_NUM = obtainer.version_add_one(latest_version, add_patch=True)
 -
 -if len(sys.argv) > 2:
 -    match_str = " ".join(sys.argv[2:])
@@ -25,6 +26,6 @@ index cd698d1..c6e8a33 100644
 -        VERSION_NUM = matched_versions
 -sys.argv = sys.argv[:2]
 +VERSION_NUM = "@version@"
- 
+
  project_urls = {
-     "Documentation": "https://rapidai.github.io/RapidOCRDocs/docs/install_usage/rapidocr/usage/",
+     "Documentation": "https://rapidai.github.io/RapidOCRDocs",
