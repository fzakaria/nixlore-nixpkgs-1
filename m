From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: format with nixfmt
Date: Wed, 22 May 2024 10:37:31 +0000
Message-ID: <313628.c2124470364@nixpkgs.nixlore.dev>
In-Reply-To: <313628@nixpkgs.nixlore.dev>
References: <313628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313628#issuecomment-2124470364
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:thinking: 

```patch
diff --git a/pkgs/development/python-modules/waitress-django/default.nix b/pkgs/development/python-modules/waitress-django/default.nix
index fad82f4952ce..925f37df7487 100644
--- a/pkgs/development/python-modules/waitress-django/default.nix
+++ b/pkgs/development/python-modules/waitress-django/default.nix
@@ -1,4 +1,9 @@
-{ lib, buildPythonPackage, django, waitress }:
+{
+  lib,
+  buildPythonPackage,
+  django,
+  waitress,
+}:
 
 buildPythonPackage {
   pname = "waitress-django";
@@ -6,7 +11,10 @@ buildPythonPackage {
   format = "setuptools";
 
   src = ./.;
-  pythonPath = [ django waitress ];
+  pythonPath = [
+    django
+    waitress
+  ];
   doCheck = false;
 
   meta = with lib; {
```

```patch
- /nix/store/vg9g8l1k4az9n4hrwr3hxcpslydsbl61-python3.11-waitress-django-1.0.0.drv:{out}
+ /nix/store/yx5ig3lhizrx95ag7yvsn8p2cfv4gyy8-python3.11-waitress-django-1.0.0.drv:{out}
• The input source named `waitress-django` differs
• The environments do not match:
    src=''
    -/nix/store/cc95i27n77zij2m52246ylgf9fakm18f-waitress-django
    +/nix/store/pyn8sxz49a939a75mm78bgghl9dmjmsr-waitress-django
'
```

So very cool, that we have the whole input in nixpkgs.

```
waitress-django/default.nix
waitress-django/setup.py
waitress-django/src/
waitress-django/src/waitress-serve-django
