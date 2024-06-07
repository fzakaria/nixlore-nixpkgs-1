From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.mozilla-django-oidc: init at 4.0.1; peering-manager: add oidc support
Date: Fri, 07 Jun 2024 11:25:08 +0000
Message-ID: <278982.c2154639286@nixpkgs.nixlore.dev>
In-Reply-To: <278982@nixpkgs.nixlore.dev>
References: <278982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278982#issuecomment-2154639286
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I did specifically to find the solution to this:

- searched the nixpkgs checkout for other uses of the django-admin command
```
~/proj/nixpkgs $ rg django-admin
[...]
```

- I saw that django-configurations also uses `django-admin test` for its checkPhase.
- I saw that it also sets the PYTHONPATH to include the current directory, which makes sense in context of the error.
- To make it more readable, I separated the variable exports into separate commands, but since I wanted to prevent leakage of these environment variables into the rest of the build process, I also added a subshell around the variable exports and the test run.

- Then I also checked if the additional packages you added are actually required to run the tests, and it turns out they are not. sorry for the possibly misleading comment earlier, which was meant as "[If the packages are required to run the unit tests,] you should package them as well"

The resulting diff is this:

```
diff --git a/pkgs/development/python-modules/mozilla-django-oidc/default.nix b/pkgs/development/python-modules/mozilla-django-oidc/default.nix
index 46edc89f9cb5..af4ee41e9d2d 100644
--- a/pkgs/development/python-modules/mozilla-django-oidc/default.nix
+++ b/pkgs/development/python-modules/mozilla-django-oidc/default.nix
@@ -7,7 +7,6 @@
 , josepy
 , requests
 , cryptography
-, bumpversion
 , wheel
 , ipython
 , ipdb
@@ -18,7 +17,6 @@
 , flake8
 , sphinx
 , sphinx-rtd-theme
-, readthedocs-sphinx-search
 , importlib-metadata
 }:
 
@@ -41,7 +39,6 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    bumpversion
     wheel
     ipython
     ipdb
@@ -52,14 +49,17 @@ buildPythonPackage rec {
     flake8
     sphinx
     sphinx-rtd-theme
-    readthedocs-sphinx-search
     importlib-metadata
   ];
 
   checkPhase = ''
     runHook preCheck
 
-    DJANGO_SETTINGS_MODULE=tests.settings django-admin test
+    (
+    export PYTHONPATH=.:$PYTHONPATH
+    export DJANGO_SETTINGS_MODULE=tests.settings
+    django-admin test
+    )
 
     runHook postCheck
   '';
