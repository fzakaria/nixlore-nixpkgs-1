From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.django-app-helper: init at 3.3.4
Date: Fri, 01 Nov 2024 10:56:35 +0000
Message-ID: <352837.patch.7516bbce81f2@nixpkgs.nixlore.dev>
In-Reply-To: <352837@nixpkgs.nixlore.dev>
References: <352837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352837/commits/7516bbce81f2c5b576d6474799ab0548041b2fc2
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-app-helper/default.nix             | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-app-helper/default.nix

diff --git a/pkgs/development/python-modules/django-app-helper/default.nix b/pkgs/development/python-modules/django-app-helper/default.nix
new file mode 100644
index 000000000000..f0c829ff05b5
--- /dev/null
+++ b/pkgs/development/python-modules/django-app-helper/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  django,
+  pythonOlder,
+  setuptools,
+  docopt,
+  dj-database-url,
+  python,
+  django-filer,
+  six,
+  django-app-helper,
+}:
+
+buildPythonPackage rec {
+  pname = "django-app-helper";
+  version = "3.3.4";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "nephila";
+    repo = "django-app-helper";
+    rev = "refs/tags/${version}";
+    hash = "sha256-4nFg8B1uxGJVY1jcGr0e2Oi14lqXcFOi0HJ+ogE2ikg=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    dj-database-url
+    docopt
+    six
+  ];
+
+  checkInputs = [ django-filer ];
+
+  # Tests depend on django-filer, which depends on this package.
+  # To avoid infinite recursion, we only enable tests when building passthru.tests.
+  doCheck = false;
+
+  checkPhase = ''
+    ${python.interpreter} helper.py
+  '';
+
+  pythonImportsCheck = [ "app_helper" ];
+
+  passthru.tests = {
+    runTests = django-app-helper.overrideAttrs (_: {
+      doCheck = true;
+    });
+  };
+
+  meta = {
+    description = "Helper for Django applications development";
+    homepage = "https://django-app-helper.readthedocs.io";
+    changelog = "https://github.com/nephila/django-app-helper/releases/tag/${version}";
+    license = lib.licenses.gpl2Only;
+    maintainers = [ lib.maintainers.onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eb1a12c33f6a..86051f952ded 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3333,6 +3333,8 @@ self: super: with self; {
 
   django-appconf = callPackage ../development/python-modules/django-appconf { };
 
+  django-app-helper = callPackage ../development/python-modules/django-app-helper { };
+
   django-auditlog = callPackage ../development/python-modules/django-auditlog { };
 
   django-auth-ldap = callPackage ../development/python-modules/django-auth-ldap { };
