From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.bson: enable tests
Date: Wed, 13 Nov 2024 18:52:13 +0000
Message-ID: <355730.patch.3564fb91c791@nixpkgs.nixlore.dev>
In-Reply-To: <355730@nixpkgs.nixlore.dev>
References: <355730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355730/commits/3564fb91c791ae273bac175dd4fb4111abadce5e
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bson/default.nix            | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/bson/default.nix b/pkgs/development/python-modules/bson/default.nix
index 415f50ce0850..537686eb3a88 100644
--- a/pkgs/development/python-modules/bson/default.nix
+++ b/pkgs/development/python-modules/bson/default.nix
@@ -1,9 +1,10 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   python-dateutil,
   six,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -11,18 +12,23 @@ buildPythonPackage rec {
   version = "0.5.10";
   format = "setuptools";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "14355m3dchz446fl54ym78bn4wi20hddx1614f8rl4sin0m1nlfn";
+  src = fetchFromGitHub {
+    owner = "py-bson";
+    repo = "bson";
+    rev = "refs/tags/${version}";
+    hash = "sha256-mirRpo27RoOBlwxVOKnHaDIzJOErp7c2VxCOunUm/u4=";
   };
 
+  postPatch = ''
+    find . -type f -name '*.py' -exec sed -i 's|assertEquals|assertEqual|g' {} +
+  '';
+
   propagatedBuildInputs = [
     python-dateutil
     six
   ];
 
-  # 0.5.10 was not tagged, https://github.com/py-bson/bson/issues/108
-  doCheck = false;
+  checkInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "bson" ];
 
