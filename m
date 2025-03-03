From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pretalx: drop django-bootstrap4 dependency
Date: Mon, 03 Mar 2025 02:12:35 +0000
Message-ID: <386557.patch.79e82b5b85f1@nixpkgs.nixlore.dev>
In-Reply-To: <386557@nixpkgs.nixlore.dev>
References: <386557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386557/commits/79e82b5b85f16a8dd4d1c4461e6ef6d2e055be94
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was dropped in 2024.3.0 and I missed that.
---
 pkgs/by-name/pr/pretalx/package.nix | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/pkgs/by-name/pr/pretalx/package.nix b/pkgs/by-name/pr/pretalx/package.nix
index 004c185e16ee..33a182458c93 100644
--- a/pkgs/by-name/pr/pretalx/package.nix
+++ b/pkgs/by-name/pr/pretalx/package.nix
@@ -14,22 +14,6 @@ let
     packageOverrides = final: prev: {
       django = prev.django_5;
 
-      django-bootstrap4 = prev.django-bootstrap4.overridePythonAttrs (oldAttrs: rec {
-        version = "3.0.0";
-        src = oldAttrs.src.override {
-          tag = "v${version}";
-          hash = "sha256-a8BopUwZjmvxOzBVqs4fTo0SY8sEEloGUw90daYWfz8=";
-        };
-
-        propagatedBuildInputs = with final; [
-          beautifulsoup4
-          django
-        ];
-
-        # fails with some assertions
-        doCheck = false;
-      });
-
       django-extensions = prev.django-extensions.overridePythonAttrs {
         # Compat issues with Django 5.1
         # https://github.com/django-extensions/django-extensions/issues/1885
@@ -127,7 +111,6 @@ python.pkgs.buildPythonApplication rec {
       defusedcsv
       defusedxml
       django
-      django-bootstrap4
       django-compressor
       django-context-decorator
       django-countries
