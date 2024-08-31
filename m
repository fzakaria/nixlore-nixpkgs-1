From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.tenant-schemas-celery: move out of authentik
Date: Sat, 31 Aug 2024 13:53:07 +0000
Message-ID: <338629.patch.13da3f336893@nixpkgs.nixlore.dev>
In-Reply-To: <338629@nixpkgs.nixlore.dev>
References: <338629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338629/commits/13da3f3368935906924d710c78b69e2f437ed332
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/authentik/package.nix         | 19 -----------
 .../tenant-schemas-celery/default.nix         | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 36 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/development/python-modules/tenant-schemas-celery/default.nix

diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
index 7d4d1900eaff..3da9441576e7 100644
--- a/pkgs/by-name/au/authentik/package.nix
+++ b/pkgs/by-name/au/authentik/package.nix
@@ -153,25 +153,6 @@ let
         pythonImportsCheck = [ "rest_framework" ];
       };
 
-      tenant-schemas-celery = prev.buildPythonPackage rec {
-        pname = "tenant-schemas-celery";
-        version = "3.0.0";
-        src = fetchFromGitHub {
-          owner = "maciej-gol";
-          repo = pname;
-          rev = version;
-          hash = "sha256-3ZUXSAOBMtj72sk/VwPV24ysQK+E4l1HdwKa78xrDtg=";
-        };
-        format = "setuptools";
-        doCheck = false;
-
-        propagatedBuildInputs = with final; [
-          freezegun
-          more-itertools
-          psycopg2
-        ];
-      };
-
       scim2-filter-parser = prev.buildPythonPackage rec {
         pname = "scim2-filter-parser";
         version = "0.5.1";
diff --git a/pkgs/development/python-modules/tenant-schemas-celery/default.nix b/pkgs/development/python-modules/tenant-schemas-celery/default.nix
new file mode 100644
index 000000000000..3f85d86e7f7e
--- /dev/null
+++ b/pkgs/development/python-modules/tenant-schemas-celery/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  celery,
+}:
+
+buildPythonPackage rec {
+  pname = "tenant-schemas-celery";
+  version = "3.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "maciej-gol";
+    repo = "tenant-schemas-celery";
+    rev = "refs/tags/${version}";
+    hash = "sha256-3ZUXSAOBMtj72sk/VwPV24ysQK+E4l1HdwKa78xrDtg=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ celery ];
+
+  pythonImportsCheck = [ "tenant_schemas_celery" ];
+
+  meta = {
+    description = "Celery application implementation that allows celery tasks to cooperate with multi-tenancy provided by django-tenant-schemas and django-tenants packages";
+    homepage = "https://github.com/maciej-gol/tenant-schemas-celery";
+    changelog = "https://github.com/maciej-gol/tenant-schemas-celery/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jopejoe1 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 46ee0495ff1d..4fff4c82a240 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15490,6 +15490,8 @@ self: super: with self; {
 
   tenacity = callPackage ../development/python-modules/tenacity { };
 
+  tenant-schemas-celery = callPackage ../development/python-modules/tenant-schemas-celery { };
+
   tencentcloud-sdk-python = callPackage ../development/python-modules/tencentcloud-sdk-python { };
 
   tendo = callPackage ../development/python-modules/tendo { };
