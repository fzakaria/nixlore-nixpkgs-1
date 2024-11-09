From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/34] python3Packages.django-admin-data-views: init at 0.4.2
Date: Sat, 09 Nov 2024 20:02:11 +0000
Message-ID: <354836.patch.f9e7594b32d7@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/f9e7594b32d778c24efaa4471f1e103ef69e87e7
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-admin-data-views/default.nix       | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-admin-data-views/default.nix

diff --git a/pkgs/development/python-modules/django-admin-data-views/default.nix b/pkgs/development/python-modules/django-admin-data-views/default.nix
new file mode 100644
index 000000000000..edec3fe9c21a
--- /dev/null
+++ b/pkgs/development/python-modules/django-admin-data-views/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  django,
+  django-settings-holder,
+  pytestCheckHook,
+  pytest-django,
+  freezegun,
+  beautifulsoup4,
+}:
+
+buildPythonPackage rec {
+  pname = "django-admin-data-views";
+  version = "0.4.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "MrThearMan";
+    repo = "django-admin-data-views";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-+QfIibqN6+TnEDcnMwvEePi7BpX+g7JXmczdWxEjzzE=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    django
+    django-settings-holder
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+    freezegun
+    beautifulsoup4
+  ];
+
+  pythonImportsCheck = [ "admin_data_views" ];
+
+  meta = {
+    changelog = "https://github.com/MrThearMan/django-admin-data-views/releases/tag/v${version}";
+    description = "Add custom data views to django admin panel";
+    homepage = "https://github.com/MrThearMan/django-admin-data-views";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 81653faeeebb..22e03024d9f8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3371,6 +3371,8 @@ self: super: with self; {
 
   djangocms-alias = callPackage ../development/python-modules/djangocms-alias { };
 
+  django-admin-data-views = callPackage ../development/python-modules/django-admin-data-views { };
+
   django-admin-datta = callPackage ../development/python-modules/django-admin-datta { };
 
   django-admin-sortable2 = callPackage ../development/python-modules/django-admin-sortable2 { };
