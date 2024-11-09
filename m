From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/34] graylint: init at 2.0.0
Date: Sat, 09 Nov 2024 20:02:21 +0000
Message-ID: <354836.patch.a0416cfd2c12@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/a0416cfd2c12a239ec8bd4595345b6c65693dcb7
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graylint/package.nix          |  1 +
 .../python-modules/graylint/default.nix       | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/gr/graylint/package.nix
 create mode 100644 pkgs/development/python-modules/graylint/default.nix

diff --git a/pkgs/by-name/gr/graylint/package.nix b/pkgs/by-name/gr/graylint/package.nix
new file mode 100644
index 000000000000..e630c5c0fc2c
--- /dev/null
+++ b/pkgs/by-name/gr/graylint/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.graylint
diff --git a/pkgs/development/python-modules/graylint/default.nix b/pkgs/development/python-modules/graylint/default.nix
new file mode 100644
index 000000000000..4cc54b62d887
--- /dev/null
+++ b/pkgs/development/python-modules/graylint/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  darkgraylib,
+  pygments,
+  pytestCheckHook,
+  pytest-kwparametrize,
+  mypy,
+  pip-requirements-parser,
+  gitMinimal,
+}:
+
+buildPythonPackage rec {
+  pname = "graylint";
+  version = "2.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "akaihola";
+    repo = "graylint";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-AAdU0PyZUGb07EvrexDn75RpZ7F7XeWcNf0KYVn0E5o=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    darkgraylib
+  ];
+
+  optional-dependencies = {
+    color = [ pygments ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-kwparametrize
+    pip-requirements-parser
+    mypy
+    gitMinimal
+  ];
+
+  pythonImportsCheck = [ "graylint" ];
+
+  meta = {
+    changelog = "https://github.com/akaihola/graylint/releases/tag/v${version}";
+    description = "Run linters and show only new errors compared to an older commit";
+    homepage = "https://github.com/akaihola/graylint";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+    mainProgram = "graylint";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 84ed0e5b1352..16946c9d86e6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5601,6 +5601,8 @@ self: super: with self; {
 
   graspologic-native = callPackage ../development/python-modules/graspologic-native { };
 
+  graylint = callPackage ../development/python-modules/graylint { };
+
   greatfet = callPackage ../development/python-modules/greatfet { };
 
   great-expectations = callPackage ../development/python-modules/great-expectations { };
