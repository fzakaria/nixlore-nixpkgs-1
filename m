From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.python-snap7: refactor
Date: Sun, 17 Nov 2024 09:20:52 +0000
Message-ID: <356671.patch.588693d0dbc0@nixpkgs.nixlore.dev>
In-Reply-To: <356671@nixpkgs.nixlore.dev>
References: <356671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356671/commits/588693d0dbc0a4636b1a4da9f050fd7484d52b3b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-snap7/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-snap7/default.nix b/pkgs/development/python-modules/python-snap7/default.nix
index e1a2ae3dc0c6..eddec7e9001e 100644
--- a/pkgs/development/python-modules/python-snap7/default.nix
+++ b/pkgs/development/python-modules/python-snap7/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   version = "2.0.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "gijzelaerr";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
 
   prePatch = ''
     substituteInPlace snap7/common.py \
-      --replace "lib_location = None" "lib_location = '${snap7}/lib/libsnap7.so'"
+      --replace-fail "lib_location = None" "lib_location = '${snap7}/lib/libsnap7.so'"
   '';
 
   build-system = [ setuptools ];
@@ -38,9 +38,10 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Python wrapper for the snap7 PLC communication library";
-    mainProgram = "snap7-server";
     homepage = "https://github.com/gijzelaerr/python-snap7";
+    changelog = "https://github.com/gijzelaerr/python-snap7/releases/tag/${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ freezeboy ];
+    mainProgram = "snap7-server";
   };
 }
