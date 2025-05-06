From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyvistaqt: init at 0.11.2
Date: Tue, 06 May 2025 15:20:33 +0000
Message-ID: <404666.patch.ec782ac87de0@nixpkgs.nixlore.dev>
In-Reply-To: <404666@nixpkgs.nixlore.dev>
References: <404666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404666/commits/ec782ac87de02b605aa17b0e286061dea62768bc
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyvistaqt/default.nix      | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyvistaqt/default.nix

diff --git a/pkgs/development/python-modules/pyvistaqt/default.nix b/pkgs/development/python-modules/pyvistaqt/default.nix
new file mode 100644
index 000000000000..8498ae792417
--- /dev/null
+++ b/pkgs/development/python-modules/pyvistaqt/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  qtpy,
+  pyvista,
+}:
+
+buildPythonPackage rec {
+  version = "0.11.2";
+  pname = "pyvistaqt";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pyvista";
+    repo = "pyvistaqt";
+    tag = version;
+    hash = "sha256-B8NyJVEYzqUAG2zi/YuowpRhbHUNprPA0F6Uh2hYsF0=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    qtpy
+    pyvista
+  ];
+
+  pythonImportsCheck = [ "pyvistaqt" ];
+
+  # Qt related tests cannot run in sandbox
+  # Fatal Python error: Aborted
+  doCheck = false;
+
+  meta = {
+    homepage = "http://qtdocs.pyvista.org/";
+    downloadPage = "https://github.com/pyvista/pyvistaqt";
+    description = "Pyvista Qt Plotter";
+    changelog = "https://github.com/pyvista/pyvistaqt/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c0eb34fc8f6f..ca4f0c5fd4c9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14501,6 +14501,8 @@ self: super: with self; {
 
   pyvista = callPackage ../development/python-modules/pyvista { };
 
+  pyvistaqt = callPackage ../development/python-modules/pyvistaqt { };
+
   pyviz-comms = callPackage ../development/python-modules/pyviz-comms { };
 
   pyvizio = callPackage ../development/python-modules/pyvizio { };
