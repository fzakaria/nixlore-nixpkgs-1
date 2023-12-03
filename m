From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] doc: document buildPython* stdenv overriding via <function>.override
Date: Sun, 03 Dec 2023 23:25:07 +0000
Message-ID: <271947.patch.50053fe73324@nixpkgs.nixlore.dev>
In-Reply-To: <271947@nixpkgs.nixlore.dev>
References: <271947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271947/commits/50053fe733242f7f766885c7f6d4fddd320983d1
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md | 4 ++++
 doc/redirects.json                         | 3 +++
 2 files changed, 7 insertions(+)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 207401dd13de..55cd0839c768 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -542,6 +542,10 @@ are used in [`buildPythonPackage`](#buildpythonpackage-function).
   with the `pipInstallHook`.
 - `unittestCheckHook` will run tests with `python -m unittest discover`. See [example usage](#using-unittestcheckhook).
 
+#### Overriding build helpers {#overriding-python-build-helpers}
+
+Like most of the build helpers provided by Nixpkgs, most Python build helpers provide a `<function>.override` attributes. It works like [<pkg>.override](#sec-pkg-override), and can be used to override the dependencies of each build helper. Specifically, the `stdenv` used by `buildPythonPackage` and `buildPythonApplication`, which defaults to `python.stdenv`, can be overridden with `buildPythonPackage.override { stdenv = customStdenv; }` and `buildPythonApplication.override { stdenv = customStdenv; }`, respectively.
+
 ## User Guide {#user-guide}
 
 ### Using Python {#using-python}
diff --git a/doc/redirects.json b/doc/redirects.json
index 4fada4e6cf2f..885f5179727b 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -3406,6 +3406,9 @@
   "buildpythonpackage-parameters": [
     "index.html#buildpythonpackage-parameters"
   ],
+  "overriding-python-build-helpers": [
+    "index.html#overriding-python-build-helpers"
+  ],
   "overriding-python-packages": [
     "index.html#overriding-python-packages"
   ],
