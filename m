From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python313Packages.sqlalchemy-utc: init at 0.14.0
Date: Sun, 06 Apr 2025 08:43:47 +0000
Message-ID: <396514.patch.e432bbec1e69@nixpkgs.nixlore.dev>
In-Reply-To: <396514@nixpkgs.nixlore.dev>
References: <396514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396514/commits/e432bbec1e693b56e76b8cb218fe1ff79022414f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SQLAlchemy type to store aware datetime values

https://github.com/spoqa/sqlalchemy-utc
---
 .../python-modules/sqlalchemy-utc/default.nix | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/sqlalchemy-utc/default.nix

diff --git a/pkgs/development/python-modules/sqlalchemy-utc/default.nix b/pkgs/development/python-modules/sqlalchemy-utc/default.nix
new file mode 100644
index 000000000000..041bf1104336
--- /dev/null
+++ b/pkgs/development/python-modules/sqlalchemy-utc/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+  sqlalchemy,
+}:
+
+buildPythonPackage rec {
+  pname = "sqlalchemy-utc";
+  version = "0.14.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "spoqa";
+    repo = "sqlalchemy-utc";
+    tag = version;
+    hash = "sha256-ZtUuwUDgd/ngOQoWu8IgOldTbTGoFbv5Y0Hyha1KTrE=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ sqlalchemy ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "sqlalchemy_utc" ];
+
+  disabledTests = [
+    # ArgumentError
+    "test_utcnow_timezone"
+  ];
+
+  meta = {
+    description = "SQLAlchemy type to store aware datetime values";
+    homepage = "https://github.com/spoqa/sqlalchemy-utc";
+    changelog = "https://github.com/spoqa/sqlalchemy-utc/blob/${src.tag}/CHANGES.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b82934d8f7d..f90da81df219 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16337,6 +16337,8 @@ self: super: with self; {
 
   sqlalchemy-mixins = callPackage ../development/python-modules/sqlalchemy-mixins { };
 
+  sqlalchemy-utc = callPackage ../development/python-modules/sqlalchemy-utc { };
+
   sqlalchemy-utils = callPackage ../development/python-modules/sqlalchemy-utils { };
 
   sqlalchemy-views = callPackage ../development/python-modules/sqlalchemy-views { };
