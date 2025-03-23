From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.django-picklefield: refactor
Date: Sun, 23 Mar 2025 18:48:50 +0000
Message-ID: <392476.patch.6919ff6fc79f@nixpkgs.nixlore.dev>
In-Reply-To: <392476@nixpkgs.nixlore.dev>
References: <392476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392476/commits/6919ff6fc79fe15af3fcefd4e7d987f5c757f903
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-picklefield/default.nix              | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/django-picklefield/default.nix b/pkgs/development/python-modules/django-picklefield/default.nix
index c6831b1e86a1..88c7b42bd458 100644
--- a/pkgs/development/python-modules/django-picklefield/default.nix
+++ b/pkgs/development/python-modules/django-picklefield/default.nix
@@ -4,22 +4,24 @@
   fetchFromGitHub,
   django,
   python,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "django-picklefield";
   version = "3.3.0";
-  format = "setuptools";
+  pyproject = true;
 
-  # The PyPi source doesn't contain tests
   src = fetchFromGitHub {
     owner = "gintas";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-/H6spsf2fmJdg5RphD8a4YADggr+5d+twuLoFMfyEac=";
+    repo = "django-picklefield";
+    tag = "v${version}";
+    hash = "sha256-/H6spsf2fmJdg5RphD8a4YADggr+5d+twuLoFMfyEac=";
   };
 
-  propagatedBuildInputs = [ django ];
+  build-system = [ setuptools ];
+
+  dependencies = [ django ];
 
   checkPhase = ''
     runHook preCheck
@@ -27,9 +29,12 @@ buildPythonPackage rec {
     runHook postCheck
   '';
 
+  pythonImportsCheck = [ "picklefield" ];
+
   meta = with lib; {
     description = "Pickled object field for Django";
     homepage = "https://github.com/gintas/django-picklefield";
+    changelog = "https://github.com/gintas/django-picklefield/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = [ ];
   };
