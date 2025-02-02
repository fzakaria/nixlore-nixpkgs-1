From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python312Packages.django-i18nfield: fix 1.10.2 version bump
Date: Sun, 02 Feb 2025 01:31:10 +0000
Message-ID: <378701.patch.a8dc5506dcf4@nixpkgs.nixlore.dev>
In-Reply-To: <378701@nixpkgs.nixlore.dev>
References: <378701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378701/commits/a8dc5506dcf44703914c30a69bcd850e4e9082a9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-i18nfield/default.nix     | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-i18nfield/default.nix b/pkgs/development/python-modules/django-i18nfield/default.nix
index 9a4918ee168f..06b89d1101cf 100644
--- a/pkgs/development/python-modules/django-i18nfield/default.nix
+++ b/pkgs/development/python-modules/django-i18nfield/default.nix
@@ -3,6 +3,9 @@
   buildPythonPackage,
   fetchFromGitHub,
 
+  # build-system
+  setuptools,
+
   # tests
   djangorestframework,
   html5lib,
@@ -12,18 +15,20 @@
   pyyaml,
 }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "django-i18nfield";
   version = "1.10.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "raphaelm";
     repo = "django-i18nfield";
-    rev = "10488eb6c673be50e50387c76085a7c8d84e9157";
-    hash = "sha256-FF980LTw7RFuG9QgxA96yJsSczCNNMq9WsbacQqIReE=";
+    tag = version;
+    hash = "sha256-27PR2jLDXxRSgbJvRxDSBK4sTiqGAhP+XYg/fCg9AzM=";
   };
 
+  build-system = [ setuptools ];
+
   env.DJANGO_SETTINGS_MODULE = "tests.settings";
 
   nativeCheckInputs = [
