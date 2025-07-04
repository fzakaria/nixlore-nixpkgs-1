From: "Tibso" <thibaut.dls28@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python3Packages.amulet-core: init at 1.9.29
Date: Fri, 04 Jul 2025 15:55:48 +0000
Message-ID: <422452.patch.15fe539d9bd8@nixpkgs.nixlore.dev>
In-Reply-To: <422452@nixpkgs.nixlore.dev>
References: <422452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422452/commits/15fe539d9bd843daf12e36975a66773926343c46
X-GitHub-Login: erkingoksuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leah Amelia Chen <hi@pluie.me>
---
 .../python-modules/amulet-core/default.nix    | 97 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 99 insertions(+)
 create mode 100644 pkgs/development/python-modules/amulet-core/default.nix

diff --git a/pkgs/development/python-modules/amulet-core/default.nix b/pkgs/development/python-modules/amulet-core/default.nix
new file mode 100644
index 000000000000..9d77a398cb92
--- /dev/null
+++ b/pkgs/development/python-modules/amulet-core/default.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+  pythonOlder,
+  nix-update-script,
+
+  # build-system
+  setuptools,
+  wheel,
+  cython,
+  versioneer,
+  numpy_1,
+
+  # dependencies
+  amulet-nbt,
+  amulet-leveldb,
+  pymctranslate,
+  lz4,
+  portalocker,
+  platformdirs,
+  black,
+  pre-commit,
+  sphinx,
+  sphinx-autodoc-typehints,
+  sphinx-rtd-theme,
+}:
+let
+  version = "1.9.29";
+in
+buildPythonPackage {
+  pname = "amulet-core";
+  inherit version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Amulet-Team";
+    repo = "Amulet-Core";
+    tag = version;
+    hash = "sha256-nEtOSL8uZ9rTEjts2sLTy5mRltumlKvxj4+5ifL1WXY=";
+  };
+
+  disabled = pythonOlder "3.9";
+
+  build-system = [
+    setuptools
+    wheel
+    cython
+    versioneer
+    numpy_1
+  ];
+
+  dependencies = [
+    amulet-nbt
+    amulet-leveldb
+    pymctranslate
+    lz4
+    portalocker
+    platformdirs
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
+  # "requirements.py" is asking for older versions
+  pythonRelaxDeps = [
+    "portalocker"
+    "platformdirs"
+  ];
+
+  pythonImportsCheck = [ "amulet" ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Python library for reading and writing the Minecraft save formats";
+    homepage = "https://github.com/Amulet-Team/Amulet-Core";
+    changelog = "https://github.com/Amulet-Team/Amulet-Core/releases/tag/${version}";
+    license = with lib.licenses; [ amulet ];
+    maintainers = with lib.maintainers; [ tibso ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 46ed23f29354..15d705be9f8c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -657,6 +657,8 @@ self: super: with self; {
 
   amshan = callPackage ../development/python-modules/amshan { };
 
+  amulet-core = callPackage ../development/python-modules/amulet-core { };
+
   amulet-leveldb = callPackage ../development/python-modules/amulet-leveldb { };
 
   amulet-nbt = callPackage ../development/python-modules/amulet-nbt { };
