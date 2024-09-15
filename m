From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-ckeditor: 6.7 -> 6.7.1
Date: Sun, 15 Sep 2024 08:31:03 +0000
Message-ID: <342014.patch.80a82c882007@nixpkgs.nixlore.dev>
In-Reply-To: <342014@nixpkgs.nixlore.dev>
References: <342014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342014/commits/80a82c882007fce8710cdc5b6faa53f18583623e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/django-ckeditor/django-ckeditor/compare/refs/tags/6.7...6.7.1

Changelog: https://github.com/django-ckeditor/django-ckeditor/blob/6.7.1/CHANGELOG.rst
---
 .../python-modules/django-ckeditor/default.nix       | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/django-ckeditor/default.nix b/pkgs/development/python-modules/django-ckeditor/default.nix
index 4b7a5ee3303b..1396b45d6024 100644
--- a/pkgs/development/python-modules/django-ckeditor/default.nix
+++ b/pkgs/development/python-modules/django-ckeditor/default.nix
@@ -14,21 +14,21 @@
 
 buildPythonPackage rec {
   pname = "django-ckeditor";
-  version = "6.7";
-  format = "pyproject";
+  version = "6.7.1";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "django-ckeditor";
-    repo = pname;
+    repo = "django-ckeditor";
     rev = "refs/tags/${version}";
-    hash = "sha256-mZQ5s3YbumYmT0zRWPFIvzt2TbtDLvVcJjZVAwn31E8=";
+    hash = "sha256-tPwWXQAKoHPpZDZ+fnEoOA29at6gUXBw6CcPdireTr8=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     django
     django-js-asset
     pillow
