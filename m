From: "Tibso" <thibaut.dls28@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] amulet-map-editor: init at 0.10.44
Date: Fri, 09 May 2025 11:43:10 +0000
Message-ID: <405548.patch.8f4580d2c8dd@nixpkgs.nixlore.dev>
In-Reply-To: <405548@nixpkgs.nixlore.dev>
References: <405548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405548/commits/8f4580d2c8dd7cfa872893d31fda36cd7935c543
X-GitHub-Login: Tibso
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
index 000000000000..f348d1aea55a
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
+  version = "0.10.44";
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
+    hash = "sha256-+6u7Ou+zyDkuyHZXH5J/pX3ygKJx2AsXJK+KmaIMSh0=";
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
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ tibso ];
+  };
+}
