From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.spacy-curated-transformers: 0.3.0 -> 2.1.2
Date: Sun, 18 May 2025 21:04:52 +0000
Message-ID: <408496.patch.be5c87fa1f4a@nixpkgs.nixlore.dev>
In-Reply-To: <408496@nixpkgs.nixlore.dev>
References: <408496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408496/commits/be5c87fa1f4aa8f73a3904498866f2a871c7b7eb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/explosion/spacy-curated-transformers/compare/refs/tags/release-v0.3.0...release-v2.1.2

Changelog: https://github.com/explosion/spacy-curated-transformers/releases/tag/v2.1.2
---
 .../curated-transformers/default.nix               |  6 +++---
 .../spacy-curated-transformers/default.nix         | 14 +++++++++-----
 2 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/curated-transformers/default.nix b/pkgs/development/python-modules/curated-transformers/default.nix
index 1c6fd8fdad10..4c09d4cff8d2 100644
--- a/pkgs/development/python-modules/curated-transformers/default.nix
+++ b/pkgs/development/python-modules/curated-transformers/default.nix
@@ -36,11 +36,11 @@ buildPythonPackage rec {
   # models from Hugging Face Hub.
   pythonImportsCheck = [ "curated_transformers" ];
 
-  meta = with lib; {
+  meta = {
     description = "PyTorch library of curated Transformer models and their composable components";
     homepage = "https://github.com/explosion/curated-transformers";
     changelog = "https://github.com/explosion/curated-transformers/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ danieldk ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ danieldk ];
   };
 }
diff --git a/pkgs/development/python-modules/spacy-curated-transformers/default.nix b/pkgs/development/python-modules/spacy-curated-transformers/default.nix
index 8624f1f003ff..33a507af91d7 100644
--- a/pkgs/development/python-modules/spacy-curated-transformers/default.nix
+++ b/pkgs/development/python-modules/spacy-curated-transformers/default.nix
@@ -11,18 +11,22 @@
 
 buildPythonPackage rec {
   pname = "spacy-curated-transformers";
-  version = "0.3.0";
+  version = "2.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "explosion";
     repo = "spacy-curated-transformers";
     tag = "release-v${version}";
-    hash = "sha256-3LL0ofVsyacMzLJtttg0Tl9SlkPex7TwWL/HVF4WkfI=";
+    hash = "sha256-Y3puV9fDN5mAugLPmXuoIbwUBpSMcmkq+oXAyYdmQew=";
   };
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "thinc"
+  ];
+
   dependencies = [
     curated-tokenizers
     curated-transformers
@@ -34,11 +38,11 @@ buildPythonPackage rec {
   # models from Hugging Face Hub.
   pythonImportsCheck = [ "spacy_curated_transformers" ];
 
-  meta = with lib; {
+  meta = {
     description = "spaCy entry points for Curated Transformers";
     homepage = "https://github.com/explosion/spacy-curated-transformers";
     changelog = "https://github.com/explosion/spacy-curated-transformers/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ danieldk ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ danieldk ];
   };
 }
