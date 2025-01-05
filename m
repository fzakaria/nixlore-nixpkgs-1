From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] python312Packages.pyparser: update homepage and src
Date: Sun, 05 Jan 2025 18:12:15 +0000
Message-ID: <371209.patch.660282640d3f@nixpkgs.nixlore.dev>
In-Reply-To: <371209@nixpkgs.nixlore.dev>
References: <371209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371209/commits/660282640d3f816bee07637e523c4646d5709e0f
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyparser/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyparser/default.nix b/pkgs/development/python-modules/pyparser/default.nix
index 7b78bf6f27f0..57ce2f2f9d9b 100644
--- a/pkgs/development/python-modules/pyparser/default.nix
+++ b/pkgs/development/python-modules/pyparser/default.nix
@@ -1,7 +1,7 @@
 {
   buildPythonPackage,
   lib,
-  fetchFromBitbucket,
+  fetchhg,
   parse,
 }:
 
@@ -11,9 +11,8 @@ buildPythonPackage rec {
   format = "setuptools";
 
   # Missing tests on Pypi
-  src = fetchFromBitbucket {
-    owner = "rw_grim";
-    repo = pname;
+  src = fetchhg {
+    url = "https://keep.imfreedom.org/grim/pyparser";
     rev = "v${version}";
     sha256 = "0aplb4zdpgbpmaw9qj0vr7qip9q5w7sl1m1lp1nc9jmjfij9i0hf";
   };
@@ -24,7 +23,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Simple library that makes it easier to parse files";
-    homepage = "https://bitbucket.org/rw_grim/pyparser";
+    homepage = "https://keep.imfreedom.org/grim/pyparser";
     license = lib.licenses.gpl3;
     maintainers = [ lib.maintainers.nico202 ];
   };
