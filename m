From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/34] python3Packages.django-override-storage: init at 0.3.2
Date: Sat, 09 Nov 2024 20:02:36 +0000
Message-ID: <354836.patch.cd27bb86abb8@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/cd27bb86abb82dc771da9ba8d15c73261607e083
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-override-storage/default.nix       | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-override-storage/default.nix

diff --git a/pkgs/development/python-modules/django-override-storage/default.nix b/pkgs/development/python-modules/django-override-storage/default.nix
new file mode 100644
index 000000000000..ed7c95ccc14a
--- /dev/null
+++ b/pkgs/development/python-modules/django-override-storage/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  django,
+  pytestCheckHook,
+  pytest-django,
+}:
+
+buildPythonPackage rec {
+  pname = "django-override-storage";
+  version = "0.3.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "danifus";
+    repo = "django-override-storage";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-hc9Y6jj6AWTOY4R6KTLeWbl3o/lFgAZotzRUBrn6rv8=";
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
+  ];
+
+  preCheck = ''
+    export DJANGO_SETTINGS_MODULE="tests.test_settings"
+  '';
+
+  pytestFlagsArray = [ "tests/test.py" ];
+
+  pythonImportsCheck = [ "override_storage" ];
+
+  meta = {
+    description = "Django test helpers to manage file storage side effects";
+    homepage = "https://github.com/danifus/django-override-storage";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eb6bf7a1c479..eb6244c8b42e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3585,6 +3585,8 @@ self: super: with self; {
 
   django-otp-webauthn = callPackage ../development/python-modules/django-otp-webauthn { };
 
+  django-override-storage = callPackage ../development/python-modules/django-override-storage { };
+
   django-paintstore = callPackage ../development/python-modules/django-paintstore { };
 
   django-parler = callPackage ../development/python-modules/django-parler { };
