From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.drf-flex-fields: init at 1.0.2
Date: Wed, 28 May 2025 16:01:09 +0000
Message-ID: <411784.patch.d5b6a16d74c9@nixpkgs.nixlore.dev>
In-Reply-To: <411784@nixpkgs.nixlore.dev>
References: <411784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411784/commits/d5b6a16d74c9d2c940ee00958a85a469898f5cc8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../drf-flex-fields/default.nix               | 64 +++++++++++++++++++
 .../drf-flex-fields/django4-compat.patch      | 17 +++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 83 insertions(+)
 create mode 100644 pkgs/development/python-modules/drf-flex-fields/default.nix
 create mode 100644 pkgs/development/python-modules/drf-flex-fields/django4-compat.patch

diff --git a/pkgs/development/python-modules/drf-flex-fields/default.nix b/pkgs/development/python-modules/drf-flex-fields/default.nix
new file mode 100644
index 000000000000..5309cd811908
--- /dev/null
+++ b/pkgs/development/python-modules/drf-flex-fields/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  appdirs,
+  asgiref,
+  attrs,
+  black,
+  click,
+  django,
+  djangorestframework,
+  entrypoints,
+  flake8,
+  mccabe,
+  mypy,
+  mypy-extensions,
+  pycodestyle,
+  pyflakes,
+  pytz,
+  sqlparse,
+  toml,
+  typing-extensions,
+
+  # tests
+  pytestCheckHook,
+  pytest-django,
+}:
+
+buildPythonPackage rec {
+  pname = "drf-flex-fields";
+  version = "1.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rsinger86";
+    repo = "drf-flex-fields";
+    tag = version;
+    hash = "sha256-+9ToxCEIDpsA+BK8Uk0VueVjoId41/S93+a716EGvCU=";
+  };
+
+  patches = [ ./django4-compat.patch ];
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    django
+    djangorestframework
+    pytestCheckHook
+    pytest-django
+  ];
+
+  preCheck = ''
+    export DJANGO_SETTINGS_MODULE=tests.settings
+  '';
+
+  meta = {
+    changelog = "https://github.com/rsinger86/drf-flex-fields/releases/tag/${src.tag}";
+    description = "Dynamically set fields and expand nested resources in Django REST Framework serializers";
+    homepage = "https://github.com/rsinger86/drf-flex-fields";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/development/python-modules/drf-flex-fields/django4-compat.patch b/pkgs/development/python-modules/drf-flex-fields/django4-compat.patch
new file mode 100644
index 000000000000..2ed8fec43443
--- /dev/null
+++ b/pkgs/development/python-modules/drf-flex-fields/django4-compat.patch
@@ -0,0 +1,17 @@
+diff --git a/tests/urls.py b/tests/urls.py
+index 998b0aa..62996c0 100644
+--- a/tests/urls.py
++++ b/tests/urls.py
+@@ -1,4 +1,5 @@
+-from django.conf.urls import url, include
++from django.conf.urls import include
++from django.urls import re_path
+ from rest_framework import routers
+ from tests.testapp.views import PetViewSet, TaggedItemViewSet
+ 
+@@ -7,4 +8,4 @@ router = routers.DefaultRouter()
+ router.register(r"pets", PetViewSet, basename="pet")
+ router.register(r"tagged-items", TaggedItemViewSet, basename="tagged-item")
+ 
+-urlpatterns = [url(r"^", include(router.urls))]
++urlpatterns = [re_path(r"^", include(router.urls))]
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fbd80431a5b1..4e9257619529 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4201,6 +4201,8 @@ self: super: with self; {
 
   drf-extra-fields = callPackage ../development/python-modules/drf-extra-fields { };
 
+  drf-flex-fields = callPackage ../development/python-modules/drf-flex-fields { };
+
   drf-jwt = callPackage ../development/python-modules/drf-jwt { };
 
   drf-nested-routers = callPackage ../development/python-modules/drf-nested-routers { };
