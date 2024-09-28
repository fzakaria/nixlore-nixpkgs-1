From: =?utf-8?q?Laure=CE=B7t?= <laurent.git@fainsin.bzh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.manga-ocr: 0.1.11 -> 0.1.12
Date: Sat, 28 Sep 2024 17:13:21 +0000
Message-ID: <345145.patch.42023a009516@nixpkgs.nixlore.dev>
In-Reply-To: <345145@nixpkgs.nixlore.dev>
References: <345145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345145/commits/42023a009516a5eff208187cf9706ce6de7349ef
X-GitHub-Login: Laurent2916
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/manga-ocr/default.nix      | 42 ++++++-------------
 .../manga-ocr/package_data.patch              | 12 ------
 2 files changed, 12 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/development/python-modules/manga-ocr/package_data.patch

diff --git a/pkgs/development/python-modules/manga-ocr/default.nix b/pkgs/development/python-modules/manga-ocr/default.nix
index 03de5065e011..e5ee0bf3c36a 100644
--- a/pkgs/development/python-modules/manga-ocr/default.nix
+++ b/pkgs/development/python-modules/manga-ocr/default.nix
@@ -1,48 +1,30 @@
 {
   lib,
   fetchFromGitHub,
-  buildPythonPackage,
-  fire,
-  fugashi,
-  jaconv,
-  loguru,
-  numpy,
-  pillow,
-  pyperclip,
-  torch,
-  transformers,
-  unidic-lite,
-  pythonOlder,
+  python3Packages,
 }:
+
+with python3Packages;
+
 buildPythonPackage rec {
   pname = "manga-ocr";
-  version = "0.1.11";
+  version = "0.1.12";
   disabled = pythonOlder "3.7";
+  format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "kha-white";
-    repo = pname;
+    repo = "manga-ocr";
     rev = "refs/tags/v${version}";
-    hash = "sha256-cLmgHBt6HvhY6Hb9yQ425Gk181axnMr+Mp2LxSmPoDg=";
+    hash = "sha256-uSWnrHS59fNcF7ve3imMwwNJ+/dmplBAavbDoBkEgGc=";
   };
 
-  preBuild = ''
-    # remove subproject dedicated to model training
-    rm -rf manga_ocr_dev
-    # copy assets/example.jpg inside the package
-    # required by https://github.com/kha-white/manga-ocr/blob/ba1b0d94a8ef6676b618ba4e5ffe8ce2ab655270/manga_ocr/ocr.py#L27-L30
-    # see also package_data.patch
-    mkdir manga_ocr/assets
-    cp assets/example.jpg manga_ocr/assets/example.jpg
-  '';
-
-  patches = [
-    # instruct setuptool to copy assets/example.jpg to package when building wheel
-    ./package_data.patch
+  build-system = [
+    setuptools
+    setuptools-scm
   ];
 
-  propagatedBuildInputs = [
-    # taken from requirements.txt
+  dependencies = [
     fire
     fugashi
     jaconv
diff --git a/pkgs/development/python-modules/manga-ocr/package_data.patch b/pkgs/development/python-modules/manga-ocr/package_data.patch
deleted file mode 100644
index 6c643f669d3c..000000000000
--- a/pkgs/development/python-modules/manga-ocr/package_data.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/setup.py b/setup.py
---- a/setup.py
-+++ b/setup.py
-@@ -18,6 +18,9 @@ setup(
-     ],
-     packages=['manga_ocr'],
-     include_package_data=True,
-+    package_data={
-+        'manga_ocr': ['assets/example.jpg'],
-+    },
-     install_requires=[
-         "fire",
\ No newline at end of file
