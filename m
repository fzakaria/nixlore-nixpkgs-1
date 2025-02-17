From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python312Packages.gradio-client: 1.5.3 -> 1.7.2
Date: Mon, 17 Feb 2025 23:21:18 +0000
Message-ID: <382974.patch.f7f0434d2912@nixpkgs.nixlore.dev>
In-Reply-To: <382974@nixpkgs.nixlore.dev>
References: <382974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382974/commits/f7f0434d2912caaa7719778a72e3030956e9abad
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gradio-app/gradio/compare/refs/tags/gradio_client@1.5.3...1.7.2

Changelog: https://github.com/gradio-app/gradio/releases/tag/gradio_client@1.7.2
---
 .../python-modules/gradio/client.nix          | 40 +++++++++----------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/gradio/client.nix b/pkgs/development/python-modules/gradio/client.nix
index beb94dd7eb25..ae0f5f94e01f 100644
--- a/pkgs/development/python-modules/gradio/client.nix
+++ b/pkgs/development/python-modules/gradio/client.nix
@@ -4,12 +4,13 @@
   buildPythonPackage,
   fetchFromGitHub,
   nix-update-script,
-  pythonOlder,
-  # pyproject
+
+  # build-system
   hatchling,
   hatch-requirements-txt,
   hatch-fancy-pypi-readme,
-  # runtime
+
+  # dependencies
   setuptools,
   fsspec,
   httpx,
@@ -17,23 +18,23 @@
   packaging,
   typing-extensions,
   websockets,
-  # checkInputs
-  pytestCheckHook,
-  pytest-asyncio,
+
+  # tests
+  gradio,
   pydub,
+  pytest-asyncio,
+  pytestCheckHook,
   rich,
-  tomlkit,
-  gradio,
   safehttpx,
+  tomlkit,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "gradio-client";
-  version = "1.5.3";
+  version = "1.7.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   # no tests on pypi
   src = fetchFromGitHub {
     owner = "gradio-app";
@@ -41,11 +42,10 @@ buildPythonPackage rec {
     # not to be confused with @gradio/client@${version}
     tag = "gradio_client@${version}";
     sparseCheckout = [ "client/python" ];
-    hash = "sha256-u4GQYtCeAMDqRRbZGtjfqIHwuHyxUpw6kRE75SJMALg=";
+    hash = "sha256-9hEls6f3aBNg7W2RGhu68mJSGlUScpNqMGsdHxTGyRY=";
   };
-  prePatch = ''
-    cd client/python
-  '';
+
+  sourceRoot = "${src.name}/client/python";
 
   # upstream adds upper constraints because they can, not because the need to
   # https://github.com/gradio-app/gradio/pull/4885
@@ -71,20 +71,20 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    pytestCheckHook
-    pytest-asyncio
+    gradio.sans-reverse-dependencies
     pydub
+    pytest-asyncio
+    pytestCheckHook
     rich
-    tomlkit
     safehttpx
-    gradio.sans-reverse-dependencies
+    tomlkit
+    writableTmpDirAsHomeHook
   ];
   # ensuring we don't propagate this intermediate build
   disallowedReferences = [ gradio.sans-reverse-dependencies ];
 
   # Add a pytest hook skipping tests that access network, marking them as "Expected fail" (xfail).
   preCheck = ''
-    export HOME=$TMPDIR
     cat ${./conftest-skip-network-errors.py} >> test/conftest.py
   '';
 
