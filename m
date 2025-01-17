From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python313Packages.django-mailman3: add optional django-allauth dependencies
Date: Fri, 17 Jan 2025 23:41:55 +0000
Message-ID: <374674.patch.934b9c21ce85@nixpkgs.nixlore.dev>
In-Reply-To: <374674@nixpkgs.nixlore.dev>
References: <374674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374674/commits/934b9c21ce856a21f6f52d0151e7afa88495a09b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-mailman3/default.nix    | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/django-mailman3/default.nix b/pkgs/development/python-modules/django-mailman3/default.nix
index 9a10d0bcf355..41daa67cecd6 100644
--- a/pkgs/development/python-modules/django-mailman3/default.nix
+++ b/pkgs/development/python-modules/django-mailman3/default.nix
@@ -34,12 +34,15 @@ buildPythonPackage rec {
 
   build-system = [ pdm-backend ];
 
-  dependencies = [
-    django-allauth
-    django-gravatar2
-    mailmanclient
-    pytz
-  ];
+  dependencies =
+    [
+      django-allauth
+      django-gravatar2
+      mailmanclient
+      pytz
+    ]
+    ++ django-allauth.optional-dependencies.openid
+    ++ django-allauth.optional-dependencies.socialaccount;
 
   nativeCheckInputs = [
     django
