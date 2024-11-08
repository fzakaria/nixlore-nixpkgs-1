From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] python313Packages.djangorestframework: fix build
Date: Fri, 08 Nov 2024 22:49:30 +0000
Message-ID: <354627.patch.635bae7444c1@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/635bae7444c190b54b8c2bf4b7f90b21c8b79480
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As coreapi does not support Python 3.13, make its consumption conditional
on the python version.
---
 .../djangorestframework/default.nix           | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/djangorestframework/default.nix b/pkgs/development/python-modules/djangorestframework/default.nix
index 108ec71a2978..43a5c0779801 100644
--- a/pkgs/development/python-modules/djangorestframework/default.nix
+++ b/pkgs/development/python-modules/djangorestframework/default.nix
@@ -46,15 +46,19 @@ buildPythonPackage rec {
   ] ++ (lib.optional (lib.versionOlder django.version "5.0.0") pytz);
 
   optional-dependencies = {
-    complete = [
-      coreapi
-      coreschema
-      django-guardian
-      inflection
-      psycopg2
-      pygments
-      pyyaml
-    ];
+    complete =
+      [
+        coreschema
+        django-guardian
+        inflection
+        psycopg2
+        pygments
+        pyyaml
+      ]
+      ++ lib.optionals (pythonOlder "3.13") [
+        # broken on 3.13
+        coreapi
+      ];
   };
 
   nativeCheckInputs = [
