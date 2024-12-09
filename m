From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.simsimd: init at 6.2.1
Date: Mon, 09 Dec 2024 02:41:34 +0000
Message-ID: <363443.patch.d993c6113ded@nixpkgs.nixlore.dev>
In-Reply-To: <363443@nixpkgs.nixlore.dev>
References: <363443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363443/commits/d993c6113ded8618f733acfa5425abf8cce31a7c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/simsimd/default.nix        | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/simsimd/default.nix

diff --git a/pkgs/development/python-modules/simsimd/default.nix b/pkgs/development/python-modules/simsimd/default.nix
new file mode 100644
index 000000000000..8b7f250620ca
--- /dev/null
+++ b/pkgs/development/python-modules/simsimd/default.nix
@@ -0,0 +1,50 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  numpy,
+  pytest-repeat,
+  pytestCheckHook,
+  setuptools,
+  tabulate,
+}:
+
+buildPythonPackage rec {
+  pname = "simsimd";
+  version = "6.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ashvardanian";
+    repo = "simsimd";
+    tag = "v${version}";
+    hash = "sha256-Poe0NtDPhQ08V8/bMsZrTFDEIKTi5wTII7UBnJn0msw=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "simsimd"
+  ];
+
+  nativeCheckInputs = [
+    numpy
+    pytest-repeat
+    pytestCheckHook
+    tabulate
+  ];
+
+  pytestFlagsArray = [
+    "scripts/test.py"
+  ];
+
+  meta = {
+    changelog = "https://github.com/ashvardanian/SimSIMD/releases/tag/v${version}";
+    description = "Portable mixed-precision BLAS-like vector math library for x86 and ARM";
+    homepage = "https://github.com/ashvardanian/simsimd";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fecbbeecaa84..58292dbd7085 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14705,6 +14705,8 @@ self: super: with self; {
 
   simpy = callPackage ../development/python-modules/simpy { };
 
+  simsimd = callPackage ../development/python-modules/simsimd { };
+
   single-source = callPackage ../development/python-modules/single-source { };
 
   single-version = callPackage ../development/python-modules/single-version { };
