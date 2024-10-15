From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pillow: 10.4.0 -> 11.0.0
Date: Tue, 15 Oct 2024 16:21:56 +0000
Message-ID: <348823.patch.6791d9000cd0@nixpkgs.nixlore.dev>
In-Reply-To: <348823@nixpkgs.nixlore.dev>
References: <348823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348823/commits/6791d9000cd02c966f538c618b1ac0b48445e6b6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-pillow/Pillow/compare/10.4.0...11.0.0

Changelog: https://github.com/python-pillow/Pillow/releases/tag/11.0.0
---
 pkgs/development/python-modules/pillow/default.nix | 14 ++++++--------
 pkgs/development/python-modules/pillow/generic.nix |  2 +-
 2 files changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
index b5257f5101d2..24914c85de42 100644
--- a/pkgs/development/python-modules/pillow/default.nix
+++ b/pkgs/development/python-modules/pillow/default.nix
@@ -35,15 +35,13 @@
 import ./generic.nix (
   rec {
     pname = "pillow";
-    version = "10.4.0";
-    format = "pyproject";
-
-    disabled = pythonOlder "3.8";
+    version = "11.0.0";
+    pyproject = true;
 
     src = fetchPypi {
       pname = "pillow";
       inherit version;
-      hash = "sha256-Fmwc1NJDCbMNYfefSpEUt7IxPXRQkSJ3hV/139fNSgY=";
+      hash = "sha256-crrLrySsAD/qm/+YN9Hu22CIdY1B4QDBVSkwFR9ndzk=";
     };
 
     passthru.tests = {
@@ -57,7 +55,7 @@ import ./generic.nix (
         ;
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "https://python-pillow.org/";
       description = "Friendly PIL fork (Python Imaging Library)";
       longDescription = ''
@@ -66,8 +64,8 @@ import ./generic.nix (
         supports many file formats, and provides powerful image
         processing and graphics capabilities.
       '';
-      license = licenses.hpnd;
-      maintainers = with maintainers; [ prikhi ];
+      license = lib.licenses.hpnd;
+      maintainers = with lib.maintainers; [ prikhi ];
     };
   }
   // args
diff --git a/pkgs/development/python-modules/pillow/generic.nix b/pkgs/development/python-modules/pillow/generic.nix
index 1ecaea6b205d..d91ef4ec92f4 100644
--- a/pkgs/development/python-modules/pillow/generic.nix
+++ b/pkgs/development/python-modules/pillow/generic.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   inherit
     pname
     version
-    format
+    pyproject
     src
     meta
     passthru
