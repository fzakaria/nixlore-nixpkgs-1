From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-apscheduler: init at 0.7.0
Date: Wed, 27 Nov 2024 11:18:15 +0000
Message-ID: <358890.c2503610267@nixpkgs.nixlore.dev>
In-Reply-To: <358890@nixpkgs.nixlore.dev>
References: <358890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358890#issuecomment-2503610267
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works for me :)

```
diff --git a/pkgs/development/python-modules/django-apscheduler/default.nix b/pkgs/development/python-modules/django-apscheduler/default.nix
index 15d76b029473..246a620e7a12 100644
--- a/pkgs/development/python-modules/django-apscheduler/default.nix
+++ b/pkgs/development/python-modules/django-apscheduler/default.nix
@@ -9,6 +9,7 @@
   apscheduler,
   # tests
   pytestCheckHook,
+  pytest-django,
 }:
 
 buildPythonPackage rec {
@@ -35,6 +36,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytest-django
   ];
 
   env.DJANGO_SETTINGS_MODULE = "tests.settings";
```
