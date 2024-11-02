From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-elasticsearch-dsl: init at 8.0
Date: Sat, 02 Nov 2024 12:26:36 +0000
Message-ID: <353106.patch.2f4f315b3308@nixpkgs.nixlore.dev>
In-Reply-To: <353106@nixpkgs.nixlore.dev>
References: <353106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353106/commits/2f4f315b3308d1c18b22bb116c38e24f793face6
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-elasticsearch-dsl/default.nix      | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-elasticsearch-dsl/default.nix

diff --git a/pkgs/development/python-modules/django-elasticsearch-dsl/default.nix b/pkgs/development/python-modules/django-elasticsearch-dsl/default.nix
new file mode 100644
index 000000000000..55664730b5e7
--- /dev/null
+++ b/pkgs/development/python-modules/django-elasticsearch-dsl/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  elasticsearch-dsl,
+  django,
+  pythonOlder,
+  elastic-transport,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "django-elasticsearch-dsl";
+  version = "8.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "django-es";
+    repo = "django-elasticsearch-dsl";
+    rev = "refs/tags/${version}";
+    hash = "sha256-GizdFOM4UjI870XdE33D7uXHXkuv/bLYbyi9yyNjti8=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    django
+    elasticsearch-dsl
+    elastic-transport
+  ];
+
+  # Tests require running Elasticsearch daemon
+  doCheck = false;
+
+  pythonImportsCheck = [ "django_elasticsearch_dsl" ];
+
+  meta = {
+    description = "Wrapper around elasticsearch-dsl-py for Django models";
+    homepage = "https://github.com/sabricot/django-elasticsearch-dsl";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ae8070db1bb9..af706d0ea5bb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3388,6 +3388,8 @@ self: super: with self; {
 
   django-dynamic-preferences = callPackage ../development/python-modules/django-dynamic-preferences { };
 
+  django-elasticsearch-dsl = callPackage ../development/python-modules/django-elasticsearch-dsl { };
+
   django-encrypted-model-fields = callPackage ../development/python-modules/django-encrypted-model-fields { };
 
   django-environ = callPackage ../development/python-modules/django-environ { };
