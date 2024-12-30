From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/25] python312Packages.zope-copy: 4.3 -> 5.0
Date: Mon, 30 Dec 2024 09:22:46 +0000
Message-ID: <369331.patch.fdc65b20c155@nixpkgs.nixlore.dev>
In-Reply-To: <369331@nixpkgs.nixlore.dev>
References: <369331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369331/commits/fdc65b20c155a16557e618d713b110fea5d820c2
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zopefoundation/zope.copy/blob/5.0/CHANGES.rst
---
 .../python-modules/zope-copy/default.nix      | 39 ++++++++++++++-----
 1 file changed, 30 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/zope-copy/default.nix b/pkgs/development/python-modules/zope-copy/default.nix
index daa93782014d..f44ae81ab072 100644
--- a/pkgs/development/python-modules/zope-copy/default.nix
+++ b/pkgs/development/python-modules/zope-copy/default.nix
@@ -1,8 +1,9 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  isPy27,
+  fetchFromGitHub,
+  setuptools,
+  zodbpickle,
   zope-interface,
   zope-location,
   zope-schema,
@@ -10,17 +11,31 @@
 }:
 
 buildPythonPackage rec {
-  pname = "zope.copy";
-  version = "4.3";
+  pname = "zope-copy";
+  version = "5.0";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-epg2yjqX9m1WGzYPeGUBKGif4JNAddzg75ECe9xPOlc=";
+  src = fetchFromGitHub {
+    owner = "zopefoundation";
+    repo = "zope.copy";
+    tag = version;
+    hash = "sha256-uQUvfZGrMvtClXa8tLKZFYehbcBIRx7WQnumUrdQjIk=";
   };
 
-  propagatedBuildInputs = [ zope-interface ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools < 74" "setuptools"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    zodbpickle
+    zope-interface
+  ];
+
+  pythonImportsCheck = [ "zope.copy" ];
 
-  doCheck = !isPy27; # namespace conflicts
   nativeCheckInputs = [
     unittestCheckHook
     zope-location
@@ -32,7 +47,13 @@ buildPythonPackage rec {
     "src/zope/copy"
   ];
 
+  pythonNamespaces = [ "zope" ];
+
   meta = {
+    description = "Pluggable object copying mechanism";
+    homepage = "https://github.com/zopefoundation/zope.copy";
+    changelog = "https://github.com/zopefoundation/zope.copy/blob/${src.tag}/CHANGES.rst";
+    license = lib.licenses.zpl21;
     maintainers = with lib.maintainers; [ domenkozar ];
   };
 }
