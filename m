From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.django-tenants: move out of authentik
Date: Sat, 31 Aug 2024 13:53:03 +0000
Message-ID: <338629.patch.43f2c1089355@nixpkgs.nixlore.dev>
In-Reply-To: <338629@nixpkgs.nixlore.dev>
References: <338629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338629/commits/43f2c10893557733ebcc83dc4f070495541c4775
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/authentik/package.nix         | 29 +++++---------
 .../python-modules/django-tenants/default.nix | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 49 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/development/python-modules/django-tenants/default.nix

diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
index 2059f4a414d2..47cf9d09be49 100644
--- a/pkgs/by-name/au/authentik/package.nix
+++ b/pkgs/by-name/au/authentik/package.nix
@@ -110,25 +110,6 @@ let
   python = python312.override {
     self = python;
     packageOverrides = final: prev: {
-      django-tenants = prev.buildPythonPackage rec {
-        pname = "django-tenants";
-        version = "unstable-2024-01-11";
-        src = fetchFromGitHub {
-          owner = "rissson";
-          repo = pname;
-          rev = "a7f37c53f62f355a00142473ff1e3451bb794eca";
-          hash = "sha256-YBT0kcCfETXZe0j7/f1YipNIuRrcppRVh1ecFS3cvNo=";
-        };
-        format = "setuptools";
-        doCheck = false; # Tests require postgres
-
-        propagatedBuildInputs = with final; [
-          django
-          psycopg
-          gunicorn
-        ];
-      };
-
       django-cte = prev.buildPythonPackage rec {
         pname = "django-cte";
         version = "1.3.3";
@@ -178,7 +159,15 @@ let
         ];
         pyproject = true;
       };
-
+      django-tenants = prev.django-tenants.overrideAttrs {
+        version = "3.6.1-unstable-2024-01-11";
+        src = fetchFromGitHub {
+          owner = "rissson";
+          repo = "django-tenants";
+          rev = "a7f37c53f62f355a00142473ff1e3451bb794eca";
+          hash = "sha256-YBT0kcCfETXZe0j7/f1YipNIuRrcppRVh1ecFS3cvNo=";
+        };
+      };
       # Use 3.14.0 until https://github.com/encode/django-rest-framework/issues/9358 is fixed.
       # Otherwise applying blueprints/default/default-brand.yaml fails with:
       #   authentik.flows.models.RelatedObjectDoesNotExist: FlowStageBinding has no target.
diff --git a/pkgs/development/python-modules/django-tenants/default.nix b/pkgs/development/python-modules/django-tenants/default.nix
new file mode 100644
index 000000000000..f759a1458205
--- /dev/null
+++ b/pkgs/development/python-modules/django-tenants/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  django,
+  psycopg,
+}:
+
+buildPythonPackage rec {
+  pname = "django-tenants";
+  version = "3.7.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "django-tenants";
+    repo = "django-tenants";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-QdEONKVFW/DWBjXWRTG+ahvirw9BP8M6PztUMZGZ33Q=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    django
+    psycopg
+  ];
+
+  pythonImportsCheck = [ "django_tenants" ];
+
+  meta = {
+    description = "Django tenants using PostgreSQL Schemas";
+    homepage = "https://github.com/django-tenants/django-tenants";
+    changelog = "https://github.com/django-tenants/django-tenants/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jopejoe1 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4332f6d5adcc..a9c6f5f24ccb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3503,6 +3503,8 @@ self: super: with self; {
 
   django-tastypie = callPackage ../development/python-modules/django-tastypie { };
 
+  django-tenants = callPackage ../development/python-modules/django-tenants { };
+
   django-timezone-field = callPackage ../development/python-modules/django-timezone-field { };
 
   django-treebeard = callPackage ../development/python-modules/django-treebeard { };
