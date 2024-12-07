From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] python312Packages.nimfa: fix build
Date: Sat, 07 Dec 2024 23:48:43 +0000
Message-ID: <362977.patch.65d21d5d1b81@nixpkgs.nixlore.dev>
In-Reply-To: <362977@nixpkgs.nixlore.dev>
References: <362977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362977/commits/65d21d5d1b8178c2b9f5f33394a32032a822b031
X-GitHub-Login: nikolaizombie1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nimfa/default.nix          | 25 +++++++++++++------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/nimfa/default.nix b/pkgs/development/python-modules/nimfa/default.nix
index 53c9fd3f41f4..3715f0172775 100644
--- a/pkgs/development/python-modules/nimfa/default.nix
+++ b/pkgs/development/python-modules/nimfa/default.nix
@@ -6,33 +6,42 @@
   numpy,
   scipy,
   matplotlib,
-  pytest,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "nimfa";
   version = "1.4.0";
-  format = "setuptools";
+  setuptools = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "39cff2b86856d03ca8a3d9c38598034ecf1a768c325fd3a728bb9eadb8c6b919";
+    hash = "sha256-Oc/yuGhW0Dyoo9nDhZgDTs8adowyX9OnKLuerbjGuRk=";
   };
 
-  propagatedBuildInputs = [
+  dependencies = [
     numpy
     scipy
   ];
+
   nativeCheckInputs = [
     matplotlib
-    pytest
+    pytestCheckHook
   ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "import imp" "" \
+      --replace-fail "os.path.exists('.git')" "True" \
+      --replace-fail "GIT_REVISION = git_version()" "GIT_REVISION = 'v${version}'"
+  '';
+
   doCheck = !isPy3k; # https://github.com/marinkaz/nimfa/issues/42
 
-  meta = with lib; {
+  meta = {
     description = "Nonnegative matrix factorization library";
     homepage = "http://nimfa.biolab.si";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ ashgillman ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ ashgillman ];
   };
 }
