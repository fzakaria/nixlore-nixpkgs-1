From: "Tibso" <thibaut.dls28@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.pymctranslate: init at 1.2.35
Date: Fri, 09 May 2025 11:43:07 +0000
Message-ID: <405548.patch.3d53907c826b@nixpkgs.nixlore.dev>
In-Reply-To: <405548@nixpkgs.nixlore.dev>
References: <405548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405548/commits/3d53907c826bdf8eb40cd12d0e91f50d762f8a72
X-GitHub-Login: Tibso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leah Amelia Chen <hi@pluie.me>
---
 .../python-modules/pymctranslate/default.nix  | 76 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymctranslate/default.nix

diff --git a/pkgs/development/python-modules/pymctranslate/default.nix b/pkgs/development/python-modules/pymctranslate/default.nix
new file mode 100644
index 000000000000..f4e4aa5da1f2
--- /dev/null
+++ b/pkgs/development/python-modules/pymctranslate/default.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  pythonOlder,
+  pytestCheckHook,
+  nix-update-script,
+
+  # build-system
+  setuptools,
+  wheel,
+  versioneer,
+
+  # dependencies
+  numpy_1,
+  amulet-nbt,
+  black,
+  pre-commit,
+  sphinx,
+  sphinx-autodoc-typehints,
+  sphinx-rtd-theme,
+}:
+let
+  version = "1.2.35";
+in
+buildPythonPackage {
+  pname = "pymctranslate";
+  inherit version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "gentlegiantJGC";
+    repo = "PyMCTranslate";
+    tag = version;
+    hash = "sha256-JMF2SDi7QixCB+wcX2RVPbvPjU3rHcyXlIaR0TPHH98=";
+  };
+
+  disabled = pythonOlder "3.9";
+
+  build-system = [
+    setuptools
+    wheel
+    versioneer
+  ];
+
+  dependencies = [
+    numpy_1
+    amulet-nbt
+  ];
+
+  optional-dependencies = {
+    dev = [
+      black
+      pre-commit
+    ];
+    docs = [
+      sphinx
+      sphinx-autodoc-typehints
+      sphinx-rtd-theme
+    ];
+  };
+
+  pythonImportsCheck = [ "PyMCTranslate" ];
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Minecraft data translation system";
+    homepage = "https://github.com/gentlegiantJGC/PyMCTranslate";
+    changelog = "https://github.com/gentlegiantJGC/PyMCTranslate/releases/tag/${version}";
+    # polyform license: https://github.com/gentlegiantJGC/PyMCTranslate/blob/main/LICENSE
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ tibso ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b9e445bbec45..5b16f2fa41e5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12570,6 +12570,8 @@ self: super: with self; {
 
   pymc = callPackage ../development/python-modules/pymc { };
 
+  pymctranslate = callPackage ../development/python-modules/pymctranslate { };
+
   pymdown-extensions = callPackage ../development/python-modules/pymdown-extensions { };
 
   pymdstat = callPackage ../development/python-modules/pymdstat { };
