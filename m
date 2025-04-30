From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.recursivenodes: init at 0.3.0
Date: Wed, 30 Apr 2025 15:39:20 +0000
Message-ID: <403090.patch.8f66f3427817@nixpkgs.nixlore.dev>
In-Reply-To: <403090@nixpkgs.nixlore.dev>
References: <403090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403090/commits/8f66f34278175c524dfe22a43b6e82208d094031
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/recursivenodes/default.nix | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/recursivenodes/default.nix

diff --git a/pkgs/development/python-modules/recursivenodes/default.nix b/pkgs/development/python-modules/recursivenodes/default.nix
new file mode 100644
index 000000000000..8194aeb0e48b
--- /dev/null
+++ b/pkgs/development/python-modules/recursivenodes/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitLab,
+  setuptools,
+  numpy,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "recursivenodes";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "tisaac";
+    repo = "recursivenodes";
+    tag = "v${version}";
+    hash = "sha256-RThTrYxM4dvTclUZrnne1q1ij9k6aJEeYKTZaxqzs5g=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    numpy
+  ];
+
+  pythonImportsCheck = [ "recursivenodes" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    homepage = "https://tisaac.gitlab.io/recursivenodes/";
+    downloadPage = "https://gitlab.com/tisaac/recursivenodes";
+    description = "Recursive, parameter-free, explicitly defined interpolation nodes for simplices";
+    changelog = "https://gitlab.com/tisaac/recursivenodes/-/releases/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1613dfd9e0b5..0bed59eb54ca 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14884,6 +14884,8 @@ self: super: with self; {
     callPackage ../development/python-modules/recursive-pth-loader { }
   );
 
+  recursivenodes = callPackage ../development/python-modules/recursivenodes { };
+
   red-black-tree-mod = callPackage ../development/python-modules/red-black-tree-mod { };
 
   redbaron = callPackage ../development/python-modules/redbaron { };
