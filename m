From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] fix
Date: Sat, 24 May 2025 14:43:19 +0000
Message-ID: <410550.patch.3be0362afe91@nixpkgs.nixlore.dev>
In-Reply-To: <410550@nixpkgs.nixlore.dev>
References: <410550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410550/commits/3be0362afe9142360da2b5616f09f9be69d90fe4
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/djangorestframework/default.nix           | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/djangorestframework/default.nix b/pkgs/development/python-modules/djangorestframework/default.nix
index 294c729d0bf7..40019a8cfb23 100644
--- a/pkgs/development/python-modules/djangorestframework/default.nix
+++ b/pkgs/development/python-modules/djangorestframework/default.nix
@@ -12,7 +12,6 @@
   pytz,
 
   # optional-dependencies
-  coreapi,
   coreschema,
   django-guardian,
   inflection,
@@ -54,10 +53,6 @@ buildPythonPackage rec {
         psycopg2
         pygments
         pyyaml
-      ]
-      ++ lib.optionals (pythonOlder "3.13") [
-        # broken on 3.13
-        coreapi
       ];
   };
 
