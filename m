From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.sqlalchemy-file: init at 0.6.0
Date: Fri, 09 Aug 2024 01:36:32 +0000
Message-ID: <333337.patch.6dce5aafd355@nixpkgs.nixlore.dev>
In-Reply-To: <333337@nixpkgs.nixlore.dev>
References: <333337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333337/commits/6dce5aafd3553d75d4879b6bbe89efb6676d7c31
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sqlalchemy-file/default.nix               | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/sqlalchemy-file/default.nix

diff --git a/pkgs/development/python-modules/sqlalchemy-file/default.nix b/pkgs/development/python-modules/sqlalchemy-file/default.nix
new file mode 100644
index 000000000000..3fad04838acd
--- /dev/null
+++ b/pkgs/development/python-modules/sqlalchemy-file/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  fasteners,
+  libcloud,
+  pillow,
+  pytestCheckHook,
+  sqlalchemy,
+  sqlmodel,
+}:
+
+buildPythonPackage rec {
+  pname = "sqlalchemy-file";
+  version = "0.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jowilf";
+    repo = "sqlalchemy-file";
+    rev = version;
+    hash = "sha256-gtW7YA/rQ48tnqPdypMnSqqtwb90nhAkiQNhgEr1M3I=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    libcloud
+    sqlalchemy
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    fasteners
+    pillow
+    sqlmodel
+  ];
+
+  preCheck = ''
+    # used in get_test_container in tests/utils.py
+    # fixes FileNotFoundError: [Errno 2] No such file or directory: '/tmp/storage/...'
+    mkdir .storage
+    export LOCAL_PATH="$PWD/.storage"
+  '';
+
+  disabledTestPaths = lib.optionals stdenv.isDarwin [
+    # very flaky, sandbox issues?
+    # libcloud.storage.types.ContainerDoesNotExistError
+    # sqlite3.OperationalError: attempt to write a readonly database
+    "tests/test_content_type_validator.py"
+    "tests/test_image_field.py"
+    "tests/test_image_validator.py"
+    "tests/test_metadata.py"
+    "tests/test_multiple_field.py"
+    "tests/test_multiple_storage.py"
+    "tests/test_processor.py"
+    "tests/test_single_field.py"
+    "tests/test_size_validator.py"
+    "tests/test_sqlmodel.py"
+  ];
+
+  pythonImportsCheck = [
+    "sqlalchemy_file"
+    "sqlalchemy_file.file"
+    "sqlalchemy_file.types"
+    "sqlalchemy_file.helpers"
+  ];
+
+  meta = with lib; {
+    description = "SQLAlchemy extension for attaching files to SQLAlchemy model and uploading them to various storage with Apache Libcloud";
+    homepage = "https://github.com/jowilf/sqlalchemy-file";
+    changelog = "https://github.com/jowilf/sqlalchemy-file/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ pbsds ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7010d1d8a410..594df1ed974d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14864,6 +14864,8 @@ self: super: with self; {
 
   sqlalchemy-continuum = callPackage ../development/python-modules/sqlalchemy-continuum { };
 
+  sqlalchemy-file = callPackage ../development/python-modules/sqlalchemy-file { };
+
   sqlalchemy-i18n = callPackage ../development/python-modules/sqlalchemy-i18n { };
 
   sqlalchemy-jsonfield = callPackage ../development/python-modules/sqlalchemy-jsonfield { };
