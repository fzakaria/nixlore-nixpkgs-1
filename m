From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-pydantic-field: init at 0.3.13
Date: Wed, 28 May 2025 13:04:19 +0000
Message-ID: <411727.patch.ff93fe234660@nixpkgs.nixlore.dev>
In-Reply-To: <411727@nixpkgs.nixlore.dev>
References: <411727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411727/commits/ff93fe234660fe9c878ba1dff30963554cc16dbb
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-pydantic-field/default.nix         | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-pydantic-field/default.nix

diff --git a/pkgs/development/python-modules/django-pydantic-field/default.nix b/pkgs/development/python-modules/django-pydantic-field/default.nix
new file mode 100644
index 000000000000..267988b86056
--- /dev/null
+++ b/pkgs/development/python-modules/django-pydantic-field/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  django,
+  dj-database-url,
+  inflection,
+  pydantic,
+  pytestCheckHook,
+  pytest-django,
+  djangorestframework,
+  pyyaml,
+  setuptools,
+  syrupy,
+  uritemplate,
+}:
+
+buildPythonPackage rec {
+  pname = "django-pydantic-field";
+  version = "0.3.13";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "surenkov";
+    repo = "django-pydantic-field";
+    tag = "v${version}";
+    hash = "sha256-RxZxDQZdFiT67YcAQtf4t42XU3XfzT3KS7ZCyfHZUOs=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    django
+    pydantic
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+    djangorestframework
+    dj-database-url
+    inflection
+    pyyaml
+    syrupy
+    uritemplate
+  ];
+
+  preCheck = ''
+    export DJANGO_SETTINGS_MODULE=tests.settings.django_test_settings
+  '';
+
+  meta = with lib; {
+    changelog = "https://github.com/surenkov/django-pydantic-field/releases/tag/${src.tag}";
+    description = "Django JSONField with Pydantic models as a Schema";
+    homepage = "https://github.com/surenkov/django-pydantic-field";
+    maintainers = with lib.maintainers; [ kiara ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 946865d79763..19e90659a3aa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3971,6 +3971,8 @@ self: super: with self; {
 
   django-pwa = callPackage ../development/python-modules/django-pwa { };
 
+  django-pydantic-field = callPackage ../development/python-modules/django-pydantic-field { };
+
   django-q2 = callPackage ../development/python-modules/django-q2 { };
 
   django-ranged-response = callPackage ../development/python-modules/django-ranged-response { };
