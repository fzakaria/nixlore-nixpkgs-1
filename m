From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.fitter, fitter: init at 1.8.0
Date: Thu, 14 Nov 2024 09:45:20 +0000
Message-ID: <355869.patch.797cef62ab85@nixpkgs.nixlore.dev>
In-Reply-To: <355869@nixpkgs.nixlore.dev>
References: <355869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355869/commits/797cef62ab85128f34801fc72f0221195235598a
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/by-name/fi/fitter/package.nix            |  1 +
 .../python-modules/fitter/default.nix         | 72 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/fi/fitter/package.nix
 create mode 100644 pkgs/development/python-modules/fitter/default.nix

diff --git a/pkgs/by-name/fi/fitter/package.nix b/pkgs/by-name/fi/fitter/package.nix
new file mode 100644
index 000000000000..b077bbb71e7d
--- /dev/null
+++ b/pkgs/by-name/fi/fitter/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication fitter
diff --git a/pkgs/development/python-modules/fitter/default.nix b/pkgs/development/python-modules/fitter/default.nix
new file mode 100644
index 000000000000..669a6fe335fa
--- /dev/null
+++ b/pkgs/development/python-modules/fitter/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pytestCheckHook,
+  pytest-cov-stub,
+  pytest-mock,
+  pytest-timeout,
+  pytest-xdist,
+  writableTmpDirAsHomeHook,
+  click,
+  joblib,
+  loguru,
+  matplotlib,
+  numpy,
+  pandas,
+  rich-click,
+  scipy,
+  tqdm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "fitter";
+  version = "1.8.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cokelaer";
+    repo = "fitter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TwCyP71fYJuF40KqbTyBtRY+NTDXF7WdqVR2hZY00oA=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    click
+    joblib
+    loguru
+    matplotlib
+    numpy
+    pandas
+    rich-click
+    scipy
+    tqdm
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+    pytest-mock
+    pytest-timeout
+    pytest-xdist
+  ];
+
+  pythonImportsCheck = [
+    "fitter"
+  ];
+
+  meta = {
+    description = "Fit data to many distributions";
+    homepage = "https://github.com/cokelaer/fitter";
+    changelog = "https://github.com/cokelaer/fitter/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ShamrockLee ];
+    mainProgram = "fitter";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d4b22b24d87e..4182b7ec7b79 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6093,6 +6093,8 @@ self: super: with self; {
 
   fitparse = callPackage ../development/python-modules/fitparse { };
 
+  fitter = callPackage ../development/python-modules/fitter { };
+
   fivem-api = callPackage ../development/python-modules/fivem-api { };
 
   fixerio = callPackage ../development/python-modules/fixerio { };
