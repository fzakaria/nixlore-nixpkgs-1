From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] python311Packages.django-modeltranslation: migrate to pytest-cov-stub
Date: Tue, 06 Aug 2024 22:06:35 +0000
Message-ID: <332843.patch.3574f193d752@nixpkgs.nixlore.dev>
In-Reply-To: <332843@nixpkgs.nixlore.dev>
References: <332843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332843/commits/3574f193d7525ec192829b04b461f208162ddef4
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-modeltranslation/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/django-modeltranslation/default.nix b/pkgs/development/python-modules/django-modeltranslation/default.nix
index 9030115eb7a7..4ea9f3d2221d 100644
--- a/pkgs/development/python-modules/django-modeltranslation/default.nix
+++ b/pkgs/development/python-modules/django-modeltranslation/default.nix
@@ -6,6 +6,7 @@
   django,
   django-stubs,
   pytestCheckHook,
+  pytest-cov-stub,
   pytest-django,
   parameterized,
 }:
@@ -25,14 +26,6 @@ buildPythonPackage {
     hash = "sha256-wIvX9m3AGa6rLAWI56B7sEyj04g8cPIF37JWgVzbtig=";
   };
 
-  # Remove all references to pytest-cov
-  postPatch = ''
-    substituteInPlace pytest.ini \
-      --replace "--no-cov-on-fail" "" \
-      --replace "--cov-report=\"\"" "" \
-      --replace "--cov modeltranslation" ""
-  '';
-
   disabled = pythonOlder "3.6";
 
   propagatedBuildInputs = [ django ];
@@ -40,6 +33,7 @@ buildPythonPackage {
   nativeCheckInputs = [
     django-stubs
     pytestCheckHook
+    pytest-cov-stub
     pytest-django
     parameterized
   ];
