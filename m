From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.gpsoauth: fix build
Date: Mon, 19 Feb 2024 09:28:19 +0000
Message-ID: <289932.patch.c0b1470a9a63@nixpkgs.nixlore.dev>
In-Reply-To: <289932@nixpkgs.nixlore.dev>
References: <289932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289932/commits/c0b1470a9a6345e8f9aaa8b78bc629d99e1932d7
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gpsoauth/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gpsoauth/default.nix b/pkgs/development/python-modules/gpsoauth/default.nix
index e8b84b492bca..4fe1e18ef784 100644
--- a/pkgs/development/python-modules/gpsoauth/default.nix
+++ b/pkgs/development/python-modules/gpsoauth/default.nix
@@ -1,9 +1,10 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, setuptools
+, poetry-core
 , pycryptodomex
 , pythonOlder
+, pythonRelaxDepsHook
 , requests
 }:
 
@@ -20,7 +21,8 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
-    setuptools
+    pythonRelaxDepsHook
+    poetry-core
   ];
 
   propagatedBuildInputs = [
@@ -28,6 +30,10 @@ buildPythonPackage rec {
     requests
   ];
 
+  pythonRelaxDeps = [
+    "urllib3"
+  ];
+
   # upstream tests are not very comprehensive
   doCheck = false;
 
