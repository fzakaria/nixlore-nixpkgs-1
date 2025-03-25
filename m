From: "Sylvain Fankhauser" <sephi@nibelheim.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.django-tasks: init at 0.6.1
Date: Tue, 25 Mar 2025 21:06:30 +0000
Message-ID: <393201.patch.04eab41479f6@nixpkgs.nixlore.dev>
In-Reply-To: <393201@nixpkgs.nixlore.dev>
References: <393201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393201/commits/04eab41479f6b2efaa0a353ed7ef9fb1656bdb80
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-tasks/default.nix   | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-tasks/default.nix

diff --git a/pkgs/development/python-modules/django-tasks/default.nix b/pkgs/development/python-modules/django-tasks/default.nix
new file mode 100644
index 000000000000..22777ae71ca1
--- /dev/null
+++ b/pkgs/development/python-modules/django-tasks/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  django,
+  django-stubs-ext,
+  typing-extensions,
+  coverage,
+  dj-database-url,
+  django-stubs,
+  ruff,
+  mysqlclient,
+  psycopg,
+}:
+
+buildPythonPackage rec {
+  pname = "django-tasks";
+  version = "0.6.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "RealOrangeOne";
+    repo = "django-tasks";
+    rev = version;
+    hash = "sha256-MLztM4jVQV2tHPcIExbPGX+hCHSTqaQJeTbQqaVA3V4=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    django
+    django-stubs-ext
+    typing-extensions
+  ];
+
+  optional-dependencies = {
+    dev = [
+      coverage
+      dj-database-url
+      django-stubs
+      ruff
+    ];
+    mysql = [
+      mysqlclient
+    ];
+    postgres = [
+      psycopg
+    ];
+  };
+
+  pythonImportsCheck = [
+    "django_tasks"
+  ];
+
+  meta = {
+    description = "A reference implementation and backport of background workers and tasks in Django";
+    homepage = "https://github.com/RealOrangeOne/django-tasks";
+    license = lib.licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 125ba193228c..360bc05bd483 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3720,6 +3720,8 @@ self: super: with self; {
 
   django-taggit = callPackage ../development/python-modules/django-taggit { };
 
+  django-tasks = callPackage ../development/python-modules/django-tasks { };
+
   django-tastypie = callPackage ../development/python-modules/django-tastypie { };
 
   django-tenants = callPackage ../development/python-modules/django-tenants { };
