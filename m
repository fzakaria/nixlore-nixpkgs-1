From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-axes: init at 7.0.0
Date: Fri, 04 Oct 2024 21:26:36 +0000
Message-ID: <346522.patch.3927efcb1f7c@nixpkgs.nixlore.dev>
In-Reply-To: <346522@nixpkgs.nixlore.dev>
References: <346522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346522/commits/3927efcb1f7c956d4af076b7f3002881ed488b35
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-axes/default.nix    | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-axes/default.nix

diff --git a/pkgs/development/python-modules/django-axes/default.nix b/pkgs/development/python-modules/django-axes/default.nix
new file mode 100644
index 000000000000..b3c2f8cd6ac0
--- /dev/null
+++ b/pkgs/development/python-modules/django-axes/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools-scm,
+  django,
+  django-ipware,
+  pytestCheckHook,
+  pytest-cov-stub,
+  pytest-django,
+}:
+
+buildPythonPackage rec {
+  pname = "django-axes";
+  version = "7.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jazzband";
+    repo = "django-axes";
+    rev = version;
+    hash = "sha256-xcA5PN8gznY6BQwHXT42WcOLnIlUACRh33zOlsCpRHE=";
+  };
+
+  build-system = [ setuptools-scm ];
+
+  dependencies = [ django ];
+
+  nativeCheckInputs = [
+    django-ipware
+    pytestCheckHook
+    pytest-cov-stub
+    pytest-django
+  ];
+
+  env.DJANGO_SETTINGS_MODULE = "tests.settings";
+
+  pythonImportsCheck = [ "axes" ];
+
+  meta = {
+    description = "Keep track of failed login attempts in Django-powered sites";
+    homepage = "https://github.com/jazzband/django-axes";
+    maintainers = with lib.maintainers; [ sikmir ];
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9dcd98777484..f5ac469b9537 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3304,6 +3304,8 @@ self: super: with self; {
 
   django-autocomplete-light = callPackage ../development/python-modules/django-autocomplete-light { };
 
+  django-axes = callPackage ../development/python-modules/django-axes { };
+
   django-bootstrap3 = callPackage ../development/python-modules/django-bootstrap3 { };
 
   django-bootstrap4 = callPackage ../development/python-modules/django-bootstrap4 { };
