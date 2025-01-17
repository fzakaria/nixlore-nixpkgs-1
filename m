From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python313Packages.dj-rest-auth: 6.0.0 -> 7.0.1
Date: Fri, 17 Jan 2025 23:41:58 +0000
Message-ID: <374674.patch.f24b0fe95f1a@nixpkgs.nixlore.dev>
In-Reply-To: <374674@nixpkgs.nixlore.dev>
References: <374674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374674/commits/f24b0fe95f1a30c26122bacea199afd9f2e22743
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dj-rest-auth/default.nix         | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/dj-rest-auth/default.nix b/pkgs/development/python-modules/dj-rest-auth/default.nix
index ecb6e3575ca9..de4caf5f86b1 100644
--- a/pkgs/development/python-modules/dj-rest-auth/default.nix
+++ b/pkgs/development/python-modules/dj-rest-auth/default.nix
@@ -7,7 +7,6 @@
   djangorestframework-simplejwt,
   fetchFromGitHub,
   python,
-  pythonOlder,
   responses,
   setuptools,
   unittest-xml-reporting,
@@ -15,23 +14,19 @@
 
 buildPythonPackage rec {
   pname = "dj-rest-auth";
-  version = "6.0.0";
+  version = "7.0.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "iMerica";
     repo = "dj-rest-auth";
     tag = version;
-    hash = "sha256-fNy1uN3oH54Wd9+EqYpiV0ot1MbSSC7TZoAARQeR81s=";
+    hash = "sha256-bus7Sf5H4PA5YFrkX7hbALOq04koDz3KTO42hHFJPhw=";
   };
 
   postPatch = ''
     substituteInPlace setup.py \
       --replace-fail "==" ">="
-    substituteInPlace dj_rest_auth/tests/test_api.py \
-      --replace-fail "assertEquals" "assertEqual"
   '';
 
   build-system = [ setuptools ];
@@ -40,7 +35,9 @@ buildPythonPackage rec {
 
   dependencies = [ djangorestframework ];
 
-  optional-dependencies.with_social = [ django-allauth ];
+  optional-dependencies.with_social = [
+    django-allauth
+  ] ++ django-allauth.optional-dependencies.socialaccount;
 
   nativeCheckInputs = [
     djangorestframework-simplejwt
