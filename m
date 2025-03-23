From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-soft-delete: 1.0.16 -> 1.0.18
Date: Sun, 23 Mar 2025 20:28:40 +0000
Message-ID: <392505.patch.aa205ace0f35@nixpkgs.nixlore.dev>
In-Reply-To: <392505@nixpkgs.nixlore.dev>
References: <392505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392505/commits/aa205ace0f357d191beefd533fcd05d499cc126e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-soft-delete/default.nix               | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/django-soft-delete/default.nix b/pkgs/development/python-modules/django-soft-delete/default.nix
index ee3bd1b35746..23124ff3f324 100644
--- a/pkgs/development/python-modules/django-soft-delete/default.nix
+++ b/pkgs/development/python-modules/django-soft-delete/default.nix
@@ -3,29 +3,33 @@
   buildPythonPackage,
   fetchPypi,
   django,
-  setuptools,
+  hatchling,
 }:
 
 buildPythonPackage rec {
   pname = "django-soft-delete";
-  version = "1.0.16";
+  version = "1.0.18";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-zEA5jM2GnHWm1rp/Um4WxK/isMCBHCE6MY2Wu0xYp4c=";
+    pname = "django_soft_delete";
+    inherit version;
+    hash = "sha256-0vnbRJpPAI6XhvgvpLr75AdfegsyhIRHNQB+mIsqTfY=";
   };
 
-  dependencies = [ django ];
+  build-system = [ hatchling ];
 
-  build-system = [ setuptools ];
+  dependencies = [ django ];
 
   # No tests
   doCheck = false;
 
+  pythonImportsCheck = [ "django_softdelete" ];
+
   meta = {
     description = "Soft delete models, managers, queryset for Django";
     homepage = "https://github.com/san4ezy/django_softdelete";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
 }
