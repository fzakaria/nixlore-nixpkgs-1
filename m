From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.py-swagger-ui: init at 1.1.0
Date: Sat, 21 Oct 2023 13:29:14 +0000
Message-ID: <262544.patch.1cfa4d3222c0@nixpkgs.nixlore.dev>
In-Reply-To: <262544@nixpkgs.nixlore.dev>
References: <262544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262544/commits/1cfa4d3222c0964b6a7725d53624ace2930eaee0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packaged as a dependency for connexion.
---
 .../python-modules/py-swagger-ui/default.nix  | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/py-swagger-ui/default.nix

diff --git a/pkgs/development/python-modules/py-swagger-ui/default.nix b/pkgs/development/python-modules/py-swagger-ui/default.nix
new file mode 100644
index 000000000000..c62046d7fa37
--- /dev/null
+++ b/pkgs/development/python-modules/py-swagger-ui/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+
+# build-system
+, poetry-core
+
+# dependencies
+, importlib-resources
+, jinja2
+
+# tests
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "py-swagger-ui";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "spec-first";
+    repo = "py-swagger-ui";
+    rev = version;
+    hash = "sha256-XU+zrpefNW3+UA45P3wN5jNo8HWduG6T5krhqio92No=";
+  };
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = [
+    importlib-resources
+    jinja2
+  ];
+
+  pythonImportsCheck = [
+    "py_swagger_ui"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/spec-first/py-swagger-ui/releases/tag/${version}";
+    description = "Swagger UI bundled for usage with Python";
+    homepage = "https://github.com/spec-first/py-swagger-ui";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 51317d3dbaac..91272ceb82c0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9662,6 +9662,8 @@ self: super: with self; {
 
   py-ubjson = callPackage ../development/python-modules/py-ubjson { };
 
+  py-swagger-ui = callPackage ../development/python-modules/py-swagger-ui { };
+
   py-zabbix = callPackage ../development/python-modules/py-zabbix { };
 
   py17track = callPackage ../development/python-modules/py17track { };
