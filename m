From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pdfminer-six: 20240706 -> 20250506
Date: Tue, 20 May 2025 23:19:44 +0000
Message-ID: <409226.patch.2747c473cc38@nixpkgs.nixlore.dev>
In-Reply-To: <409226@nixpkgs.nixlore.dev>
References: <409226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409226/commits/2747c473cc38a1db053934af833a182253e9b788
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pdfminer-six/default.nix   | 36 ++++++-------------
 .../disable-setuptools-git-versioning.patch   | 16 ---------
 2 files changed, 11 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pdfminer-six/disable-setuptools-git-versioning.patch

diff --git a/pkgs/development/python-modules/pdfminer-six/default.nix b/pkgs/development/python-modules/pdfminer-six/default.nix
index 0fd59cbd4aec..ea2ad1834ccf 100644
--- a/pkgs/development/python-modules/pdfminer-six/default.nix
+++ b/pkgs/development/python-modules/pdfminer-six/default.nix
@@ -2,53 +2,39 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
   cryptography,
   charset-normalizer,
-  pythonOlder,
   pytestCheckHook,
   setuptools,
-  replaceVars,
+  setuptools-scm,
   ocrmypdf,
 }:
 
 buildPythonPackage rec {
   pname = "pdfminer-six";
-  version = "20240706";
+  version = "20250506";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "pdfminer";
     repo = "pdfminer.six";
     tag = version;
-    hash = "sha256-aY7GQADRxeiclr6/G3RRgrPcl8rGiC85JYEIjIa+vG0=";
+    hash = "sha256-BE/HMl/e1KnkSc2jXU5Du5FMF+rCBv5AJ7a88oFrBgM=";
   };
 
-  patches = [
-    # https://github.com/pdfminer/pdfminer.six/pull/1027
-    (fetchpatch2 {
-      name = "fix-dereference-MediaBox.patch";
-      url = "https://github.com/pdfminer/pdfminer.six/pull/1027/commits/ad101c152c71431a21bfa5a8dbe33b3ba385ceec.patch?full_index=1";
-      excludes = [ "CHANGELOG.md" ];
-      hash = "sha256-fsSXvN92MVtNFpAst0ctvGrbxVvoe4Nyz4wMZqJ1aw8=";
-    })
-    (replaceVars ./disable-setuptools-git-versioning.patch {
-      inherit version;
-    })
+  build-system = [
+    setuptools
+    setuptools-scm
   ];
 
-  build-system = [ setuptools ];
-
   dependencies = [
     charset-normalizer
     cryptography
   ];
 
   postInstall = ''
-    for file in $out/bin/*.py; do
-      ln $file ''${file//.py/}
+    for file in "$out/bin/"*.py; do
+      mv "$file" "''${file%.py}"
     done
   '';
 
@@ -71,11 +57,11 @@ buildPythonPackage rec {
     };
   };
 
-  meta = with lib; {
+  meta = {
     changelog = "https://github.com/pdfminer/pdfminer.six/blob/${src.rev}/CHANGELOG.md";
     description = "PDF parser and analyzer";
     homepage = "https://github.com/pdfminer/pdfminer.six";
-    license = licenses.mit;
-    maintainers = with maintainers; [ psyanticy ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ psyanticy ];
   };
 }
diff --git a/pkgs/development/python-modules/pdfminer-six/disable-setuptools-git-versioning.patch b/pkgs/development/python-modules/pdfminer-six/disable-setuptools-git-versioning.patch
deleted file mode 100644
index 809cc024ff2e..000000000000
--- a/pkgs/development/python-modules/pdfminer-six/disable-setuptools-git-versioning.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/setup.py b/setup.py
-index 42764e2..e7b93d3 100644
---- a/setup.py
-+++ b/setup.py
-@@ -19,10 +19,7 @@ if sys.version_info < (3, 12):
- 
- setup(
-     name="pdfminer.six",
--    setuptools_git_versioning={
--        "enabled": True,
--    },
--    setup_requires=["setuptools-git-versioning<3"],
-+    version="@version@",
-     packages=["pdfminer"],
-     package_data={"pdfminer": ["cmap/*.pickle.gz", "py.typed"]},
-     install_requires=[
