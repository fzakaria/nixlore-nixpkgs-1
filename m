From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python311Packages.audible: fix build
Date: Wed, 10 Jan 2024 23:04:47 +0000
Message-ID: <280138.patch.b9fbb054374b@nixpkgs.nixlore.dev>
In-Reply-To: <280138@nixpkgs.nixlore.dev>
References: <280138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280138/commits/b9fbb054374b886ff757c25a319a454e303e9b50
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/audible/default.nix        | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/audible/default.nix b/pkgs/development/python-modules/audible/default.nix
index 50c64394d89d..bd82dabbc83f 100644
--- a/pkgs/development/python-modules/audible/default.nix
+++ b/pkgs/development/python-modules/audible/default.nix
@@ -2,16 +2,19 @@
 , fetchFromGitHub
 , buildPythonPackage
 
-# build-system
-, setuptools
+  # build-system
+, poetry-core
 
-# dependencies
+  # dependencies
 , beautifulsoup4
 , httpx
 , pbkdf2
 , pillow
 , pyaes
 , rsa
+
+  # test dependencies
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -27,26 +30,23 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
-    setuptools
+    poetry-core
   ];
 
   propagatedBuildInputs = [
+    pillow
     beautifulsoup4
     httpx
     pbkdf2
-    pillow
     pyaes
     rsa
   ];
 
-  postPatch = ''
-    sed -i "s/httpx.*/httpx',/" setup.py
-  '';
-
-  # has no tests
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
-  pythonImportsCheck = [ "audible"];
+  pythonImportsCheck = [ "audible" ];
 
   meta = with lib; {
     description = "A(Sync) Interface for internal Audible API written in pure Python";
