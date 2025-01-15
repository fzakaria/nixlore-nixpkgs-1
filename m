From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] python312Packages.django-currentuser: 0.6.1 -> 0.8.0
Date: Wed, 15 Jan 2025 21:17:16 +0000
Message-ID: <374142.patch.6e8cb737764c@nixpkgs.nixlore.dev>
In-Reply-To: <374142@nixpkgs.nixlore.dev>
References: <374142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374142/commits/6e8cb737764cdd46a6cf3a77b1cc049fb73e8217
X-GitHub-Login: HarisDotParis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zsoldosp/django-currentuser/compare/refs/tags/v0.6.1...v0.8.0

Changelog: https://github.com/zsoldosp/django-currentuser/#release-notes
---
 .../django-currentuser/default.nix            | 31 ++++++++++---------
 1 file changed, 17 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/django-currentuser/default.nix b/pkgs/development/python-modules/django-currentuser/default.nix
index 4bbbe4fdb955..d8fa83aaa89b 100644
--- a/pkgs/development/python-modules/django-currentuser/default.nix
+++ b/pkgs/development/python-modules/django-currentuser/default.nix
@@ -1,33 +1,36 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
-  python,
-  pythonOlder,
   django,
+  fetchFromGitHub,
   hatchling,
   pyhamcrest,
+  python,
+  pythonOlder,
+  setuptools,
+  setuptools-scm,
 }:
-let
-  version = "0.6.1";
-in
-buildPythonPackage {
+
+buildPythonPackage rec {
   pname = "django-currentuser";
-  inherit version;
+  version = "0.8.0";
   pyproject = true;
 
+  disabled = pythonOlder "3.8";
+
   src = fetchFromGitHub {
     owner = "zsoldosp";
     repo = "django-currentuser";
-    rev = "v${version}";
-    hash = "sha256-sxt4ZMkaFANINd1faIA5pqP8UoDMXElM3unsxcJU/ag=";
+    tag = "v${version}";
+    hash = "sha256-buWYVl/nGxzoaDgA6Ds2R/AhGTYpi9JxxO0ER8Vuly4=";
   };
 
-  disabled = pythonOlder "3.8";
-
-  nativeBuildInputs = [ hatchling ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
-  propagatedBuildInputs = [ django ];
+  dependencies = [ django ];
 
   nativeCheckInputs = [ pyhamcrest ];
 
