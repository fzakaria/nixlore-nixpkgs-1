From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pmdarima: fix build
Date: Sun, 29 Dec 2024 10:27:25 +0000
Message-ID: <369064.patch.6aa52eb66762@nixpkgs.nixlore.dev>
In-Reply-To: <369064@nixpkgs.nixlore.dev>
References: <369064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369064/commits/6aa52eb6676207e9d02198fde668797ba740af7a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d158f4ba41d1b74992f978be80f079eb36c3a201)
---
 .../python-modules/pmdarima/default.nix       | 32 +++++++++++++++----
 1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pmdarima/default.nix b/pkgs/development/python-modules/pmdarima/default.nix
index 0b03e9bcf6bb..5a98e4569a32 100644
--- a/pkgs/development/python-modules/pmdarima/default.nix
+++ b/pkgs/development/python-modules/pmdarima/default.nix
@@ -14,25 +14,45 @@
   pythonOlder,
   python,
   pytest7CheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pmdarima";
   version = "2.0.4";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "alkaline-ml";
     repo = "pmdarima";
-    rev = "refs/tags/v${version}";
+    tag = "v${version}";
     hash = "sha256-LHwPgQRB/vP3hBM8nqafoCrN3ZSRIMWLzqTqDOETOEc=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "numpy==" "numpy>=" \
+      --replace-fail "scipy==" "scipy>=" \
+      --replace-fail "statsmodels==" "statsmodels>="
+  '';
+
+  env = {
+    GITHUB_REF = "refs/tags/v${version}";
+  };
+
+  preBuild = ''
+    python build_tools/get_tag.py
+  '';
+
   nativeBuildInputs = [ cython ];
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     joblib
     numpy
     pandas
@@ -60,11 +80,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pmdarima" ];
 
-  meta = with lib; {
+  meta = {
     description = "Statistical library designed to fill the void in Python's time series analysis capabilities, including the equivalent of R's auto.arima function";
     homepage = "https://github.com/alkaline-ml/pmdarima";
     changelog = "https://github.com/alkaline-ml/pmdarima/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ mbalatsko ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mbalatsko ];
   };
 }
