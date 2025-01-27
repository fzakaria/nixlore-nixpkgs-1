From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.rapidocr-onnxruntime: 1.4.1 -> 1.4.4
Date: Mon, 27 Jan 2025 08:22:30 +0000
Message-ID: <377242.patch.033bfed996fa@nixpkgs.nixlore.dev>
In-Reply-To: <377242@nixpkgs.nixlore.dev>
References: <377242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377242/commits/033bfed996fae1455f1ee1d133b9bb6a6c10bcee
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rapidocr-onnxruntime/default.nix   |  4 ++--
 .../setup-py-override-version-checking.patch          | 11 ++++++-----
 2 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
index 576b3fe11380..5c7f24c1ab32 100644
--- a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
+++ b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
@@ -21,13 +21,13 @@
   requests,
 }:
 let
-  version = "1.4.1";
+  version = "1.4.4";
 
   src = fetchFromGitHub {
     owner = "RapidAI";
     repo = "RapidOCR";
     tag = "v${version}";
-    hash = "sha256-6ohh4NSYqJ+i1JRdsKbcJZns07c+roVJ87r0lvBbExU=";
+    hash = "sha256-x0VELDKOffxbV3v0aDFJFuDC4YfsGM548XWgINmRc3M=";
   };
 
   models =
diff --git a/pkgs/development/python-modules/rapidocr-onnxruntime/setup-py-override-version-checking.patch b/pkgs/development/python-modules/rapidocr-onnxruntime/setup-py-override-version-checking.patch
index 227618c2a60c..13cf1b440e5d 100644
--- a/pkgs/development/python-modules/rapidocr-onnxruntime/setup-py-override-version-checking.patch
+++ b/pkgs/development/python-modules/rapidocr-onnxruntime/setup-py-override-version-checking.patch
@@ -1,5 +1,5 @@
 diff --git a/setup_onnxruntime.py b/setup_onnxruntime.py
-index cd698d1..c6e8a33 100644
+index e9572e9d84e3..f5f3b32c3beb 100644
 --- a/setup_onnxruntime.py
 +++ b/setup_onnxruntime.py
 @@ -6,7 +6,6 @@ from pathlib import Path
@@ -10,13 +10,14 @@ index cd698d1..c6e8a33 100644
  
  
  def read_txt(txt_path: Union[Path, str]) -> List[str]:
-@@ -26,16 +25,7 @@ def get_readme():
+@@ -25,17 +24,7 @@ def get_readme():
  
- MODULE_NAME = "rapidocr_onnxruntime"
  
+ MODULE_NAME = "rapidocr_onnxruntime"
+-
 -obtainer = GetPyPiLatestVersion()
 -latest_version = obtainer(MODULE_NAME)
--VERSION_NUM = obtainer.version_add_one(latest_version)
+-VERSION_NUM = obtainer.version_add_one(latest_version, add_patch=True)
 -
 -if len(sys.argv) > 2:
 -    match_str = " ".join(sys.argv[2:])
@@ -27,4 +28,4 @@ index cd698d1..c6e8a33 100644
 +VERSION_NUM = "@version@"
  
  project_urls = {
-     "Documentation": "https://rapidai.github.io/RapidOCRDocs/docs/install_usage/rapidocr/usage/",
+     "Documentation": "https://rapidai.github.io/RapidOCRDocs",
