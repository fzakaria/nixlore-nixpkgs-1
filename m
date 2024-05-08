From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "python3Packages.mayavi: disable for python 3.11"
Date: Wed, 08 May 2024 13:35:20 +0000
Message-ID: <310111.patch.bc72be2e10c8@nixpkgs.nixlore.dev>
In-Reply-To: <310111@nixpkgs.nixlore.dev>
References: <310111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310111/commits/bc72be2e10c8df053351ca9c3a4eb4048d300384
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 956abdcaeefa5e8f8306004ec8f3c8b347f9b622.
---
 pkgs/development/python-modules/mayavi/default.nix | 4 ++--
 pkgs/top-level/python-packages.nix                 | 3 ++-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mayavi/default.nix b/pkgs/development/python-modules/mayavi/default.nix
index a34f98cdae39..1eebee06cfa5 100644
--- a/pkgs/development/python-modules/mayavi/default.nix
+++ b/pkgs/development/python-modules/mayavi/default.nix
@@ -10,7 +10,6 @@
 , pygments
 , pyqt5
 , pythonOlder
-, pythonAtLeast
 , traitsui
 , vtk
 , wrapQtAppsHook
@@ -20,7 +19,8 @@ buildPythonPackage rec {
   pname = "mayavi";
   version = "4.8.1";
   format = "setuptools";
-  disabled = pythonOlder "3.8" || pythonAtLeast "3.11";
+
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b2b19b976c0a..a3c50bc5ef32 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7253,7 +7253,8 @@ self: super: with self; {
   maya = callPackage ../development/python-modules/maya { };
 
   mayavi = pkgs.libsForQt5.callPackage ../development/python-modules/mayavi {
-    inherit (self) buildPythonPackage pythonOlder pythonAtLeast pyface pygments numpy packaging vtk traitsui envisage apptools pyqt5;
+    inherit buildPythonPackage pythonOlder;
+    inherit (self) pyface pygments numpy packaging vtk traitsui envisage apptools pyqt5;
   };
 
   mayim = callPackage ../development/python-modules/mayim { };
