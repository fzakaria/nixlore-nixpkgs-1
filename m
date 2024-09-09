From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python2Packages: remove top level with
Date: Mon, 09 Sep 2024 01:08:36 +0000
Message-ID: <340641.patch.9210e699c0c1@nixpkgs.nixlore.dev>
In-Reply-To: <340641@nixpkgs.nixlore.dev>
References: <340641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340641/commits/9210e699c0c1cefdbc85a6ae827acbe637366ddd
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/top-level/python2-packages.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 073ffa0be2c4..29781077d20a 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -4,14 +4,18 @@
 
 self: super:
 
-with self; with super; {
+let
+  inherit (self) callPackage toPythonModule disabled;
+in
+
+{
   attrs = callPackage ../development/python2-modules/attrs { };
 
   backports-functools-lru-cache = callPackage ../development/python2-modules/backports-functools-lru-cache { };
 
   bootstrapped-pip = toPythonModule (callPackage ../development/python2-modules/bootstrapped-pip { });
 
-  cffi = callPackage ../development/python2-modules/cffi { inherit cffi; };
+  cffi = callPackage ../development/python2-modules/cffi { inherit (super) cffi; };
 
   configparser = callPackage ../development/python2-modules/configparser { };
 
@@ -39,7 +43,7 @@ with self; with super; {
 
   # ninja python stub was created to help simplify python builds using PyPA's
   # build tool in Python 3, but it does not yet support Python 2
-  ninja = pkgs.buildPackages.ninja;
+  ninja = super.pkgs.buildPackages.ninja;
 
   packaging = callPackage ../development/python2-modules/packaging { };
 
@@ -48,7 +52,7 @@ with self; with super; {
   pluggy = callPackage ../development/python2-modules/pluggy { };
 
   pycairo = callPackage ../development/python2-modules/pycairo {
-    inherit (pkgs.buildPackages) meson;
+    inherit (super.pkgs.buildPackages) meson;
   };
 
   pygobject2 = callPackage ../development/python2-modules/pygobject { };
@@ -57,7 +61,7 @@ with self; with super; {
 
   pyparsing = callPackage ../development/python2-modules/pyparsing { };
 
-  pytest = pytest_4;
+  pytest = self.pytest_4;
 
   pytest_4 = callPackage
     ../development/python2-modules/pytest {
@@ -88,7 +92,7 @@ with self; with super; {
   });
 
   wcwidth = callPackage ../development/python2-modules/wcwidth {
-    inherit wcwidth;
+    inherit (super) wcwidth;
   };
 
   wheel = callPackage ../development/python2-modules/wheel { };
