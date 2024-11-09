From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/34] python3Packages.django-pydantic-field: init at 0.3.10
Date: Sat, 09 Nov 2024 20:02:14 +0000
Message-ID: <354836.patch.0c92bf4d7b2b@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/0c92bf4d7b2b9b1db9c8198a838138ebe6c83750
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-pydantic-field/default.nix         | 70 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-pydantic-field/default.nix

diff --git a/pkgs/development/python-modules/django-pydantic-field/default.nix b/pkgs/development/python-modules/django-pydantic-field/default.nix
new file mode 100644
index 000000000000..a096b2806683
--- /dev/null
+++ b/pkgs/development/python-modules/django-pydantic-field/default.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  django,
+  pydantic,
+  typing-extensions,
+  uritemplate,
+  inflection,
+  coreapi,
+  django-jsonform,
+  pytestCheckHook,
+  pytest-django,
+  dj-database-url,
+  djangorestframework,
+  pyyaml,
+  syrupy,
+}:
+
+buildPythonPackage rec {
+  pname = "django-pydantic-field";
+  version = "0.3.10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "surenkov";
+    repo = "django-pydantic-field";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-ctG/cDTRGFGYyG1LJ+bOAcyzftrg40r+vCiRzCVeKD8=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    django
+    pydantic
+    typing-extensions
+  ];
+
+  optional-dependencies = {
+    openapi = [
+      uritemplate
+      inflection
+    ];
+    coreapi = [ coreapi ];
+    jsonform = [ django-jsonform ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+    dj-database-url
+    djangorestframework
+    pyyaml
+    syrupy
+  ] ++ lib.flatten (lib.attrValues optional-dependencies);
+
+  pythonImportsCheck = [ "django_pydantic_field" ];
+
+  meta = {
+    changelog = "https://github.com/surenkov/django-pydantic-field/releases/tag/v${version}";
+    description = "Add webhooks to django using signals";
+    homepage = "https://github.com/surenkov/django-pydantic-field";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5ef534258f08..c1a3b7bf76d0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3591,6 +3591,8 @@ self: super: with self; {
 
   django-pwa = callPackage ../development/python-modules/django-pwa { };
 
+  django-pydantic-field = callPackage ../development/python-modules/django-pydantic-field { };
+
   django-q2 = callPackage ../development/python-modules/django-q2 { };
 
   django-scheduler = callPackage ../development/python-modules/django-scheduler { };
