From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/34] python3Packages.django-jsonform: init at 2.23.1
Date: Sat, 09 Nov 2024 20:02:15 +0000
Message-ID: <354836.patch.316955a62654@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/316955a626548f11b167c26b28e792eefa9404c4
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-jsonform/default.nix               | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-jsonform/default.nix

diff --git a/pkgs/development/python-modules/django-jsonform/default.nix b/pkgs/development/python-modules/django-jsonform/default.nix
new file mode 100644
index 000000000000..f1cfb1c76b73
--- /dev/null
+++ b/pkgs/development/python-modules/django-jsonform/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  django,
+  pytestCheckHook,
+  pytest-django,
+  psycopg2,
+}:
+
+buildPythonPackage rec {
+  pname = "django-jsonform";
+  version = "2.23.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bhch";
+    repo = "django-jsonform";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-QWs9/i1sWvfXTFxvsI4LmTLNcOmzb6OA20HL9gH2qUs=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    django
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+    psycopg2
+  ];
+
+  preCheck = ''
+    export DJANGO_SETTINGS_MODULE="tests.django_settings"
+  '';
+
+  pythonImportsCheck = [ "django_jsonform" ];
+
+  meta = {
+    changelog = "https://github.com/bhch/django-jsonform/releases/tag/v${version}";
+    description = "User-friendly JSON editing form for Django admin.";
+    homepage = "https://github.com/bhch/django-jsonform";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c1a3b7bf76d0..059c08488685 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3517,6 +3517,8 @@ self: super: with self; {
 
   django-jquery-js = callPackage ../development/python-modules/django-jquery-js { };
 
+  django-jsonform = callPackage ../development/python-modules/django-jsonform { };
+
   django-json-widget = callPackage ../development/python-modules/django-json-widget { };
 
   django-js-asset = callPackage ../development/python-modules/django-js-asset { };
