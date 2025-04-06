From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python3Packages.django-jinja: normalize package directory and cleanup
Date: Sun, 06 Apr 2025 16:07:33 +0000
Message-ID: <396590.patch.08276b73ca1c@nixpkgs.nixlore.dev>
In-Reply-To: <396590@nixpkgs.nixlore.dev>
References: <396590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396590/commits/08276b73ca1c99fc761feb93f5d36021941efb93
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-jinja/default.nix   | 67 ++++++++++++++++++
 .../python-modules/django-jinja2/default.nix  | 70 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 68 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/development/python-modules/django-jinja/default.nix
 delete mode 100644 pkgs/development/python-modules/django-jinja2/default.nix

diff --git a/pkgs/development/python-modules/django-jinja/default.nix b/pkgs/development/python-modules/django-jinja/default.nix
new file mode 100644
index 000000000000..20f88ca5ac2c
--- /dev/null
+++ b/pkgs/development/python-modules/django-jinja/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  django,
+  jinja2,
+
+  # tests
+  pytest-django,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "django-jinja";
+  version = "2.11.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "niwinz";
+    repo = "django-jinja";
+    tag = version;
+    hash = "sha256-0gkv9xinHux8TRiNBLl/JgcimXU3CzysxzGR2jn7OZ4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    django
+    jinja2
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+  ];
+
+  preCheck = ''
+    pushd testing
+    export DJANGO_SETTINGS_MODULE=settings
+  '';
+
+  pytestFlagsArray = [
+    "testapp/tests.py"
+  ];
+
+  disabledTests = lib.optionals (lib.versionAtLeast django.version "5.2") [
+    # https://github.com/niwinz/django-jinja/issues/317
+    "test_autoscape_with_form_errors"
+  ];
+
+  postCheck = ''
+    popd
+  '';
+
+  meta = {
+    description = "Simple and nonobstructive jinja2 integration with Django";
+    homepage = "https://github.com/niwinz/django-jinja";
+    changelog = "https://github.com/niwinz/django-jinja/blob/${src.rev}/CHANGES.adoc";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/development/python-modules/django-jinja2/default.nix b/pkgs/development/python-modules/django-jinja2/default.nix
deleted file mode 100644
index 079a6ab677c1..000000000000
--- a/pkgs/development/python-modules/django-jinja2/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  pythonOlder,
-  fetchFromGitHub,
-
-  # build-system
-  setuptools,
-
-  # dependencies
-  django,
-  jinja2,
-
-  # tests
-  pytest-django,
-  pytestCheckHook
-}:
-
-buildPythonPackage rec {
-  pname = "django-jinja";
-  version = "2.11.0";
-  pyproject = true;
-
-  disabled = pythonOlder "3.8";
-
-  src = fetchFromGitHub {
-    owner = "niwinz";
-    repo = "django-jinja";
-    tag = version;
-    hash = "sha256-0gkv9xinHux8TRiNBLl/JgcimXU3CzysxzGR2jn7OZ4=";
-  };
-
-  build-system = [ setuptools ];
-
-  propagatedBuildInputs = [
-    django
-    jinja2
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-django
-  ];
-
-  preCheck = ''
-    pushd testing
-    export DJANGO_SETTINGS_MODULE=settings
-  '';
-
-  pytestFlagsArray = [
-    "testapp/tests.py"
-  ];
-
-  disabledTests = lib.optionals (lib.versionAtLeast django.version "5.2") [
-    # https://github.com/niwinz/django-jinja/issues/317
-    "test_autoscape_with_form_errors"
-  ];
-
-  postCheck = ''
-    popd
-  '';
-
-  meta = {
-    description = "Simple and nonobstructive jinja2 integration with Django";
-    homepage = "https://github.com/niwinz/django-jinja";
-    changelog = "https://github.com/niwinz/django-jinja/blob/${src.rev}/CHANGES.adoc";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 396a8a1c0f79..e5d023c680ce 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4093,7 +4093,7 @@ self: super: with self; {
 
   django-ipware = callPackage ../development/python-modules/django-ipware { };
 
-  django-jinja = callPackage ../development/python-modules/django-jinja2 { };
+  django-jinja = callPackage ../development/python-modules/django-jinja { };
 
   django-jquery-js = callPackage ../development/python-modules/django-jquery-js { };
 
