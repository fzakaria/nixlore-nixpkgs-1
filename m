From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] python3Packages.strawberry-django: init at 0.47.1
Date: Fri, 02 Aug 2024 11:42:02 +0000
Message-ID: <331750.patch.4b9f89c0d1ed@nixpkgs.nixlore.dev>
In-Reply-To: <331750@nixpkgs.nixlore.dev>
References: <331750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331750/commits/4b9f89c0d1edfb0913ff11e8e3798c685c830819
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../strawberry-django/default.nix             | 79 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/python-modules/strawberry-django/default.nix

diff --git a/pkgs/development/python-modules/strawberry-django/default.nix b/pkgs/development/python-modules/strawberry-django/default.nix
new file mode 100644
index 000000000000..ea6326714e57
--- /dev/null
+++ b/pkgs/development/python-modules/strawberry-django/default.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  setuptools,
+  asgiref,
+  django,
+  strawberry-graphql,
+  django-debug-toolbar,
+  django-choices-field,
+
+  # check inputs
+  pytestCheckHook,
+  django-guardian,
+  django-mptt,
+  django-polymorphic,
+  factory-boy,
+  pillow,
+  psycopg2,
+  pytest-cov-stub,
+  pytest-django,
+  pytest-mock,
+  pytest-snapshot,
+}:
+
+buildPythonPackage rec {
+  pname = "strawberry-django";
+  version = "0.47.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "strawberry-graphql";
+    repo = "strawberry-django";
+    rev = "v${version}";
+    hash = "sha256-N7/EJ1AQ2xUJCEX6/xtyH1o/CuDzlvrUtpoDLq+H1WU=";
+  };
+
+  build-system = [
+    poetry-core
+    setuptools
+  ];
+
+  dependencies = [
+    asgiref
+    django
+    strawberry-graphql
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+
+    django-guardian
+    django-mptt
+    django-polymorphic
+    factory-boy
+    pillow
+    psycopg2
+    pytest-cov-stub
+    pytest-django
+    pytest-mock
+    pytest-snapshot
+  ] ++ optional-dependencies.debug-toolbar ++ optional-dependencies.enum;
+
+  pythonImportsCheck = [ "strawberry_django" ];
+
+  optional-dependencies = {
+    debug-toolbar = [ django-debug-toolbar ];
+    enum = [ django-choices-field ];
+  };
+
+  meta = {
+    description = "Strawberry GraphQL Django extension";
+    homepage = "https://github.com/strawberry-graphql/strawberry-django";
+    changelog = "https://github.com/strawberry-graphql/strawberry-django/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ minijackson ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 33c8099475be..327e7019a472 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15087,6 +15087,8 @@ self: super: with self; {
 
   strawberry-graphql = callPackage ../development/python-modules/strawberry-graphql { };
 
+  strawberry-django = callPackage ../development/python-modules/strawberry-django { };
+
   strct = callPackage ../development/python-modules/strct { };
 
   streamcontroller-plugin-tools = callPackage ../development/python-modules/streamcontroller-plugin-tools { };
