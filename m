From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] datalad-gooey: move to Python packages
Date: Tue, 23 Jul 2024 12:53:47 +0000
Message-ID: <329403.patch.5daabc568f91@nixpkgs.nixlore.dev>
In-Reply-To: <329403@nixpkgs.nixlore.dev>
References: <329403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329403/commits/5daabc568f91cc4a569f40181a95151ea19a654e
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

datalad-gooey expoes a module system. Therefore we move
it to python-modules.

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/da/datalad-gooey/package.nix     | 57 -----------------
 .../python-modules/datalad-gooey/default.nix  | 64 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 68 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/by-name/da/datalad-gooey/package.nix
 create mode 100644 pkgs/development/python-modules/datalad-gooey/default.nix

diff --git a/pkgs/by-name/da/datalad-gooey/package.nix b/pkgs/by-name/da/datalad-gooey/package.nix
deleted file mode 100644
index c24bd27c87d7..000000000000
--- a/pkgs/by-name/da/datalad-gooey/package.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  git,
-  python3,
-  fetchFromGitHub,
-  fetchpatch,
-  darwin,
-  stdenv,
-  git-annex,
-}:
-
-python3.pkgs.buildPythonApplication {
-  pname = "datalad-gooey";
-  # many bug fixes on `master` but no new release
-  version = "unstable-2024-02-20";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "datalad";
-    repo = "datalad-gooey";
-    rev = "5bd6b9257ff1569439d2a77663271f5d665e61b6";
-    hash = "sha256-8779SLcV4wwJ3124lteGzvimDxgijyxa818ZrumPMs4=";
-  };
-
-  build-system = with python3.pkgs; [ setuptools ];
-
-  dependencies = with python3.pkgs; [
-    pyside6
-    pyqtdarktheme
-    datalad-next
-    outdated
-    datalad
-  ] ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.AppleScriptKit ];
-
-  pythonRemoveDeps = [ "applescript" ];
-
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
-  nativeCheckInputs = [
-    python3.pkgs.pytestCheckHook
-    python3.pkgs.pytest-qt
-    git
-    git-annex
-  ];
-
-  pythonImportsCheck = [ "datalad_gooey" ];
-
-  meta = {
-    description = "Graphical user interface (GUI) for DataLad";
-    homepage = "https://github.com/datalad/datalad-gooey";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ gador ];
-    mainProgram = "datalad-gooey";
-  };
-}
diff --git a/pkgs/development/python-modules/datalad-gooey/default.nix b/pkgs/development/python-modules/datalad-gooey/default.nix
new file mode 100644
index 000000000000..a84e6c7a2be7
--- /dev/null
+++ b/pkgs/development/python-modules/datalad-gooey/default.nix
@@ -0,0 +1,64 @@
+{
+  buildPythonPackage,
+  lib,
+  git,
+  fetchFromGitHub,
+  darwin,
+  setuptools,
+  stdenv,
+  git-annex,
+  pyside6,
+  pyqtdarktheme,
+  datalad-next,
+  outdated,
+  datalad,
+  pytestCheckHook,
+  pytest-qt,
+}:
+
+buildPythonPackage {
+  pname = "datalad-gooey";
+  # many bug fixes on `master` but no new release
+  version = "unstable-2024-02-20";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "datalad";
+    repo = "datalad-gooey";
+    rev = "5bd6b9257ff1569439d2a77663271f5d665e61b6";
+    hash = "sha256-8779SLcV4wwJ3124lteGzvimDxgijyxa818ZrumPMs4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pyside6
+    pyqtdarktheme
+    datalad-next
+    outdated
+    datalad
+  ] ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.AppleScriptKit ];
+
+  pythonRemoveDeps = [ "applescript" ];
+
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-qt
+    git
+    git-annex
+  ];
+
+  pythonImportsCheck = [ "datalad_gooey" ];
+
+  meta = {
+    description = "Graphical user interface (GUI) for DataLad";
+    homepage = "https://github.com/datalad/datalad-gooey";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gador ];
+    mainProgram = "datalad-gooey";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ef5eb8a70bc..96ff9ea24f4d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2185,6 +2185,8 @@ with pkgs;
 
   datalad = with python3Packages; toPythonApplication datalad;
 
+  datalad-gooey = with python3Packages; toPythonApplication datalad-gooey;
+
   darcs-to-git = callPackage ../applications/version-management/darcs-to-git { };
 
   degit = callPackage ../applications/version-management/degit { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b92cb57f4c6e..57d4f38b4c67 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2837,6 +2837,8 @@ self: super: with self; {
 
   datalad = callPackage ../development/python-modules/datalad { };
 
+  datalad-gooey = callPackage ../development/python-modules/datalad-gooey { };
+
   datalad-next = callPackage ../development/python-modules/datalad-next { };
 
   datamodeldict = callPackage ../development/python-modules/datamodeldict { };
