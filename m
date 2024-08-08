From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-admin-sortable2: 2.2.1 -> 2.2.2
Date: Thu, 08 Aug 2024 15:30:56 +0000
Message-ID: <333248.patch.152b0f10beaa@nixpkgs.nixlore.dev>
In-Reply-To: <333248@nixpkgs.nixlore.dev>
References: <333248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333248/commits/152b0f10beaadce2e72b0b5c70f8f196825944e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-admin-sortable2/default.nix        | 30 +++++++++++--------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/django-admin-sortable2/default.nix b/pkgs/development/python-modules/django-admin-sortable2/default.nix
index 22ef40ac2f69..29d9e7b82689 100644
--- a/pkgs/development/python-modules/django-admin-sortable2/default.nix
+++ b/pkgs/development/python-modules/django-admin-sortable2/default.nix
@@ -1,36 +1,40 @@
 {
   lib,
   buildPythonPackage,
-  django_4,
-  fetchPypi,
   pythonOlder,
+  fetchFromGitHub,
+  setuptools,
+  django,
 }:
 
 buildPythonPackage rec {
   pname = "django-admin-sortable2";
-  version = "2.2.1";
-  format = "setuptools";
+  version = "2.2.2";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.9";
 
-  src = fetchPypi {
-    pname = "django_admin_sortable2";
-    inherit version;
-    hash = "sha256-MKlSf5P8YbeixZVNtX2EKJMeN/Riw7RssQEFPcX1F1E=";
+  src = fetchFromGitHub {
+    owner = "jrief";
+    repo = "django-admin-sortable2";
+    rev = "refs/tags/${version}";
+    hash = "sha256-BgydzSrbEMC6fE3W9TqjedBYtxMhK/bsYexNTXnJfUo=";
   };
 
-  propagatedBuildInputs = [ django_4 ];
+  build-system = [ setuptools ];
+
+  dependencies = [ django ];
 
   pythonImportsCheck = [ "adminsortable2" ];
 
   # Tests are very slow (end-to-end with playwright)
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "Generic drag-and-drop ordering for objects in the Django admin interface";
     homepage = "https://github.com/jrief/django-admin-sortable2";
     changelog = "https://github.com/jrief/django-admin-sortable2/blob/${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ sephi ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sephi ];
   };
 }
