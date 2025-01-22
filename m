From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pydub: fix build
Date: Wed, 22 Jan 2025 02:20:41 +0000
Message-ID: <375715.patch.9bd11382cefc@nixpkgs.nixlore.dev>
In-Reply-To: <375715@nixpkgs.nixlore.dev>
References: <375715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375715/commits/9bd11382cefcd0b35fde6104f9ed2045938ce748
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydub/default.nix          | 23 +++++++++++++------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pydub/default.nix b/pkgs/development/python-modules/pydub/default.nix
index 868173a6c4bd..2dbd1ab1a39c 100644
--- a/pkgs/development/python-modules/pydub/default.nix
+++ b/pkgs/development/python-modules/pydub/default.nix
@@ -3,10 +3,10 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
+  audioop-lts,
   ffmpeg-full,
   pytestCheckHook,
-  pythonOlder,
-  setuptools,
+  setuptools-scm,
   substituteAll,
 }:
 
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "0.25.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "jiaaro";
     repo = "pydub";
@@ -40,7 +38,18 @@ buildPythonPackage rec {
     })
   ];
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [
+    setuptools-scm
+  ];
+
+  dependencies = [
+    # in-tree re-implementation has a bug in import statement:
+    # https://github.com/jiaaro/pydub/issues/815
+    # Note: even if import is fixed, there are reports that the in-tree code
+    # has additional problems in how it parses audio files. Hence, using the
+    # external audioop-lts package instead.
+    audioop-lts
+  ];
 
   nativeCheckInputs = [
     pytestCheckHook
@@ -54,11 +63,11 @@ buildPythonPackage rec {
 
   pytestFlagsArray = [ "test/test.py" ];
 
-  meta = with lib; {
+  meta = {
     description = "Manipulate audio with a simple and easy high level interface";
     homepage = "http://pydub.com";
     changelog = "https://github.com/jiaaro/pydub/blob/v${version}/CHANGELOG.md";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     maintainers = [ ];
   };
 }
