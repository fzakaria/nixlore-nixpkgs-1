From: "Tibso" <thibaut.dls28@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python3Packages.minecraft-resource-pack: init at 1.4.6
Date: Fri, 04 Jul 2025 15:55:49 +0000
Message-ID: <422452.patch.610d9239f05b@nixpkgs.nixlore.dev>
In-Reply-To: <422452@nixpkgs.nixlore.dev>
References: <422452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422452/commits/610d9239f05b649e5803634f70ed975bf0eceb7f
X-GitHub-Login: erkingoksuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leah Amelia Chen <hi@pluie.me>
---
 .../minecraft-resource-pack/default.nix       | 85 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 87 insertions(+)
 create mode 100644 pkgs/development/python-modules/minecraft-resource-pack/default.nix

diff --git a/pkgs/development/python-modules/minecraft-resource-pack/default.nix b/pkgs/development/python-modules/minecraft-resource-pack/default.nix
new file mode 100644
index 000000000000..04537abb8452
--- /dev/null
+++ b/pkgs/development/python-modules/minecraft-resource-pack/default.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  pythonOlder,
+  nix-update-script,
+
+  # build-system
+  setuptools,
+  wheel,
+  versioneer,
+
+  # dependencies
+  pillow,
+  numpy_1,
+  amulet-nbt,
+  platformdirs,
+  black,
+  mypy,
+  pre-commit,
+  sphinx,
+  sphinx-autodoc-typehints,
+  sphinx-rtd-theme,
+}:
+let
+  version = "1.4.6";
+in
+buildPythonPackage {
+  pname = "minecraft-resource-pack";
+  inherit version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "gentlegiantJGC";
+    repo = "Minecraft-Model-Reader";
+    tag = version;
+    hash = "sha256-i+c5QSvGQeB5APBzN5JJ6uFohR2volX4D9qkuRQeig4=";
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
+    pillow
+    numpy_1
+    amulet-nbt
+    platformdirs
+  ];
+
+  optional-dependencies = {
+    dev = [
+      black
+      mypy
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
+  pythonRelaxDeps = [ "platformdirs" ];
+
+  pythonImportsCheck = [ "minecraft_model_reader" ];
+
+  # Tests are broken
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Load block models from resource packs";
+    homepage = "https://github.com/gentlegiantJGC/Minecraft-Model-Reader";
+    changelog = "https://github.com/gentlegiantJGC/Minecraft-Model-Reader/releases/tag/${version}";
+    license = with lib.licenses; [ amulet ];
+    maintainers = with lib.maintainers; [ tibso ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 15d705be9f8c..c97930307139 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9126,6 +9126,8 @@ self: super: with self; {
 
   mindsdb-evaluator = callPackage ../development/python-modules/mindsdb-evaluator { };
 
+  minecraft-resource-pack = callPackage ../development/python-modules/minecraft-resource-pack { };
+
   minexr = callPackage ../development/python-modules/minexr { };
 
   miniaudio = callPackage ../development/python-modules/miniaudio {
