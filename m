From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python312Packages.orderly-set: init at 5.2.2
Date: Mon, 14 Oct 2024 16:41:01 +0000
Message-ID: <348567.patch.f5b67283e784@nixpkgs.nixlore.dev>
In-Reply-To: <348567@nixpkgs.nixlore.dev>
References: <348567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348567/commits/f5b67283e7844eaf78c1c570ef6f5fdc44fca05b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/orderly-set/default.nix    | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/orderly-set/default.nix

diff --git a/pkgs/development/python-modules/orderly-set/default.nix b/pkgs/development/python-modules/orderly-set/default.nix
new file mode 100644
index 000000000000..93f164a5b603
--- /dev/null
+++ b/pkgs/development/python-modules/orderly-set/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch,
+
+  # build-system
+  setuptools,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "orderly-set";
+  version = "5.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "seperman";
+    repo = "orderly-set";
+    rev = "refs/tags/${version}";
+    hash = "sha256-ZDo5fSHD0lCn9CRQtWK10QeZoOhuXG3LR3KA/to9gpE=";
+  };
+  patches = [
+    # https://github.com/seperman/orderly-set/pull/5
+    (fetchpatch {
+      name = "do-not-import-mypy.patch";
+      url = "https://github.com/seperman/orderly-set/commit/34362084868a081b8ebaaf1f13c93a7a798ef557.patch";
+      hash = "sha256-eKbnA31ykm5fH0om6cfOaMpy+ZNNWRDkHieaUIHF8OM=";
+    })
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "orderly_set"
+  ];
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+  disabledTests = [
+    # Statically analyzes types, can be disabled so that mypy won't be needed.
+    "test_typing_mypy"
+  ];
+
+  meta = {
+    description = "Orderly Set previously known as Ordered Set";
+    homepage = "https://github.com/seperman/orderly-set";
+    changelog = "https://github.com/seperman/orderly-set/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1222a3ddb722..98ef6c8e066a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9510,6 +9510,8 @@ self: super: with self; {
 
   ordered-set = callPackage ../development/python-modules/ordered-set { };
 
+  orderly-set = callPackage ../development/python-modules/orderly-set { };
+
   orderedset = callPackage ../development/python-modules/orderedset { };
 
   orgparse = callPackage ../development/python-modules/orgparse { };
