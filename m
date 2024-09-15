From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-allauth: 0.61.1 -> 64.2.1
Date: Sun, 15 Sep 2024 08:22:57 +0000
Message-ID: <342009.patch.9abdfad05ead@nixpkgs.nixlore.dev>
In-Reply-To: <342009@nixpkgs.nixlore.dev>
References: <342009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342009/commits/9abdfad05eadd6a3b6376488a950606a1dae7434
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pennersr/django-allauth/compare/refs/tags/0.61.1...64.2.1

Changelog: https://github.com/pennersr/django-allauth/blob/64.2.1/ChangeLog.rst
---
 .../python-modules/django-allauth/default.nix | 76 +++++++++----------
 1 file changed, 34 insertions(+), 42 deletions(-)

diff --git a/pkgs/development/python-modules/django-allauth/default.nix b/pkgs/development/python-modules/django-allauth/default.nix
index fb7eb5ffac84..bd24edb69c03 100644
--- a/pkgs/development/python-modules/django-allauth/default.nix
+++ b/pkgs/development/python-modules/django-allauth/default.nix
@@ -1,78 +1,70 @@
 {
   lib,
   buildPythonPackage,
+  dj-rest-auth,
+  django,
   fetchFromGitHub,
-  pythonOlder,
-  python,
-
-  # build-system
-  setuptools,
-
-  # build-time dependencies
   gettext,
-
-  # dependencies
-  django,
-  python3-openid,
-  requests,
-  requests-oauthlib,
+  pillow,
   pyjwt,
-
-  # optional-dependencies
+  pytest-django,
+  pytestCheckHook,
+  python,
+  fido2,
+  python3-openid,
   python3-saml,
+  pythonOlder,
   qrcode,
-
-  # tests
-  pillow,
-  pytestCheckHook,
-  pytest-django,
-
-  # passthru tests
-  dj-rest-auth,
+  requests-oauthlib,
+  requests,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "django-allauth";
-  version = "0.61.1";
+  version = "64.2.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "pennersr";
     repo = "django-allauth";
     rev = "refs/tags/${version}";
-    hash = "sha256-C9SYlL1yMnSb+Zpi2opvDw1stxAHuI9/XKHyvkM36Cg=";
+    hash = "sha256-JKjM+zqrXidxpbi+fo6wbvdXlw2oDYH51EsvQ5yp3R8=";
   };
 
-  nativeBuildInputs = [
-    gettext
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
-    django
-    pyjwt
-    python3-openid
-    requests
-    requests-oauthlib
-  ] ++ pyjwt.optional-dependencies.crypto;
+  nativeBuildInputs = [ gettext ];
 
-  preBuild = "${python.interpreter} -m django compilemessages";
+  dependencies = [ django ];
 
   passthru.optional-dependencies = {
     saml = [ python3-saml ];
-    mfa = [ qrcode ];
+    mfa = [
+      fido2
+      qrcode
+    ];
+    openid = [ python3-openid ];
+    steam = [ python3-openid ];
+    socialaccount = [
+      requests-oauthlib
+      requests
+      pyjwt
+    ] ++ pyjwt.optional-dependencies.crypto;
   };
 
-  pythonImportsCheck = [ "allauth" ];
-
   nativeCheckInputs = [
     pillow
     pytestCheckHook
     pytest-django
   ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
 
+  preBuild = "${python.interpreter} -m django compilemessages";
+
+  pythonImportsCheck = [ "allauth" ];
+
   disabledTests = [
     # Tests require network access
     "test_login"
@@ -83,10 +75,10 @@ buildPythonPackage rec {
   };
 
   meta = with lib; {
-    changelog = "https://github.com/pennersr/django-allauth/blob/${version}/ChangeLog.rst";
     description = "Integrated set of Django applications addressing authentication, registration, account management as well as 3rd party (social) account authentication";
     downloadPage = "https://github.com/pennersr/django-allauth";
     homepage = "https://www.intenct.nl/projects/django-allauth";
+    changelog = "https://github.com/pennersr/django-allauth/blob/${version}/ChangeLog.rst";
     license = licenses.mit;
     maintainers = with maintainers; [ derdennisop ];
   };
