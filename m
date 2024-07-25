From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.telfhash: drop nose dependency
Date: Thu, 25 Jul 2024 21:13:25 +0000
Message-ID: <330005.patch.ea3b1344d01a@nixpkgs.nixlore.dev>
In-Reply-To: <330005@nixpkgs.nixlore.dev>
References: <330005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330005/commits/ea3b1344d01a6b0a00ab96249b42b5e9a730e970
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/telfhash/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/telfhash/default.nix b/pkgs/development/python-modules/telfhash/default.nix
index 0aafd816d039..860c9becb6d0 100644
--- a/pkgs/development/python-modules/telfhash/default.nix
+++ b/pkgs/development/python-modules/telfhash/default.nix
@@ -6,7 +6,6 @@
   packaging,
   pyelftools,
   tlsh,
-  nose,
 }:
 buildPythonPackage rec {
   pname = "telfhash";
@@ -34,11 +33,7 @@ buildPythonPackage rec {
     packaging
   ];
 
-  nativeCheckInputs = [ nose ];
-
-  checkPhase = ''
-    nosetests
-  '';
+  doCheck = false; # no tests
 
   pythonImportsCheck = [ "telfhash" ];
 
