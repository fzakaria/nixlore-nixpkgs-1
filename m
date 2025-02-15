From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] umu-launcher: 1.1.4 -> 1.2.5 & init pyzstd
Date: Sat, 15 Feb 2025 18:53:19 +0000
Message-ID: <381975.rc1957173944@nixpkgs.nixlore.dev>
In-Reply-To: <381975.patch.656aeb87bf55@nixpkgs.nixlore.dev>
References: <381975@nixpkgs.nixlore.dev> <381975.patch.656aeb87bf55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381975#discussion_r1957173944
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    # pyzst specifies setuptools<74 because 74+ drops `distutils.msvc9compiler`,
> +    # required for Python 3.9 under Windows
> +    substituteInPlace pyproject.toml \
> +        --replace-fail '"setuptools>=64,<74"' '"setuptools"'
> +  '';

I tried using `pythonRelaxDepsHook` instead:
```diff
diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
index 62e77d821d08..f403a5338b00 100644
--- a/pkgs/development/python-modules/pyzstd/default.nix
+++ b/pkgs/development/python-modules/pyzstd/default.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   lib,
   pytestCheckHook,
+  pythonRelaxDepsHook,
   setuptools,
   zstd-c,
 }:
@@ -18,13 +19,6 @@ buildPythonPackage rec {
     hash = "sha256-Az+0m1XUFxExBZK8bcjK54Zt2d5ZlAKRMZRdr7rPcss=";
   };
 
-  postPatch = ''
-    # pyzst specifies setuptools<74 because 74+ drops `distutils.msvc9compiler`,
-    # required for Python 3.9 under Windows
-    substituteInPlace pyproject.toml \
-        --replace-fail '"setuptools>=64,<74"' '"setuptools"'
-  '';
-
   nativeBuildInputs = [
     setuptools
   ];
@@ -33,6 +27,10 @@ buildPythonPackage rec {
     setuptools
   ];
 
+  pythonRelaxDeps = [
+    "setuptools"
+  ];
+
   buildInputs = [
     zstd-c
   ];
@@ -43,6 +41,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    pythonRelaxDepsHook
   ];
 
   pythonImportsCheck = [
```
But I don't think this supports relaxing dependencies specified in `pyproject.toml`? The docs mention:

> `pythonRelaxDepsHook` works by modifying the resulting wheel file
