From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.djangocms-text: init at 1.1.1
Date: Fri, 11 Dec 2026 15:09:03 +0000
Message-ID: <600849.patch.2e5b9e220539@nixpkgs.nixlore.dev>
In-Reply-To: <600849@nixpkgs.nixlore.dev>
References: <600849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600849/commits/2e5b9e220539a16a9124da8efc4e6ac81cc0cc4d
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode with SubQ Savant 1.4
---
 .../python-modules/djangocms-text/default.nix | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/djangocms-text/default.nix

diff --git a/pkgs/development/python-modules/djangocms-text/default.nix b/pkgs/development/python-modules/djangocms-text/default.nix
new file mode 100644
index 000000000000..961924ffad8b
--- /dev/null
+++ b/pkgs/development/python-modules/djangocms-text/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  django-cms,
+  lxml,
+  nh3,
+  packaging,
+  pillow,
+}:
+
+buildPythonPackage rec {
+  pname = "djangocms-text";
+  version = "1.1.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "djangocms_text";
+    hash = "sha256-OcwFhvtRuTFG8BETdBYgB/uSJpeyq35Ypzo1r6A8+kk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    django-cms
+    lxml
+    nh3
+    packaging
+    pillow
+  ];
+
+  # Upstream tests require JS/playwright tooling
+  doCheck = false;
+
+  pythonImportsCheck = [ "djangocms_text" ];
+
+  meta = {
+    description = "Rich Text Plugin for django CMS";
+    homepage = "https://github.com/django-cms/djangocms-text";
+    changelog = "https://github.com/django-cms/djangocms-text/releases/tag/${version}";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b0efae879445..dfd1fc494c07 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5086,6 +5086,8 @@ self: super: with self; {
 
   djangocms-alias = callPackage ../development/python-modules/djangocms-alias { };
 
+  djangocms-text = callPackage ../development/python-modules/djangocms-text { };
+
   djangocms-text-ckeditor = callPackage ../development/python-modules/djangocms-text-ckeditor { };
 
   djangoql = callPackage ../development/python-modules/djangoql { };
