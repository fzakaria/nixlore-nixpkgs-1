From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.psutil: 6.0.0 -> 6.1.1
Date: Sun, 08 Dec 2024 16:22:17 +0000
Message-ID: <363274.patch.7872dc1dada5@nixpkgs.nixlore.dev>
In-Reply-To: <363274@nixpkgs.nixlore.dev>
References: <363274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363274/commits/7872dc1dada5cca1e4b1964fa496583776fdad01
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/giampaolo/psutil/blob/release-6.1.1/HISTORY.rst
---
 pkgs/development/python-modules/psutil/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/psutil/default.nix b/pkgs/development/python-modules/psutil/default.nix
index ee3f390b79af..736b17c7709e 100644
--- a/pkgs/development/python-modules/psutil/default.nix
+++ b/pkgs/development/python-modules/psutil/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   CoreFoundation,
   fetchPypi,
+  setuptools,
   IOKit,
   pytestCheckHook,
   python,
@@ -12,8 +13,8 @@
 
 buildPythonPackage rec {
   pname = "psutil";
-  version = "6.0.0";
-  format = "setuptools";
+  version = "6.1.1";
+  pyproject = true;
 
   inherit stdenv;
 
@@ -21,7 +22,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-j6rk8xC22Wn6JsoFRTOLIfc8axXbfEqNk0pUgvqoGPI=";
+    hash = "sha256-z4SWcowY8tC0UZjwaJW+UvNmEXEXRrfzDEZLQitQ4vU=";
   };
 
   postPatch = ''
@@ -32,6 +33,8 @@ buildPythonPackage rec {
       --replace-fail kIOMainPortDefault kIOMasterPortDefault
   '';
 
+  build-system = [ setuptools ];
+
   buildInputs =
     # workaround for https://github.com/NixOS/nixpkgs/issues/146760
     lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [ CoreFoundation ]
