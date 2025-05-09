From: "Tibso" <thibaut.dls28@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.amulet-core: init at 1.9.30
Date: Fri, 09 May 2025 11:43:08 +0000
Message-ID: <405548.patch.44f3b8d5e719@nixpkgs.nixlore.dev>
In-Reply-To: <405548@nixpkgs.nixlore.dev>
References: <405548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405548/commits/44f3b8d5e7190d1c5ffe630503cda7a7d91a521b
X-GitHub-Login: Tibso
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
index 000000000000..8fba53397bbf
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
+  version = "1.9.30";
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
+    hash = "sha256-r4i74vo/lLqeOgedaRniwQgqUBts4UwtbHJWgnd+mCM=";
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
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ tibso ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5b16f2fa41e5..bc865dea8ba7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -634,6 +634,8 @@ self: super: with self; {
 
   amshan = callPackage ../development/python-modules/amshan { };
 
+  amulet-core = callPackage ../development/python-modules/amulet-core { };
+
   amulet-leveldb = callPackage ../development/python-modules/amulet-leveldb { };
 
   amulet-nbt = callPackage ../development/python-modules/amulet-nbt { };
