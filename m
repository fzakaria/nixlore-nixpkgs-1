From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_python39Packages.bsddb3,python312Packages.berke?= =?utf-8?q?leydb,_gramps,_exaile:_mark_broken_from_Pyt=E2=80=A6?=
Date: Sat, 15 Jun 2024 17:13:59 +0000
Message-ID: <311198.c2170386511@nixpkgs.nixlore.dev>
In-Reply-To: <311198@nixpkgs.nixlore.dev>
References: <311198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311198#issuecomment-2170386511
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It was also failing locally on my side.

I guess I just wasn't clear enough on my previous change request, since I couldn't use GitHub's builtin tool to request two line changes.
This is what I meant:
```diff
diff --git a/pkgs/development/python-modules/bsddb3/default.nix b/pkgs/development/python-modules/bsddb3/default.nix
index bb911e28951d..d91836bd9dea 100644
--- a/pkgs/development/python-modules/bsddb3/default.nix
+++ b/pkgs/development/python-modules/bsddb3/default.nix
@@ -2,13 +2,13 @@
   lib,
   pythonAtLeast,
   python,
-  pythonPackages,
+  buildPythonPackage,
   fetchPypi,
   setuptools,
   pkgs,
 }:

-pythonPackages.buildPythonPackage rec {
+buildPythonPackage rec {
   pname = "bsddb3";
   version = "6.2.9";
   pyproject = true;
```
