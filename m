From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python313Packages.claripy: clean-up
Date: Tue, 15 Apr 2025 21:49:40 +0000
Message-ID: <398997.patch.7188130fe3cf@nixpkgs.nixlore.dev>
In-Reply-To: <398997@nixpkgs.nixlore.dev>
References: <398997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398997/commits/7188130fe3cf69c762d8862864e32f36cfc6d2ae
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/claripy/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/claripy/default.nix b/pkgs/development/python-modules/claripy/default.nix
index 6f9f920fab34..2c6f24ab1dad 100644
--- a/pkgs/development/python-modules/claripy/default.nix
+++ b/pkgs/development/python-modules/claripy/default.nix
@@ -10,7 +10,6 @@
   setuptools,
   typing-extensions,
   z3-solver,
-  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -46,12 +45,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "claripy" ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = with lib; {
     description = "Python abstraction layer for constraint solvers";
     homepage = "https://github.com/angr/claripy";
-    license = with licenses; [ bsd2 ];
+    license = licenses.bsd2;
     maintainers = with maintainers; [ fab ];
   };
 }
