From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.django-import-export: 3.3.8 -> 4.0.0
Date: Sat, 04 May 2024 11:25:34 +0000
Message-ID: <309023.patch.e79efcd14743@nixpkgs.nixlore.dev>
In-Reply-To: <309023@nixpkgs.nixlore.dev>
References: <309023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309023/commits/e79efcd147439a5b6fdd32d74554d597498571dc
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://django-import-export.readthedocs.io/en/latest/changelog.html
---
 .../python-modules/django-import-export/default.nix      | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-import-export/default.nix b/pkgs/development/python-modules/django-import-export/default.nix
index 50e60202dc97..a6dc79bc775e 100644
--- a/pkgs/development/python-modules/django-import-export/default.nix
+++ b/pkgs/development/python-modules/django-import-export/default.nix
@@ -9,11 +9,12 @@
 , pythonOlder
 , pytz
 , tablib
+, setuptools-scm
 }:
 
 buildPythonPackage rec {
   pname = "django-import-export";
-  version = "3.3.8";
+  version = "4.0.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -22,9 +23,13 @@ buildPythonPackage rec {
     owner = "django-import-export";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-9BsaYLAkd6UvQxMtwk+pI7HyOWNU4rUmingkyemRCz4=";
+    hash = "sha256-uUEmjBklXc5LtRzJJ5OItUycwwy4kP79kWOTtZBqhXA=";
   };
 
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
   propagatedBuildInputs = [
     diff-match-patch
     django
