From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] python3Packages.django-sql-utils: init at 0.7.0
Date: Sat, 01 Mar 2025 09:10:20 +0000
Message-ID: <386013.patch.a3c502b6c995@nixpkgs.nixlore.dev>
In-Reply-To: <386013@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013/commits/a3c502b6c9957bffddce57e9c301682d56c0dc41
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Defelo <mail@defelo.de>
---
 .../django-sql-utils/default.nix              | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-sql-utils/default.nix

diff --git a/pkgs/development/python-modules/django-sql-utils/default.nix b/pkgs/development/python-modules/django-sql-utils/default.nix
new file mode 100644
index 000000000000..e7da7d945931
--- /dev/null
+++ b/pkgs/development/python-modules/django-sql-utils/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  django,
+  sqlparse,
+  pytestCheckHook,
+  pytest-django,
+}:
+
+buildPythonPackage rec {
+  pname = "django-sql-utils";
+  version = "0.7.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "martsberger";
+    repo = "django-sql-utils";
+    tag = version;
+    hash = "sha256-OjKPxoWYheu8UQ14KvyiQyHISAQjJep+N4HRc4Msa1w=";
+  };
+
+  postPatch = ''
+    echo -e "\n[tool.hatch.build.targets.wheel]\npackages = [ \"sql_util\" ]" >> pyproject.toml
+  '';
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    django
+    sqlparse
+  ];
+
+  env = {
+    DJANGO_SETTINGS_MODULE = "sql_util.tests.test_sqlite_settings";
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+  ];
+
+  pythonImportsCheck = [ "sql_util" ];
+
+  meta = {
+    description = "SQL utilities for Django";
+    homepage = "https://github.com/martsberger/django-sql-utils";
+    changelog = "https://github.com/martsberger/django-sql-utils/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ defelo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eff00901bcb9..51aa73d81d06 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3726,6 +3726,8 @@ self: super: with self; {
 
   django-soft-delete = callPackage ../development/python-modules/django-soft-delete { };
 
+  django-sql-utils = callPackage ../development/python-modules/django-sql-utils { };
+
   django-statici18n = callPackage ../development/python-modules/django-statici18n { };
 
   django-storages = callPackage ../development/python-modules/django-storages { };
