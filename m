From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.mpv: 1.0.4 -> 1.0.6
Date: Sat, 08 Jun 2024 16:59:08 +0000
Message-ID: <318319.patch.9094d8294e9e@nixpkgs.nixlore.dev>
In-Reply-To: <318319@nixpkgs.nixlore.dev>
References: <318319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318319/commits/9094d8294e9eaa4df8ea66cefc2add770cff5ab6
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, add myself as maintainer.
---
 pkgs/development/python-modules/mpv/default.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/mpv/default.nix b/pkgs/development/python-modules/mpv/default.nix
index cda2eaa578e3..9f06f39ac4d4 100644
--- a/pkgs/development/python-modules/mpv/default.nix
+++ b/pkgs/development/python-modules/mpv/default.nix
@@ -1,22 +1,22 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   mpv,
   setuptools,
+  stdenv,
 }:
 
 buildPythonPackage rec {
   pname = "mpv";
-  version = "1.0.4";
+  version = "1.0.6";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "jaseg";
     repo = "python-mpv";
     rev = "v${version}";
-    hash = "sha256-qP5Biw4sTLioAhmMZX+Pemue2PWc3N7afAe38dwJv3U=";
+    hash = "sha256-1axVJ8XXs0ZPgsVux3+6YUm1KttLceZyyHOuUEHIFl4=";
   };
 
   nativeBuildInputs = [ setuptools ];
@@ -33,10 +33,13 @@ buildPythonPackage rec {
   doCheck = false;
   pythonImportsCheck = [ "mpv" ];
 
-  meta = with lib; {
-    description = "A python interface to the mpv media player";
+  meta = {
     homepage = "https://github.com/jaseg/python-mpv";
-    license = licenses.agpl3Plus;
-    maintainers = with maintainers; [ onny ];
+    description = "A python interface to the mpv media player";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [
+      onny
+      AndersonTorres
+    ];
   };
 }
