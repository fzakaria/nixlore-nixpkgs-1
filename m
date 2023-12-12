From: =?utf-8?q?Erin=E2=80=84Yuki=E2=80=89Schlarb?= <erin-dev@ninetailed.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.django-otp: 1.1.3 -> 1.3.0
Date: Tue, 12 Dec 2023 03:21:05 +0000
Message-ID: <273703.patch.db8e49b0b2be@nixpkgs.nixlore.dev>
In-Reply-To: <273703@nixpkgs.nixlore.dev>
References: <273703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273703/commits/db8e49b0b2be0decda0b068b7ff50c6ad73fa4f4
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-otp/default.nix     | 23 +++++++++++--------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/django-otp/default.nix b/pkgs/development/python-modules/django-otp/default.nix
index 216b24e3c0c0..f19554985b64 100644
--- a/pkgs/development/python-modules/django-otp/default.nix
+++ b/pkgs/development/python-modules/django-otp/default.nix
@@ -1,6 +1,8 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, python
+, hatchling
 , django
 , freezegun
 , pythonOlder
@@ -9,20 +11,20 @@
 
 buildPythonPackage rec {
   pname = "django-otp";
-  version = "1.1.3";
-  format = "setuptools";
+  version = "1.3.0";
+  format = "pyproject";
   disabled = pythonOlder "3";
 
   src = fetchFromGitHub {
     owner = "django-otp";
     repo = "django-otp";
     rev = "v${version}";
-    hash = "sha256-Ac9p7q9yaUr3WTTGxCY16Yo/Z8i1RtnD2g0Aj2pqSXY=";
+    hash = "sha256-T9sAKAjH8ZbfxYzRKgTDoAlZ/+uLj2R/T/ZHXhtjjVk=";
   };
 
-  postPatch = ''
-    patchShebangs manage.py
-  '';
+  nativeBuildInputs = [
+    hatchling
+  ];
 
   propagatedBuildInputs = [
     django
@@ -30,19 +32,22 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    django
     freezegun
   ];
 
   checkPhase = ''
-    ./manage.py test django_otp
+    export PYTHONPATH="test:$PYTHONPATH"
+    export DJANGO_SETTINGS_MODULE="test_project.settings"
+    ${python.interpreter} -s -m django test django_otp
   '';
 
   pythonImportsCheck = [ "django_otp" ];
 
   meta = with lib; {
-    homepage = "https://github.com/jazzband/django-model-utils";
+    homepage = "https://github.com/django-otp/django-otp/";
     description = "Pluggable framework for adding two-factor authentication to Django using one-time passwords";
-    license = licenses.bsd2;
+    license = licenses.unlicense;
     maintainers = with maintainers; [ ];
   };
 }
