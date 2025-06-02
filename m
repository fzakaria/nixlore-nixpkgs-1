From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/99] python313Packages.django-markup: migrate to pytest-cov-stub
Date: Mon, 02 Jun 2025 04:02:46 +0000
Message-ID: <413119.patch.e46124906dbb@nixpkgs.nixlore.dev>
In-Reply-To: <413119@nixpkgs.nixlore.dev>
References: <413119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413119/commits/e46124906dbb8a0f877789b8e620f512c0b72227
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-markup/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-markup/default.nix b/pkgs/development/python-modules/django-markup/default.nix
index e3b697a659c4..f5d5eeaaa93c 100644
--- a/pkgs/development/python-modules/django-markup/default.nix
+++ b/pkgs/development/python-modules/django-markup/default.nix
@@ -20,6 +20,7 @@
   textile,
 
   # tests
+  pytest-cov-stub,
   pytest-django,
   pytestCheckHook,
 }:
@@ -38,10 +39,6 @@ buildPythonPackage rec {
     hash = "sha256-dj5Z36W4Stly203SKWpR/DF+Wf7+ejbZnDCmHNRb3c0=";
   };
 
-  postPatch = ''
-    sed -i "/--cov/d" pyproject.toml
-  '';
-
   build-system = [ poetry-core ];
 
   dependencies = [ django ];
@@ -61,6 +58,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "django_markup" ];
 
   nativeCheckInputs = [
+    pytest-cov-stub
     pytest-django
     pytestCheckHook
   ] ++ optional-dependencies.all_filter_dependencies;
