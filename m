From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xstatic: refactor
Date: Thu, 11 Jan 2024 03:23:42 +0000
Message-ID: <280168.patch.b57d6d9bd076@nixpkgs.nixlore.dev>
In-Reply-To: <280168@nixpkgs.nixlore.dev>
References: <280168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280168/commits/b57d6d9bd0766e399231a7401f752a2e7c89ed99
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xstatic/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/xstatic/default.nix b/pkgs/development/python-modules/xstatic/default.nix
index d9d6e0398355..645e2a5aaaab 100644
--- a/pkgs/development/python-modules/xstatic/default.nix
+++ b/pkgs/development/python-modules/xstatic/default.nix
@@ -1,25 +1,24 @@
-{ buildPythonPackage
-, lib
+{ lib
+, buildPythonPackage
 , fetchPypi
 }:
 
 buildPythonPackage rec {
-  pname = "XStatic";
+  pname = "xstatic";
   version = "1.0.3";
 
   src = fetchPypi {
     inherit version pname;
-    sha256 = "sha256-QCVEzJ4XlIlEEFTwnIB4BOEV6iRpB96HwDVftPWjEmg=";
+    hash = "sha256-QCVEzJ4XlIlEEFTwnIB4BOEV6iRpB96HwDVftPWjEmg=";
   };
 
   # no tests implemented
   doCheck = false;
 
-  meta = with lib;{
-    homepage = "https://bitbucket.org/thomaswaldmann/xstatic";
+  meta = with lib; {
     description = "Base packaged static files for python";
+    homepage = "https://github.com/xstatic-py/xstatic";
     license = licenses.mit;
     maintainers = with maintainers; [ makefu ];
   };
-
 }
