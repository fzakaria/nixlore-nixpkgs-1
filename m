From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python312Packages.unicorn: remove patch
Date: Tue, 24 Sep 2024 19:00:03 +0000
Message-ID: <344273.patch.c65843edf452@nixpkgs.nixlore.dev>
In-Reply-To: <344273@nixpkgs.nixlore.dev>
References: <344273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344273/commits/c65843edf452acfcc42fcfe9a3a98f2dc4fdb84e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- refactor
---
 .../unicorn/avoid-distutils-python312.patch   | 29 -------------------
 .../python-modules/unicorn/default.nix        | 11 ++-----
 2 files changed, 3 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/development/python-modules/unicorn/avoid-distutils-python312.patch

diff --git a/pkgs/development/python-modules/unicorn/avoid-distutils-python312.patch b/pkgs/development/python-modules/unicorn/avoid-distutils-python312.patch
deleted file mode 100644
index 904538880a22..000000000000
--- a/pkgs/development/python-modules/unicorn/avoid-distutils-python312.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-From bcc65c0be18fc6ea6ec39da89d0de77544fa18c7 Mon Sep 17 00:00:00 2001
-From: Mrmaxmeier <Mrmaxmeier@gmail.com>
-Date: Tue, 9 Jul 2024 17:41:08 +0200
-Subject: [PATCH] Drop removed `distutils` import in favor of `sysconfig`
-
-This patch is available online as https://github.com/unicorn-engine/unicorn/pull/1973
-
-diff --git a/unicorn/unicorn.py b/unicorn/unicorn.py
-index 2e6a938f43..7204b8215f 100644
---- a/unicorn/unicorn.py
-+++ b/unicorn/unicorn.py
-@@ -2,7 +2,7 @@
- from __future__ import annotations
- import ctypes
- import ctypes.util
--import distutils.sysconfig
-+import sysconfig
- from functools import wraps
- from typing import Any, Callable, List, Tuple, Union
- import pkg_resources
-@@ -85,7 +85,7 @@ def _load_lib(path, lib_name):
-               pkg_resources.resource_filename(__name__, 'lib'),
-               os.path.join(os.path.split(__file__)[0], 'lib'),
-               '',
--              distutils.sysconfig.get_python_lib(),
-+              sysconfig.get_path('platlib'),
-               "/usr/local/lib/" if sys.platform == 'darwin' else '/usr/lib64',
-               os.getenv('PATH', '')]
- 
diff --git a/pkgs/development/python-modules/unicorn/default.nix b/pkgs/development/python-modules/unicorn/default.nix
index 0814b63ef41b..6ce310bfb5d1 100644
--- a/pkgs/development/python-modules/unicorn/default.nix
+++ b/pkgs/development/python-modules/unicorn/default.nix
@@ -9,22 +9,17 @@
 buildPythonPackage rec {
   pname = "unicorn";
   version = lib.getVersion unicorn-emu;
-  format = "setuptools";
+  pyproject = true;
 
   src = unicorn-emu.src;
 
   sourceRoot = "${src.name}/bindings/python";
 
-  patches = [
-    # Python 3.12 compatibility: Drop removed `distutils` import in favor of `sysconfig`
-    ./avoid-distutils-python312.patch
-  ];
-
   prePatch = ''
     ln -s ${unicorn-emu}/lib/libunicorn.* prebuilt/
   '';
 
-  # needed on non-x86 linux
+  # Needed on non-x86 linux
   setupPyBuildFlags =
     lib.optionals stdenv.hostPlatform.isLinux [
       "--plat-name"
@@ -37,7 +32,7 @@ buildPythonPackage rec {
       "macosx_11_0"
     ];
 
-  propagatedBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
   checkPhase = ''
     runHook preCheck
