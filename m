From: "Dylan Gonzalez" <dylcg10@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.quaternions-for-python: init at 1.1.3
Date: Fri, 17 May 2024 03:25:35 +0000
Message-ID: <312348.patch.1e901ad25948@nixpkgs.nixlore.dev>
In-Reply-To: <312348@nixpkgs.nixlore.dev>
References: <312348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312348/commits/1e901ad259480887824b587be3c2c92b96cf458b
X-GitHub-Login: dylan-gonzalez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../quaternions-for-python/default.nix        | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/quaternions-for-python/default.nix

diff --git a/pkgs/development/python-modules/quaternions-for-python/default.nix b/pkgs/development/python-modules/quaternions-for-python/default.nix
new file mode 100644
index 000000000000..2f9c0b1ecc97
--- /dev/null
+++ b/pkgs/development/python-modules/quaternions-for-python/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "quaternions-for-python";
+  version = "1.1.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "zachartrand";
+    repo = "Quaternions";
+    rev = version;
+    hash = "sha256-MAblzujhcxs3zEeEulSROqHzSJtqnA8o0LstumCZiiA=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "quaternions" ];
+
+  meta = {
+    description = "Class and mathematical functions for quaternion numbers";
+    homepage = "https://github.com/zachartrand/Quaternions";
+    changelog = "https://github.com/zachartrand/Quaternions/releases";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dylan-gonzalez ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a25fb1acde38..59e7884fcb85 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12959,6 +12959,8 @@ self: super: with self; {
 
   quaternion = callPackage ../development/python-modules/quaternion { };
 
+  quaternions-for-python = callPackage ../development/python-modules/quaternions-for-python { };
+
   qudida = callPackage ../development/python-modules/qudida { };
 
   querystring-parser = callPackage ../development/python-modules/querystring-parser { };
