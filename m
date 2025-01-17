From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python313Packages.django-allauth: 0.61.1 -> 65.3.1
Date: Fri, 17 Jan 2025 23:41:53 +0000
Message-ID: <374674.patch.622e868b1263@nixpkgs.nixlore.dev>
In-Reply-To: <374674@nixpkgs.nixlore.dev>
References: <374674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374674/commits/622e868b1263d47e2c9519f240feb9354142dc61
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-allauth/default.nix | 44 +++++++++++++------
 1 file changed, 30 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/django-allauth/default.nix b/pkgs/development/python-modules/django-allauth/default.nix
index 0b5ce8d6154f..879b61069e5b 100644
--- a/pkgs/development/python-modules/django-allauth/default.nix
+++ b/pkgs/development/python-modules/django-allauth/default.nix
@@ -12,19 +12,22 @@
   gettext,
 
   # dependencies
+  asgiref,
   django,
+
+  # optional-dependencies
+  fido2,
   python3-openid,
+  python3-saml,
   requests,
   requests-oauthlib,
   pyjwt,
-
-  # optional-dependencies
-  python3-saml,
   qrcode,
 
   # tests
   pillow,
   pytestCheckHook,
+  pytest-asyncio,
   pytest-django,
 
   # passthru tests
@@ -33,36 +36,48 @@
 
 buildPythonPackage rec {
   pname = "django-allauth";
-  version = "0.61.1";
+  version = "65.3.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "pennersr";
     repo = "django-allauth";
     tag = version;
-    hash = "sha256-C9SYlL1yMnSb+Zpi2opvDw1stxAHuI9/XKHyvkM36Cg=";
+    hash = "sha256-IgadrtOQt3oY2U/+JWBs5v97aaWz5oinz5QUdGXBqO4=";
   };
 
   nativeBuildInputs = [
     gettext
+  ];
+
+  build-system = [
     setuptools
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
+    asgiref
     django
-    pyjwt
-    python3-openid
-    requests
-    requests-oauthlib
-  ] ++ pyjwt.optional-dependencies.crypto;
+  ];
 
-  preBuild = "${python.interpreter} -m django compilemessages";
+  preBuild = ''
+    ${python.interpreter} -m django compilemessages
+  '';
 
   optional-dependencies = {
+    mfa = [
+      fido2
+      qrcode
+    ];
+    openid = [ python3-openid ];
     saml = [ python3-saml ];
-    mfa = [ qrcode ];
+    socialaccount = [
+      requests
+      requests-oauthlib
+      pyjwt
+    ] ++ pyjwt.optional-dependencies.crypto;
+    steam = [ python3-openid ];
   };
 
   pythonImportsCheck = [ "allauth" ];
@@ -70,6 +85,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pillow
     pytestCheckHook
+    pytest-asyncio
     pytest-django
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
