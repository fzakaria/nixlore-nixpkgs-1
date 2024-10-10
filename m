From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cpplint: move to by-name
Date: Thu, 10 Oct 2024 08:42:17 +0000
Message-ID: <347694.patch.6802d96b0bea@nixpkgs.nixlore.dev>
In-Reply-To: <347694@nixpkgs.nixlore.dev>
References: <347694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347694/commits/6802d96b0beab2d325d29d5384c4cd8f6b8bfdfd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpplint/package.nix           | 51 +++++++++++++++++++
 .../tools/analysis/cpplint/default.nix        | 51 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 51 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/cp/cpplint/package.nix
 delete mode 100644 pkgs/development/tools/analysis/cpplint/default.nix

diff --git a/pkgs/by-name/cp/cpplint/package.nix b/pkgs/by-name/cp/cpplint/package.nix
new file mode 100644
index 000000000000..b32e1cf4e678
--- /dev/null
+++ b/pkgs/by-name/cp/cpplint/package.nix
@@ -0,0 +1,51 @@
+{ lib, fetchpatch, python3Packages, fetchFromGitHub }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "cpplint";
+  version = "1.7.0";
+  pyproject = true;
+
+  # Fetch from github instead of pypi, since the test cases are not in the pypi archive
+  src = fetchFromGitHub {
+    owner = "cpplint";
+    repo = "cpplint";
+    # Commit where version was bumped to 1.7.0, no tag available
+    rev = "8f62396aff6dc850415cbe5ed7edf9dc95f4a731";
+    hash = "sha256-EKD7vkxJjoKWfPrXEQRA0X3PyAoYXi9wGgUFT1zC4WM=";
+  };
+
+  patches = [
+    # Whitespace fixes that make the tests pass
+    (fetchpatch {
+      url = "https://github.com/cpplint/cpplint/commit/fd257bd78db02888cf6b5985ab8f53d6b765704f.patch";
+      hash = "sha256-BNyW8QEY9fUe2zMG4RZzBHASaIsu4d2FJt5rX3VgkrQ=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail '"pytest-runner==5.2"' ""
+
+    patchShebangs cpplint_unittest.py
+  '';
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytest
+  ];
+
+  checkPhase = ''
+    ./cpplint_unittest.py
+  '';
+
+  meta = {
+    homepage = "https://github.com/cpplint/cpplint";
+    description = "Static code checker for C++";
+    mainProgram = "cpplint";
+    maintainers = [ lib.maintainers.bhipple ];
+    license = [ lib.licenses.bsd3 ];
+  };
+}
diff --git a/pkgs/development/tools/analysis/cpplint/default.nix b/pkgs/development/tools/analysis/cpplint/default.nix
deleted file mode 100644
index b32e1cf4e678..000000000000
--- a/pkgs/development/tools/analysis/cpplint/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ lib, fetchpatch, python3Packages, fetchFromGitHub }:
-
-python3Packages.buildPythonApplication rec {
-  pname = "cpplint";
-  version = "1.7.0";
-  pyproject = true;
-
-  # Fetch from github instead of pypi, since the test cases are not in the pypi archive
-  src = fetchFromGitHub {
-    owner = "cpplint";
-    repo = "cpplint";
-    # Commit where version was bumped to 1.7.0, no tag available
-    rev = "8f62396aff6dc850415cbe5ed7edf9dc95f4a731";
-    hash = "sha256-EKD7vkxJjoKWfPrXEQRA0X3PyAoYXi9wGgUFT1zC4WM=";
-  };
-
-  patches = [
-    # Whitespace fixes that make the tests pass
-    (fetchpatch {
-      url = "https://github.com/cpplint/cpplint/commit/fd257bd78db02888cf6b5985ab8f53d6b765704f.patch";
-      hash = "sha256-BNyW8QEY9fUe2zMG4RZzBHASaIsu4d2FJt5rX3VgkrQ=";
-    })
-  ];
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail '"pytest-runner==5.2"' ""
-
-    patchShebangs cpplint_unittest.py
-  '';
-
-  build-system = with python3Packages; [
-    setuptools
-  ];
-
-  nativeCheckInputs = with python3Packages; [
-    pytest
-  ];
-
-  checkPhase = ''
-    ./cpplint_unittest.py
-  '';
-
-  meta = {
-    homepage = "https://github.com/cpplint/cpplint";
-    description = "Static code checker for C++";
-    mainProgram = "cpplint";
-    maintainers = [ lib.maintainers.bhipple ];
-    license = [ lib.licenses.bsd3 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4c58aaa8b0f2..1a77cc8b8301 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17382,8 +17382,6 @@ with pkgs;
 
   cov-build = callPackage ../development/tools/analysis/cov-build { };
 
-  cpplint = callPackage ../development/tools/analysis/cpplint { };
-
   credstash = with python3Packages; toPythonApplication credstash;
 
   creduce = callPackage ../development/tools/misc/creduce {
