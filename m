From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python313Packages.django-allauth: 65.7.0 -> 65.10.0
Date: Sun, 13 Jul 2025 12:10:54 +0000
Message-ID: <424816.patch.3a8f3bcef8d7@nixpkgs.nixlore.dev>
In-Reply-To: <424816@nixpkgs.nixlore.dev>
References: <424816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424816/commits/3a8f3bcef8d71bdf6dcfe98a1a74435c8c695147
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-allauth/default.nix   | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-allauth/default.nix b/pkgs/development/python-modules/django-allauth/default.nix
index 0938fa8a70a2..3b574ba1cab7 100644
--- a/pkgs/development/python-modules/django-allauth/default.nix
+++ b/pkgs/development/python-modules/django-allauth/default.nix
@@ -7,6 +7,7 @@
 
   # build-system
   setuptools,
+  setuptools-scm,
 
   # build-time dependencies
   gettext,
@@ -17,6 +18,7 @@
 
   # optional-dependencies
   fido2,
+  oauthlib,
   python3-openid,
   python3-saml,
   requests,
@@ -40,7 +42,7 @@
 
 buildPythonPackage rec {
   pname = "django-allauth";
-  version = "65.7.0";
+  version = "65.10.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -49,12 +51,15 @@ buildPythonPackage rec {
     owner = "pennersr";
     repo = "django-allauth";
     tag = version;
-    hash = "sha256-1HmEJ5E4Vp/CoyzUegqQXpzKUuz3dLx2EEv7dk8fq8w=";
+    hash = "sha256-pwWrdWk3bARM4dKbEnUWXuyjw/rTcOjk3YXowDa+Hm8=";
   };
 
   nativeBuildInputs = [ gettext ];
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   dependencies = [
     asgiref
@@ -66,6 +71,10 @@ buildPythonPackage rec {
   '';
 
   optional-dependencies = {
+    idp-oidc = [
+      oauthlib
+      pyjwt
+    ] ++ pyjwt.optional-dependencies.crypto;
     mfa = [
       fido2
       qrcode
@@ -74,7 +83,7 @@ buildPythonPackage rec {
     saml = [ python3-saml ];
     socialaccount = [
       requests
-      requests-oauthlib
+      oauthlib
       pyjwt
     ] ++ pyjwt.optional-dependencies.crypto;
     steam = [ python3-openid ];
