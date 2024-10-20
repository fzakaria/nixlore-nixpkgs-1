From: =?utf-8?q?Laure=CE=B7t?= <laurent.git@fainsin.bzh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] manga-ocr: move to `pkgs/by-name/`
Date: Sun, 20 Oct 2024 16:25:33 +0000
Message-ID: <350050.patch.249db36b5d9e@nixpkgs.nixlore.dev>
In-Reply-To: <350050@nixpkgs.nixlore.dev>
References: <350050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350050/commits/249db36b5d9e0532f26609e400cc4ddc087458b4
X-GitHub-Login: Laurent2916
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manga-ocr/package.nix         | 47 +++++++++++++++++++
 .../python-modules/manga-ocr/default.nix      | 47 -------------------
 2 files changed, 47 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/ma/manga-ocr/package.nix
 delete mode 100644 pkgs/development/python-modules/manga-ocr/default.nix

diff --git a/pkgs/by-name/ma/manga-ocr/package.nix b/pkgs/by-name/ma/manga-ocr/package.nix
new file mode 100644
index 000000000000..e5ee0bf3c36a
--- /dev/null
+++ b/pkgs/by-name/ma/manga-ocr/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+with python3Packages;
+
+buildPythonPackage rec {
+  pname = "manga-ocr";
+  version = "0.1.12";
+  disabled = pythonOlder "3.7";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "kha-white";
+    repo = "manga-ocr";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-uSWnrHS59fNcF7ve3imMwwNJ+/dmplBAavbDoBkEgGc=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    fire
+    fugashi
+    jaconv
+    loguru
+    numpy
+    pillow
+    pyperclip
+    torch
+    transformers
+    unidic-lite
+  ];
+
+  meta = with lib; {
+    description = "Optical character recognition for Japanese text, with the main focus being Japanese manga";
+    homepage = "https://github.com/kha-white/manga-ocr";
+    changelog = "https://github.com/kha-white/manga-ocr/releases/tag/${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ laurent-f1z1 ];
+  };
+}
diff --git a/pkgs/development/python-modules/manga-ocr/default.nix b/pkgs/development/python-modules/manga-ocr/default.nix
deleted file mode 100644
index e5ee0bf3c36a..000000000000
--- a/pkgs/development/python-modules/manga-ocr/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3Packages,
-}:
-
-with python3Packages;
-
-buildPythonPackage rec {
-  pname = "manga-ocr";
-  version = "0.1.12";
-  disabled = pythonOlder "3.7";
-  format = "pyproject";
-
-  src = fetchFromGitHub {
-    owner = "kha-white";
-    repo = "manga-ocr";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-uSWnrHS59fNcF7ve3imMwwNJ+/dmplBAavbDoBkEgGc=";
-  };
-
-  build-system = [
-    setuptools
-    setuptools-scm
-  ];
-
-  dependencies = [
-    fire
-    fugashi
-    jaconv
-    loguru
-    numpy
-    pillow
-    pyperclip
-    torch
-    transformers
-    unidic-lite
-  ];
-
-  meta = with lib; {
-    description = "Optical character recognition for Japanese text, with the main focus being Japanese manga";
-    homepage = "https://github.com/kha-white/manga-ocr";
-    changelog = "https://github.com/kha-white/manga-ocr/releases/tag/${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ laurent-f1z1 ];
-  };
-}
