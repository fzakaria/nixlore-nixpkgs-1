From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docs/python: explain format parameter
Date: Mon, 22 Apr 2024 22:21:09 +0000
Message-ID: <306119.patch.c29c87fe61bc@nixpkgs.nixlore.dev>
In-Reply-To: <306119@nixpkgs.nixlore.dev>
References: <306119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306119/commits/c29c87fe61bc326d6c8994d61b9a3dbe73a1d32a
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 3b737333308d..a89f2791bb23 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -174,10 +174,20 @@ following are specific to `buildPythonPackage`:
   from `build-system.requires` to `build-system`. Note that the pyproject
   format falls back to using `setuptools`, so you can use `pyproject = true`
   even if the package only has a `setup.py`. When set to `false`, you can
-  use the existing [hooks](#setup-hooks) or provide your own logic to build the
+  use the existing [hooks](#setup-hooks) or provide your own logic to build and install the
   package. This can be useful for packages that don't support the pyproject
   format. When unset, the legacy `setuptools` hooks are used for backwards
-  compatibility.
+  compatibility, however, this behavior can be modified with the `format` parameter.
+* `format`: If `pyproject` is set to true, this value will be set to `"pyproject"`. If
+  `pyproject` is set to false, `format` will be set to `"other"`. If `pyproject`
+  is unset, `format` allows for these following values:
+  * `"setuptools"` (default): Installs python package using setuptools and disutils.
+    This builds a wheel.
+  * `"wheel"`: Installs a python package from a pre-packaged wheel.
+  * `"pyproject"`: Installs the package using a `"pyproject.toml"` file (PEP517).
+    This builds a wheel.
+  * `"egg"`: Installs the package using an [egg](https://setuptools.pypa.io/en/latest/deprecated/python_eggs.html) (Deprecated).
+  * `"other"`: Does not provide any default buildPhase or installPhase.
 * `makeWrapperArgs ? []`: A list of strings. Arguments to be passed to
   [`makeWrapper`](#fun-makeWrapper), which wraps generated binaries. By default, the arguments to
   [`makeWrapper`](#fun-makeWrapper) set `PATH` and `PYTHONPATH` environment variables before calling
