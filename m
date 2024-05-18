From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python311Packages.django-import-export: 3.3.8 -> 4.0.3
Date: Sat, 18 May 2024 12:58:35 +0000
Message-ID: <312650.patch.a4405f833498@nixpkgs.nixlore.dev>
In-Reply-To: <312650@nixpkgs.nixlore.dev>
References: <312650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312650/commits/a4405f833498ed995cc72761878525d7d7c9c30c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/django-import-export/django-import-export/blob/4.0.3/docs/changelog.rst
---
 .../python-modules/django-import-export/default.nix      | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-import-export/default.nix b/pkgs/development/python-modules/django-import-export/default.nix
index 50e60202dc97..92e5daf6fd29 100644
--- a/pkgs/development/python-modules/django-import-export/default.nix
+++ b/pkgs/development/python-modules/django-import-export/default.nix
@@ -8,12 +8,13 @@
 , python
 , pythonOlder
 , pytz
+, setuptools-scm
 , tablib
 }:
 
 buildPythonPackage rec {
   pname = "django-import-export";
-  version = "3.3.8";
+  version = "4.0.3";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -22,9 +23,13 @@ buildPythonPackage rec {
     owner = "django-import-export";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-9BsaYLAkd6UvQxMtwk+pI7HyOWNU4rUmingkyemRCz4=";
+    hash = "sha256-ItJx9yJSy88/OvkpjGDWGBOMk5YlSquicSWi0tbKeWE=";
   };
 
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
   propagatedBuildInputs = [
     diff-match-patch
     django
