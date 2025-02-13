From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.textual-serve: init at 1.1.1
Date: Thu, 13 Feb 2025 18:14:59 +0000
Message-ID: <381825.patch.81024f9037e0@nixpkgs.nixlore.dev>
In-Reply-To: <381825@nixpkgs.nixlore.dev>
References: <381825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381825/commits/81024f9037e0c74aa3fa0953fcfe7796a0b7969e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/textual-serve/default.nix  | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/textual-serve/default.nix

diff --git a/pkgs/development/python-modules/textual-serve/default.nix b/pkgs/development/python-modules/textual-serve/default.nix
new file mode 100644
index 000000000000..8a50b830ed0b
--- /dev/null
+++ b/pkgs/development/python-modules/textual-serve/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  aiohttp,
+  aiohttp-jinja2,
+  jinja2,
+  rich,
+  textual,
+}:
+
+buildPythonPackage rec {
+  pname = "textual-serve";
+  version = "1.1.1";
+  pyproject = true;
+
+  # No tags on GitHub
+  src = fetchPypi {
+    pname = "textual_serve";
+    inherit version;
+    hash = "sha256-ccZiRyxGLl42je/GYO5ujq47/aiMpAwFDFVHRobrDFQ=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    aiohttp
+    aiohttp-jinja2
+    jinja2
+    rich
+    textual
+  ];
+
+  pythonImportsCheck = [
+    "textual_serve"
+  ];
+
+  # No tests in the pypi archive
+  doCheck = false;
+
+  meta = {
+    description = "Turn your Textual TUIs in to web applications";
+    homepage = "https://pypi.org/project/textual-serve/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f3e04032c2d9..86b1f557c827 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16247,6 +16247,8 @@ self: super: with self; {
 
   textual-fastdatatable = callPackage ../development/python-modules/textual-fastdatatable { };
 
+  textual-serve = callPackage ../development/python-modules/textual-serve { };
+
   textual-slider = callPackage ../development/python-modules/textual-slider { };
 
   textual-universal-directorytree = callPackage ../development/python-modules/textual-universal-directorytree { };
