From: "Rodrigo Gryzinski" <contact@rogryza.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.django-registration: init at 3.4
Date: Sun, 18 Feb 2024 14:49:00 +0000
Message-ID: <289760.patch.c9ac7aafe433@nixpkgs.nixlore.dev>
In-Reply-To: <289760@nixpkgs.nixlore.dev>
References: <289760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289760/commits/c9ac7aafe433cb16e56e36d8e280bfd2aaf96ef1
X-GitHub-Login: RoGryza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-registration/default.nix           | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-registration/default.nix

diff --git a/pkgs/development/python-modules/django-registration/default.nix b/pkgs/development/python-modules/django-registration/default.nix
new file mode 100644
index 000000000000..2ad04bc554de
--- /dev/null
+++ b/pkgs/development/python-modules/django-registration/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildPythonPackage
+, confusable_homoglyphs
+, django
+, fetchFromGitHub
+, python
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "django-registration";
+  version = "3.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ubernostrum";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-iaJSJxQLAEq3sjc3DmYoTQ+hwTN64s4Idnd/+LiL5kk=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    confusable_homoglyphs
+    django
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    DJANGO_SETTINGS_MODULE=tests.settings ${python.interpreter} runtests.py
+    runHook postCheck
+  '';
+
+  meta = with lib; {
+    description = "An extensible user-registration app for Django. ";
+    homepage = "https://github.com/ubernostrum/django-registration/tree/trunk";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ rogryza ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3d7b59fd9cee..9ed3c40caa3e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3287,6 +3287,8 @@ self: super: with self; {
 
   django-redis = callPackage ../development/python-modules/django-redis { };
 
+  django-registration = callPackage ../development/python-modules/django-registration { };
+
   django-rest-auth = callPackage ../development/python-modules/django-rest-auth { };
 
   django-rest-polymorphic = callPackage ../development/python-modules/django-rest-polymorphic { };
