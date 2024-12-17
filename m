From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.types-jinja2: init at 2.11.9
Date: Tue, 17 Dec 2024 20:44:27 +0000
Message-ID: <365989.patch.3adb286e07d9@nixpkgs.nixlore.dev>
In-Reply-To: <365989@nixpkgs.nixlore.dev>
References: <365989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365989/commits/3adb286e07d97bf23d19c6ce274b89f38f49d6ab
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-jinja2/default.nix   | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/types-jinja2/default.nix

diff --git a/pkgs/development/python-modules/types-jinja2/default.nix b/pkgs/development/python-modules/types-jinja2/default.nix
new file mode 100644
index 000000000000..450f1bde82c8
--- /dev/null
+++ b/pkgs/development/python-modules/types-jinja2/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  types-markupsafe,
+}:
+
+buildPythonPackage rec {
+  pname = "types-jinja2";
+  version = "2.11.9";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "types-Jinja2";
+    inherit version;
+    hash = "sha256-29x0pAq6eu1SC35Niejw/kKGUYSUIIs1EjvPCE1LjIE=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    types-markupsafe
+  ];
+
+  meta = {
+    description = "Typing stubs for Jinja2";
+    homepage = "https://pypi.org/project/types-Jinja2/";
+    changelog = "https://github.com/typeshed-internal/stub_uploader/blob/main/data/changelogs/MarkupSafe.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d168bb834222..18f810e5aa27 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17241,6 +17241,8 @@ self: super: with self; {
 
   types-ipaddress = callPackage ../development/python-modules/types-ipaddress { };
 
+  types-jinja2 = callPackage ../development/python-modules/types-jinja2 { };
+
   types-lxml = callPackage ../development/python-modules/types-lxml { };
 
   types-markdown = callPackage ../development/python-modules/types-markdown { };
