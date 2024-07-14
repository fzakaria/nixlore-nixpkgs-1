From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] quodlibet: clean up, alternative fix for Python 3.12
Date: Sun, 14 Jul 2024 08:41:12 +0000
Message-ID: <326924.rc1677085129@nixpkgs.nixlore.dev>
In-Reply-To: <326924.patch.0c9abca0832a@nixpkgs.nixlore.dev>
References: <326924@nixpkgs.nixlore.dev> <326924.patch.0c9abca0832a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326924#discussion_r1677085129
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
> @@ -59,79 +63,113 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +      "--ignore=tests/quality"
> +    ]
> +    ++ lib.optionals (python3.pythonAtLeast "3.12") [
> +      # gdist module is broken with python 3.12
> +      "--ignore=tests/test_po.py"
> +      "--ignore=tests/test_setup.py"
> +      "--deselect=tests/plugin/test_covers.py::TCovers::test_cover_path_lastfm"
> +    ]

```suggestion
```
Here's a patch that imports `setuptools` before `distutils` in `gdist/__init__.py`:
```
From b3980cf4c8766815e4c13ee1695cebfbf473a2e6 Mon Sep 17 00:00:00 2001
From: Pavel Sobolev <contact@paveloom.dev>
Date: Sun, 14 Jul 2024 11:30:11 +0300
Subject: [PATCH] Import `setuptools` before importing `distutils`.

---
 gdist/__init__.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/gdist/__init__.py b/gdist/__init__.py
index 71814af49..a54aac653 100644
--- a/gdist/__init__.py
+++ b/gdist/__init__.py
@@ -31,6 +31,7 @@ Also supports setuptools but needs to be imported after setuptools
 (which does some monkey patching)
 """

+import setuptools
 import sys

 from distutils.core import setup
--
2.45.2

```
