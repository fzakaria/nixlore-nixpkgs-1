From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.seekpath: refactor
Date: Sun, 03 Nov 2024 03:06:02 +0000
Message-ID: <353268.patch.a9ea7b296f8d@nixpkgs.nixlore.dev>
In-Reply-To: <353268@nixpkgs.nixlore.dev>
References: <353268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353268/commits/a9ea7b296f8df662307dc560dd410c1ba7cdb14c
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/seekpath/default.nix       | 32 +++++++++----------
 1 file changed, 15 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/seekpath/default.nix b/pkgs/development/python-modules/seekpath/default.nix
index 80df63a1bd42..257955ed8d5c 100644
--- a/pkgs/development/python-modules/seekpath/default.nix
+++ b/pkgs/development/python-modules/seekpath/default.nix
@@ -2,46 +2,44 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
+  setuptools,
   numpy,
-  future,
+  scipy,
   spglib,
   glibcLocales,
-  pytest,
-  scipy,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "seekpath";
   version = "2.1.0";
-  format = "setuptools";
-  disabled = pythonOlder "3.5";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "giovannipizzi";
-    repo = pname;
+    repo = "seekpath";
     rev = "v${version}";
-    sha256 = "sha256-8Nm8SKHda2qt1kncXZxC4T3cpicXpDZhxPzs78JICzE=";
+    hash = "sha256-8Nm8SKHda2qt1kncXZxC4T3cpicXpDZhxPzs78JICzE=";
   };
 
   LC_ALL = "en_US.utf-8";
 
-  # scipy isn't listed in install_requires, but used in package
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     numpy
     spglib
-    future
-    scipy
   ];
 
+  optional-dependencies = {
+    bz = [ scipy ];
+  };
+
   nativeBuildInputs = [ glibcLocales ];
 
-  nativeCheckInputs = [ pytest ];
+  pythonImportsCheck = [ "seekpath" ];
 
-  # I don't know enough about crystal structures to fix
-  checkPhase = ''
-    pytest . -k 'not oI2Y'
-  '';
+  nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.bz;
 
   meta = with lib; {
     description = "Module to obtain and visualize band paths in the Brillouin zone of crystal structures";
