From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/34] python3Packages.django-huey-monitor: init at 0.9.0
Date: Sat, 09 Nov 2024 20:02:38 +0000
Message-ID: <354836.patch.58b254d97f02@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/58b254d97f029d9dcd1f946414542c6504d75687
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-huey-monitor/default.nix           | 77 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-huey-monitor/default.nix

diff --git a/pkgs/development/python-modules/django-huey-monitor/default.nix b/pkgs/development/python-modules/django-huey-monitor/default.nix
new file mode 100644
index 000000000000..492c89d55077
--- /dev/null
+++ b/pkgs/development/python-modules/django-huey-monitor/default.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools-scm,
+  django,
+  huey,
+  bx-django-utils,
+  bx-py-utils,
+  pytestCheckHook,
+  pytest-django,
+  model-bakery,
+  packaging,
+  typeguard,
+  colorlog,
+  manage-django-project,
+  bash,
+}:
+
+buildPythonPackage rec {
+  pname = "django-huey-monitor";
+  version = "0.9.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "boxine";
+    repo = "django-huey-monitor";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-U5Nm5YdrxmVBovYCLCEim5x8C4VuE+/J+5M5JT6upc0=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "/bin/bash" "${lib.getExe bash}"
+  '';
+
+  build-system = [
+    setuptools-scm
+  ];
+
+  dependencies = [
+    django
+    bx-django-utils
+    bx-py-utils
+    huey
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+    model-bakery
+    packaging
+    typeguard
+    colorlog
+    manage-django-project
+  ];
+
+  preCheck = ''
+    export DJANGO_SETTINGS_MODULE="huey_monitor_project.settings.tests"
+  '';
+
+  disabledTests = [
+    # Look for scripts and binaries in an incompatible way
+    "test_code_style"
+    "test_manage"
+    "test_version"
+  ];
+
+  pythonImportsCheck = [ "huey_monitor" ];
+
+  meta = {
+    description = "Django based tool for monitoring huey task queue";
+    homepage = "https://github.com/boxine/django-huey-monitor";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ac961d5013d9..0279fd52b631 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3525,6 +3525,8 @@ self: super: with self; {
 
   django-huey = callPackage ../development/python-modules/django-huey { };
 
+  django-huey-monitor = callPackage ../development/python-modules/django-huey-monitor { };
+
   django-i18nfield = callPackage ../development/python-modules/django-i18nfield { };
 
   django-import-export = callPackage ../development/python-modules/django-import-export { };
