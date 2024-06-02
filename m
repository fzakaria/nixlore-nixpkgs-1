From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python312Packages.quartodoc: init at 0.7.2
Date: Sun, 02 Jun 2024 14:24:52 +0000
Message-ID: <316678.patch.66a1185aa183@nixpkgs.nixlore.dev>
In-Reply-To: <316678@nixpkgs.nixlore.dev>
References: <316678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316678/commits/66a1185aa18365daab5be4eadab1aa6f50ca56a6
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/quartodoc/default.nix      | 90 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 92 insertions(+)
 create mode 100644 pkgs/development/python-modules/quartodoc/default.nix

diff --git a/pkgs/development/python-modules/quartodoc/default.nix b/pkgs/development/python-modules/quartodoc/default.nix
new file mode 100644
index 000000000000..fa9828b3c24f
--- /dev/null
+++ b/pkgs/development/python-modules/quartodoc/default.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  syrupy,
+  click,
+  griffe,
+  importlib-metadata,
+  importlib-resources,
+  plum-dispatch,
+  pydantic,
+  pyyaml,
+  sphobjinv,
+  tabulate,
+  typing-extensions,
+  watchdog,
+  pythonOlder,
+  pytestCheckHook,
+  fetchpatch2,
+}:
+
+buildPythonPackage rec {
+  pname = "quartodoc";
+  version = "0.7.2";
+  pyproject = true;
+
+  # requires when plum-dispatch > 2.00
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "machow";
+    repo = "quartodoc";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Cmn/eMnirdCT2zRgjzt/t5Cm9BWrbUjKavCj+auMY3w=";
+  };
+
+  patches = [
+    # fix: compatibility with griffe 0.39
+    # remove after next release
+    # see https://github.com/machow/quartodoc/commit/7b44cd229cabe90d34acf275e45e08054d0aea67
+    (fetchpatch2 {
+      name = "fix-griffe-0_39.patch";
+      url = "https://github.com/machow/quartodoc/commit/7b44cd229cabe90d34acf275e45e08054d0aea67.patch";
+      hash = "sha256-pxySsGVe9NQZOGX6S2qLZT7QAWkscEfkSMkXfFT6Ygo=";
+    })
+  ];
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    click
+    griffe
+    importlib-metadata
+    importlib-resources
+    plum-dispatch
+    pydantic
+    pyyaml
+    sphobjinv
+    tabulate
+    typing-extensions
+    watchdog
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    syrupy
+  ];
+
+  disabledTests = [
+    # failed when griffe >= 0.45.2
+    # see https://github.com/machow/quartodoc/issues/343
+    "test_func_resolve_alias"
+    "test_preview_warn_alias_no_load"
+  ];
+
+  pythonImportsCheck = [ "quartodoc" ];
+
+  meta = {
+    description = "Generate API documentation with quarto";
+    homepage = "https://github.com/machow/quartodoc";
+    license = lib.licenses.mit;
+    mainProgram = "quartodoc";
+    maintainers = with lib.maintainers; [ moraxyc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 934469dd136f..87cac8ce5c30 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12997,6 +12997,8 @@ self: super: with self; {
 
   quart = callPackage ../development/python-modules/quart { };
 
+  quartodoc = callPackage ../development/python-modules/quartodoc { };
+
   quart-cors = callPackage ../development/python-modules/quart-cors { };
 
   quaternion = callPackage ../development/python-modules/quaternion { };
