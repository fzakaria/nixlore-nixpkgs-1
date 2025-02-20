From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] python3Packages.ephem: use the locale specification from buildPythonPackage
Date: Thu, 20 Feb 2025 22:07:21 +0000
Message-ID: <383766.patch.b7930587c7a7@nixpkgs.nixlore.dev>
In-Reply-To: <383766@nixpkgs.nixlore.dev>
References: <383766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383766/commits/b7930587c7a7a346f08027ee213c55e9206a593e
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ephem/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ephem/default.nix b/pkgs/development/python-modules/ephem/default.nix
index c3c0a9c0bc1b..1ac8fe9bef59 100644
--- a/pkgs/development/python-modules/ephem/default.nix
+++ b/pkgs/development/python-modules/ephem/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  glibcLocales,
   pytest,
 }:
 
@@ -17,13 +16,12 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
-    glibcLocales
     pytest
   ];
 
   # JPLTest uses assets not distributed in package
   checkPhase = ''
-    LC_ALL="en_US.UTF-8" pytest --pyargs ephem.tests -k "not JPLTest"
+    pytest --pyargs ephem.tests -k "not JPLTest"
   '';
 
   pythonImportsCheck = [ "ephem" ];
