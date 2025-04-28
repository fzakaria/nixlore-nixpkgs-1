From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python313Packages.flexible-schema: init at 0.1
Date: Mon, 28 Apr 2025 19:48:37 +0000
Message-ID: <402605.patch.126e43e90bd1@nixpkgs.nixlore.dev>
In-Reply-To: <402605@nixpkgs.nixlore.dev>
References: <402605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402605/commits/126e43e90bd1cd194844fbcdfbf015110727e1a1
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flexible-schema/default.nix               | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/flexible-schema/default.nix

diff --git a/pkgs/development/python-modules/flexible-schema/default.nix b/pkgs/development/python-modules/flexible-schema/default.nix
new file mode 100644
index 000000000000..188e8482d2f8
--- /dev/null
+++ b/pkgs/development/python-modules/flexible-schema/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  jsonschema,
+  pyarrow,
+  typing-extensions,
+  pytestCheckHook,
+  pytest-cov-stub,
+}:
+
+buildPythonPackage rec {
+  pname = "flexible-schema";
+  version = "0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Medical-Event-Data-Standard";
+    repo = "flexible_schema";
+    tag = version;
+    hash = "sha256-H5dnyaUDbNfA/EubX6UPteXB8dMeDMkvuJkl3SlPhRo=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    jsonschema
+    pyarrow
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
+
+  pythonImportsCheck = [
+    "flexible_schema"
+  ];
+
+  meta = {
+    description = "Specify and validate schemas for PyArrow and JSON allowing optional columns, column re-ordering, and extra columns";
+    homepage = "https://flexible-schema.readthedocs.io";
+    changelog = "https://github.com/Medical-Event-Data-Standard/flexible_schema/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 25030c7b96a6..dd5002d9b720 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5435,6 +5435,8 @@ self: super: with self; {
 
   flexcache = callPackage ../development/python-modules/flexcache { };
 
+  flexible-schema = callPackage ../development/python-modules/flexible-schema { };
+
   flexit-bacnet = callPackage ../development/python-modules/flexit-bacnet { };
 
   flexmock = callPackage ../development/python-modules/flexmock { };
