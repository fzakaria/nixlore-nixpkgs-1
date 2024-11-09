From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/34] python3Packages.django-rich: init at 1.13.0
Date: Sat, 09 Nov 2024 20:02:28 +0000
Message-ID: <354836.patch.8dfad02fa7b8@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/8dfad02fa7b8a397994656491aaad3f35294f887
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-rich/default.nix    | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-rich/default.nix

diff --git a/pkgs/development/python-modules/django-rich/default.nix b/pkgs/development/python-modules/django-rich/default.nix
new file mode 100644
index 000000000000..d52e629fa32d
--- /dev/null
+++ b/pkgs/development/python-modules/django-rich/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  django,
+  rich,
+  pytestCheckHook,
+  pytest-django,
+}:
+
+buildPythonPackage rec {
+  pname = "django-rich";
+  version = "1.13.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "adamchainz";
+    repo = "django-rich";
+    rev = "refs/tags/${version}";
+    hash = "sha256-2Pf40+SxjaG9h4clrscnGOmyXoJLJGWM02iw1SdaQpE=";
+  };
+
+  postPatch = ''
+    # Disable coverage testing
+    echo "" > tests/testapp/__init__.py
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    django
+    rich
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+  ];
+
+  pythonImportsCheck = [ "django_rich" ];
+
+  meta = {
+    changelog = "https://github.com/adamchainz/django-rich/blob/${version}/CHANGELOG.rst";
+    description = "Extensions for using Rich with Django";
+    homepage = "https://github.com/adamchainz/django-rich";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 973ffd6e66f8..fcac85825370 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3663,6 +3663,8 @@ self: super: with self; {
 
   django-reversion = callPackage ../development/python-modules/django-reversion { };
 
+  django-rich = callPackage ../development/python-modules/django-rich { };
+
   djangosaml2 = callPackage ../development/python-modules/djangosaml2 { };
 
   django-sekizai = callPackage ../development/python-modules/django-sekizai { };
