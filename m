From: "Tibso" <thibaut.dls28@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] amulet-map-editor: init at 0.10.42
Date: Fri, 04 Jul 2025 15:55:50 +0000
Message-ID: <422452.patch.d40cb486e94f@nixpkgs.nixlore.dev>
In-Reply-To: <422452@nixpkgs.nixlore.dev>
References: <422452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422452/commits/d40cb486e94ff5649a0fc8c5fc89ad9fa1c99f44
X-GitHub-Login: erkingoksuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leah Amelia Chen <hi@pluie.me>
---
 pkgs/by-name/am/amulet-map-editor/package.nix | 79 +++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/am/amulet-map-editor/package.nix

diff --git a/pkgs/by-name/am/amulet-map-editor/package.nix b/pkgs/by-name/am/amulet-map-editor/package.nix
new file mode 100644
index 000000000000..c76ad89e02c5
--- /dev/null
+++ b/pkgs/by-name/am/amulet-map-editor/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  nix-update-script,
+  writableTmpDirAsHomeHook,
+}:
+let
+  version = "0.10.42";
+in
+python3.pkgs.buildPythonApplication {
+  pname = "amulet-map-editor";
+  inherit version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Amulet-Team";
+    repo = "Amulet-Map-Editor";
+    tag = version;
+    hash = "sha256-rMLRNE+DwZXpB9tNPHwQo53HLGnRtAy0kt6subMF778=";
+  };
+
+  build-system = with python3.pkgs; [
+    setuptools
+    wheel
+    cython
+    versioneer
+    numpy_1
+  ];
+
+  dependencies = with python3.pkgs; [
+    pillow
+    # need wxpython to use "numpy_1" instead of latest version
+    (wxpython.overridePythonAttrs (_: {
+      propagatedBuildInputs = [
+        numpy_1
+        pillow
+        six
+      ];
+    }))
+    pyopengl
+    pymctranslate
+    minecraft-resource-pack
+    amulet-core
+    amulet-nbt
+    platformdirs
+  ];
+
+  optional-dependencies = with python3.pkgs; {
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
+  pythonRelaxDeps = [ "platformdirs" ];
+
+  pythonImportsCheck = [ "amulet_map_editor" ];
+  nativeCheckInputs = [
+    python3.pkgs.pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Minecraft world editor and converter that supports all versions since Java 1.12 and Bedrock 1.7";
+    homepage = "https://github.com/Amulet-Team/Amulet-Map-Editor";
+    changelog = "https://github.com/Amulet-Team/Amulet-Map-Editor/releases/tag/${version}";
+    license = with lib.licenses; [ amulet ];
+    maintainers = with lib.maintainers; [ tibso ];
+  };
+}
