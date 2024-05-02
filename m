From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] python311Packages.django-sql-utils: init at 0.7.0
Date: Thu, 02 May 2024 23:21:51 +0000
Message-ID: <308647.patch.6b39d43b200c@nixpkgs.nixlore.dev>
In-Reply-To: <308647@nixpkgs.nixlore.dev>
References: <308647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308647/commits/6b39d43b200c9191b53c736f9135cc230fed500e
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-sql-utils/default.nix              | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-sql-utils/default.nix

diff --git a/pkgs/development/python-modules/django-sql-utils/default.nix b/pkgs/development/python-modules/django-sql-utils/default.nix
new file mode 100644
index 000000000000..a80d962136ec
--- /dev/null
+++ b/pkgs/development/python-modules/django-sql-utils/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, hatchling
+, django
+, sqlparse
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
+    rev = version;
+    hash = "sha256-OjKPxoWYheu8UQ14KvyiQyHISAQjJep+N4HRc4Msa1w=";
+  };
+
+  postPatch = ''
+    echo -e "\n[tool.hatch.build.targets.wheel]\npackages = [ \"sql_util\" ]" >> pyproject.toml
+  '';
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    django
+    sqlparse
+  ];
+
+  pythonImportsCheck = [ "sql_util" ];
+
+  meta = {
+    description = "SQL utilities for Django";
+    homepage = "https://github.com/martsberger/django-sql-utils";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9bd864f14143..b769d925e964 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3429,6 +3429,8 @@ self: super: with self; {
 
   django-soft-delete = callPackage ../development/python-modules/django-soft-delete { };
 
+  django-sql-utils = callPackage ../development/python-modules/django-sql-utils { };
+
   django-statici18n = callPackage ../development/python-modules/django-statici18n { };
 
   django-storages = callPackage ../development/python-modules/django-storages { };
