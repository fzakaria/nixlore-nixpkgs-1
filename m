From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/34] python3Packages.django-object-actions: init at 4.3.0
Date: Sat, 09 Nov 2024 20:02:12 +0000
Message-ID: <354836.patch.d51ff8f17db6@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/d51ff8f17db640cf1df94622e6111b5bf079f41a
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-object-actions/default.nix         | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-object-actions/default.nix

diff --git a/pkgs/development/python-modules/django-object-actions/default.nix b/pkgs/development/python-modules/django-object-actions/default.nix
new file mode 100644
index 000000000000..1ee00bb43577
--- /dev/null
+++ b/pkgs/development/python-modules/django-object-actions/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pytestCheckHook,
+  django-extensions,
+  factory-boy,
+  dj-database-url,
+  pytest-django,
+}:
+
+buildPythonPackage rec {
+  pname = "django-object-actions";
+  version = "4.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "crccheck";
+    repo = "django-object-actions";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-qhwn4yg/LzKcSo4SDEYBdSfnfJXsr59avx0uLlufDYw=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    django-extensions
+    pytest-django
+    factory-boy
+    dj-database-url
+  ];
+
+  preCheck = ''
+    export DJANGO_SETTINGS_MODULE='example_project.settings'
+  '';
+
+  disabledTests = [
+    "test_action_on_a_model_with_arbitrary_pk_works"
+    "test_action_on_a_model_with_slash_in_pk_works"
+  ];
+
+  pythonImportsCheck = [ "django_object_actions" ];
+
+  meta = {
+    changelog = "https://github.com/crccheck/django-object-actions/releases/tag/v${version}";
+    description = "Django app for easily adding object tools in the Django admin";
+    homepage = "https://github.com/crccheck/django-object-actions";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 22e03024d9f8..c3202785e0f0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3555,6 +3555,8 @@ self: super: with self; {
 
   django-ninja = callPackage ../development/python-modules/django-ninja { };
 
+  django-object-actions = callPackage ../development/python-modules/django-object-actions { };
+
   django-oauth-toolkit = callPackage ../development/python-modules/django-oauth-toolkit { };
 
   django-otp = callPackage ../development/python-modules/django-otp { };
