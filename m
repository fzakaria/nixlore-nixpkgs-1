From: "jfvillablanca" <31008330+jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.pytype: init at 2023.11.29
Date: Thu, 07 Dec 2023 23:16:31 +0000
Message-ID: <272787.patch.8ceb42d96f9d@nixpkgs.nixlore.dev>
In-Reply-To: <272787@nixpkgs.nixlore.dev>
References: <272787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272787/commits/8ceb42d96f9dd90d6f87222a7c1b2f3ccc2dedd8
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytype/default.nix         | 71 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytype/default.nix

diff --git a/pkgs/development/python-modules/pytype/default.nix b/pkgs/development/python-modules/pytype/default.nix
new file mode 100644
index 000000000000..48057623ed6f
--- /dev/null
+++ b/pkgs/development/python-modules/pytype/default.nix
@@ -0,0 +1,71 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+
+, ninja
+, pybind11
+, setuptools
+, wheel
+
+, attrs
+, importlab
+, jinja2
+, libcst
+, networkx
+, pydot
+, pylint
+, tabulate
+, toml
+, typing-extensions
+, pycnite
+}:
+
+buildPythonPackage rec {
+  pname = "pytype";
+  version = "2023.11.29";
+  pyproject = true;
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "pytype";
+    rev = version;
+    hash = "sha256-+lXgY9Z8zeMuuVaFAmgxC4pTtGLxiPN+pPikn6JCNL8=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    ninja
+    pybind11
+    setuptools
+    wheel
+  ];
+
+  propagatedBuildInputs = [
+    attrs
+    importlab
+    jinja2
+    libcst
+    networkx
+    ninja
+    pybind11
+    pycnite
+    pydot
+    pylint
+    tabulate
+    toml
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "pytype" ];
+
+  meta = {
+    homepage = "https://github.com/google/pytype";
+    description = "A static type analyzer for Python code";
+    changelog = "https://github.com/google/pytype/blob/${src.rev}/CHANGELOG";
+    license = with lib.licenses; [ asl20 mit ];
+    maintainers = with lib.maintainers; [ jfvillablanca ];
+    mainProgram = "pytype";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 67aaee744cdf..4a46ab0d79ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12409,6 +12409,8 @@ with pkgs;
 
   pylint = with python3Packages; toPythonApplication pylint;
 
+  pytype = with python3Packages; toPythonApplication pytype;
+
   pympress = callPackage ../applications/office/pympress { };
 
   pyocd = with python3Packages; toPythonApplication pyocd;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0ffe88d56707..23e4d326733c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11871,6 +11871,8 @@ self: super: with self; {
 
   pytweening = callPackage ../development/python-modules/pytweening { };
 
+  pytype = callPackage ../development/python-modules/pytype { };
+
   pytz = callPackage ../development/python-modules/pytz { };
 
   pytz-deprecation-shim = callPackage ../development/python-modules/pytz-deprecation-shim { };
