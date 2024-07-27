From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyrfc3339: drop nose dependency
Date: Sat, 27 Jul 2024 19:58:13 +0000
Message-ID: <330496.patch.07c0b50bfb31@nixpkgs.nixlore.dev>
In-Reply-To: <330496@nixpkgs.nixlore.dev>
References: <330496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330496/commits/07c0b50bfb311fb5a5883e0707ec5bfe7f8dcd46
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyrfc3339/default.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pyrfc3339/default.nix b/pkgs/development/python-modules/pyrfc3339/default.nix
index ccfca503e786..bf2abeb811d6 100644
--- a/pkgs/development/python-modules/pyrfc3339/default.nix
+++ b/pkgs/development/python-modules/pyrfc3339/default.nix
@@ -2,16 +2,12 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonOlder,
 
   # build-system
   setuptools,
 
   # dependencies
   pytz,
-
-  # tests
-  nose,
 }:
 
 buildPythonPackage rec {
@@ -29,9 +25,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ pytz ];
 
-  doCheck = pythonOlder "3.12";
-
-  nativeCheckInputs = [ nose ];
+  doCheck = false; # tests are not including in PyPI tarball
 
   meta = with lib; {
     description = "Generate and parse RFC 3339 timestamps";
