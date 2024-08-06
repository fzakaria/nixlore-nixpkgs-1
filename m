From: "Robert Medeiros" <robert@crimeminister.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jinja2-strcase: init at 0.0.2
Date: Tue, 06 Aug 2024 19:20:30 +0000
Message-ID: <332802.patch.8481559208eb@nixpkgs.nixlore.dev>
In-Reply-To: <332802@nixpkgs.nixlore.dev>
References: <332802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332802/commits/8481559208eb4e026d3782f81cd8fe771fa62956
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 .../python-modules/jinja2-strcase/default.nix | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/jinja2-strcase/default.nix

diff --git a/pkgs/development/python-modules/jinja2-strcase/default.nix b/pkgs/development/python-modules/jinja2-strcase/default.nix
new file mode 100644
index 000000000000..35b335ebf313
--- /dev/null
+++ b/pkgs/development/python-modules/jinja2-strcase/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  freezegun,
+  jinja2,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "jinja2-strcase";
+  version = "0.0.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-2Qw3971A00WqzI94sIf2bmxapMloqyOnkVc/z3VsM3k=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ jinja2 ];
+
+  nativeCheckInputs = [
+    freezegun
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "jinja2_strcase" ];
+
+  doCheck = false; # no tests
+
+  meta = {
+    homepage = "https://github.com/marchmiel/jinja2-strcase";
+    description = "Library for converting string case in Jinja2 templates";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ crimeminister ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f6415f71215b..504dd5c5e1d1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6558,6 +6558,8 @@ self: super: with self; {
 
   jinja2-pluralize = callPackage ../development/python-modules/jinja2-pluralize { };
 
+  jinja2-strcase = callPackage ../development/python-modules/jinja2-strcase { };
+
   jinja2-time = callPackage ../development/python-modules/jinja2-time { };
 
   jira = callPackage ../development/python-modules/jira { };
