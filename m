From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.django-agnocomplete: init at 2.2.0
Date: Mon, 02 Jun 2025 19:31:09 +0000
Message-ID: <413335.patch.ee9e18e982b8@nixpkgs.nixlore.dev>
In-Reply-To: <413335@nixpkgs.nixlore.dev>
References: <413335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413335/commits/ee9e18e982b829cefba04b2037ea61f18731f1d0
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-agnocomplete/default.nix           | 83 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 85 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-agnocomplete/default.nix

diff --git a/pkgs/development/python-modules/django-agnocomplete/default.nix b/pkgs/development/python-modules/django-agnocomplete/default.nix
new file mode 100644
index 000000000000..34551d79d028
--- /dev/null
+++ b/pkgs/development/python-modules/django-agnocomplete/default.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  django,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  requests,
+  six,
+  pytestCheckHook,
+  pytest-cov-stub,
+  pytest-django,
+  mock,
+  pyyaml,
+}:
+buildPythonPackage rec {
+  pname = "django-agnocomplete";
+  version = "2.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "peopledoc";
+    repo = "django-agnocomplete";
+    rev = version;
+    hash = "sha256-SDuLJM/ZvROkBOSbaVi6FMDRcR5Um4UrdPSq1ZMrlXM=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    django
+    requests
+    six
+  ];
+
+  pythonImportsCheck = [
+    "agnocomplete"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+    pytest-django
+    mock
+    pyyaml
+  ];
+
+  postPatch = ''
+    # 1. The "default.html" templates for forms and formsets will be removed.
+    #    These were proxies to the equivalent "table.html" templates, but the new
+    #    "div.html" templates will be the default from Django 5.0.
+    #    https://docs.djangoproject.com/en/4.2/releases/4.1/
+    #    https://docs.djangoproject.com/en/4.2/ref/forms/api/#as-div
+    #
+    # 2. assertQuerysetEqual() is deprecated in favor of assertQuerySetEqual()
+    substituteInPlace demo/tests/test_fields.py \
+      --replace-fail '"{}".format(form)' 'form.as_div()' \
+      --replace-fail "assertQuerysetEqual" "assertQuerySetEqual"
+  '';
+
+  disabledTests = [
+    # Exception message does not match for abstract class test, but the result
+    # should be the same: can't instantiate abstract class
+    "test_AgnocompleteBase"
+    "test_AgnocompleteModel"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "front-end agnostic toolbox for autocompletion fields";
+    homepage = "https://github.com/peopledoc/django-agnocomplete";
+    changelog = "https://github.com/peopledoc/django-agnocomplete/blob/${src.rev}/CHANGELOG.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      LorenzBischof
+      jcollie
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bc2a77471386..1ace00442c3d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3836,6 +3836,8 @@ self: super: with self; {
 
   django-admin-sortable2 = callPackage ../development/python-modules/django-admin-sortable2 { };
 
+  django-agnocomplete = callPackage ../development/python-modules/django-agnocomplete { };
+
   django-allauth = callPackage ../development/python-modules/django-allauth { };
 
   django-annoying = callPackage ../development/python-modules/django-annoying { };
