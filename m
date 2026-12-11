From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.orjson: turn into wrapper around meteorjson
Date: Fri, 11 Dec 2026 14:05:41 +0000
Message-ID: <600461.c7622966879@nixpkgs.nixlore.dev>
In-Reply-To: <600461@nixpkgs.nixlore.dev>
References: <600461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600461#issuecomment-7622966879
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211140541.pZ9rs5M4U-OvobMEZSTN4wkDyaK7lShSS77fmjWVNwo@z>

This worked for me (apply over this PR):
```diff
diff --git a/pkgs/development/python-modules/meteorjson-orjson/default.nix b/pkgs/development/python-modules/meteorjson-orjson/default.nix
deleted file mode 100644
index 59a55720092f..000000000000
--- a/pkgs/development/python-modules/meteorjson-orjson/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  buildPythonPackage,
-  meteorjson,
-  pyprojectVersionPatchHook,
-  uv-build,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "meteorjson-orjson";
-  inherit (meteorjson) version src;
-  pyproject = true;
-
-  sourceRoot = "${finalAttrs.src.name}/orjson-compat";
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'uv_build>=0.13.13,<0.14' uv_build
-  '';
-
-  nativeBuildInputs = [
-    pyprojectVersionPatchHook
-  ];
-
-  build-system = [ uv-build ];
-
-  dependencies = [ meteorjson ];
-
-  pythonImportsCheck = [ "_meteorjson_orjson" ];
-
-  meta = {
-    description = "Opt-in orjson import compatibility for meteorjson";
-    homepage = "https://github.com/trailofbits/meteorjson/tree/main/orjson-compat";
-    inherit (meteorjson.meta) changelog license maintainers;
-  };
-})
diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix
index 6fc2cce09342..16230a189d06 100644
--- a/pkgs/development/python-modules/orjson/default.nix
+++ b/pkgs/development/python-modules/orjson/default.nix
@@ -1,7 +1,7 @@
 {
-  lib,
+  buildPythonPackage,
   meteorjson,
-  mkPythonMetaPackage,
+  flit-core,

   # for passthru.tests
   falcon,
@@ -11,12 +11,18 @@
   ufolib2,
 }:

-mkPythonMetaPackage {
+buildPythonPackage (finalAttrs: {
   pname = "orjson";
   inherit (meteorjson) version;
+  src = ./src;
+  pyproject = true;
+
+  build-system = [ flit-core ];

   dependencies = [ meteorjson ];

+  pythonImportsCheck = [ "orjson" ];
+
   passthru.tests = {
     inherit
       falcon
@@ -36,4 +42,4 @@ mkPythonMetaPackage {
       maintainers
       ;
   };
-}
+})
diff --git a/pkgs/development/python-modules/orjson/src/orjson/__init__.py b/pkgs/development/python-modules/orjson/src/orjson/__init__.py
new file mode 100644
index 000000000000..a63f429ca412
--- /dev/null
+++ b/pkgs/development/python-modules/orjson/src/orjson/__init__.py
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: MPL-2.0
+# Adapted from meteorjson-orjson:
+# https://github.com/trailofbits/meteorjson/tree/v3.13.0/orjson-compat
+
+import sys
+
+import meteorjson
+from meteorjson import meteorjson as _extension
+
+# Keep the native extension reachable as orjson.orjson, as in upstream orjson.
+meteorjson.orjson = _extension
+sys.modules[f"{__name__}.orjson"] = _extension
+sys.modules[__name__] = meteorjson
diff --git a/pkgs/development/python-modules/orjson/src/orjson/__init__.pyi b/pkgs/development/python-modules/orjson/src/orjson/__init__.pyi
new file mode 100644
index 000000000000..6368c5aef343
--- /dev/null
+++ b/pkgs/development/python-modules/orjson/src/orjson/__init__.pyi
@@ -0,0 +1,5 @@
+# SPDX-License-Identifier: MPL-2.0
+
+from . import orjson as orjson
+from .orjson import *  # noqa: F403
+from .orjson import __version__ as __version__
diff --git a/pkgs/development/python-modules/orjson/src/orjson/orjson.pyi b/pkgs/development/python-modules/orjson/src/orjson/orjson.pyi
new file mode 100644
index 000000000000..b3bbc99c286f
--- /dev/null
+++ b/pkgs/development/python-modules/orjson/src/orjson/orjson.pyi
@@ -0,0 +1,4 @@
+# SPDX-License-Identifier: MPL-2.0
+
+from meteorjson import *  # noqa: F403
+from meteorjson import __version__ as __version__
diff --git a/pkgs/development/python-modules/orjson/src/orjson/py.typed b/pkgs/development/python-modules/orjson/src/orjson/py.typed
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/development/python-modules/orjson/src/pyproject.toml b/pkgs/development/python-modules/orjson/src/pyproject.toml
new file mode 100644
index 000000000000..a2a313b02f2f
--- /dev/null
+++ b/pkgs/development/python-modules/orjson/src/pyproject.toml
@@ -0,0 +1,11 @@
+[build-system]
+requires = ["flit_core>=3.4,<4"]
+build-backend = "flit_core.buildapi"
+
+[project]
+name = "orjson"
+version = "3.13.0"
+description = "alias that makes `import orjson` load meteorjson"
+requires-python = ">=3.10"
+license = "MPL-2.0"
+dependencies = ["meteorjson>=3.13.0,<4"]
```
Uses custom alias code, copied from https://github.com/conda-forge/orjson-feedstock/pull/158
I bundled the code into nixpkgs in the diff above, but maybe we want to fetch it from that repo instead.
We might also want to include the tests they have in that PR.

Then turns the `orjson` package into that alias code, instead of having a separate package (i.e., `meteorjson-orjson`).

Successfully built `mashumaro` and `cattrs`.
