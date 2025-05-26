From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.colcon-top-level-workspace: init at 0-unstable-2024-11-22
Date: Mon, 26 May 2025 14:25:35 +0000
Message-ID: <411127.patch.a6c759acae9f@nixpkgs.nixlore.dev>
In-Reply-To: <411127@nixpkgs.nixlore.dev>
References: <411127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411127/commits/a6c759acae9fb5419af3ae824c8f7bc675455e70
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colcon-top-level-workspace/default.nix    | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-top-level-workspace/default.nix

diff --git a/pkgs/development/python-modules/colcon-top-level-workspace/default.nix b/pkgs/development/python-modules/colcon-top-level-workspace/default.nix
new file mode 100644
index 000000000000..efd2498b104b
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-top-level-workspace/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  colcon,
+  flake8,
+  pytestCheckHook,
+  scspell,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "colcon-top-level-workspace";
+  version = "0-unstable-2024-11-22"; # this package has currently no version
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "colcon";
+    repo = "colcon-top-level-workspace";
+    rev = "6765772e8a007ed35c0d22983fe2bde8076d2ebc"; # this package has currently no tag
+    hash = "sha256-oLV+ySi8nExQpkRdgETYbUz6YJV1an0XvyhfMJd67CI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    colcon
+  ];
+
+  nativeCheckInputs = [
+    flake8 # flake8 tasts not runnable, but flake8 dependencies are still needed
+    pytestCheckHook
+    scspell
+    writableTmpDirAsHomeHook
+  ];
+
+  enabledTestPaths = [ "test/" ];
+
+  enabledTests = [ "test" ];
+
+  disabledTests = [
+    # Skip the linter tests that require additional dependencies
+    "flake8"
+  ];
+
+  pythonImportsCheck = [
+    "colcon_top_level_workspace"
+  ];
+
+  meta = {
+    description = "Extension for colcon to support top-level workspace";
+    downloadPage = "https://github.com/colcon/colcon-top-level-workspace";
+    homepage = "http://colcon.readthedocs.io/";
+    changelog = "https://github.com/colcon/colcon-top-level-workspace/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5749d69bc2fd..4b4ccdcf7fd7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3012,6 +3012,10 @@ self: super: with self; {
 
   colcon-test-result = callPackage ../development/python-modules/colcon-test-result { };
 
+  colcon-top-level-workspace =
+    callPackage ../development/python-modules/colcon-top-level-workspace
+      { };
+
   colcon-zsh = callPackage ../development/python-modules/colcon-zsh { };
 
   collections-extended = callPackage ../development/python-modules/collections-extended { };
