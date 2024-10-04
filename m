From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnulib: 20231109 -> 20241001
Date: Fri, 04 Oct 2024 06:44:41 +0000
Message-ID: <346349.patch.36bf361cc562@nixpkgs.nixlore.dev>
In-Reply-To: <346349@nixpkgs.nixlore.dev>
References: <346349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346349/commits/36bf361cc5626f19df16e85cf80bbda2663d8a7e
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit: https://git.savannah.gnu.org/cgit/gnulib.git/commit/?h=stable-202407&id=0a01f6737dc5666c730bdfe6a038da53a4156cc2

Changed to fetchgit as fetchFromSavannah is not working
Link: https://github.com/NixOS/nixpkgs/issues/346264#issuecomment-2392815652
---
 pkgs/development/tools/gnulib/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/gnulib/default.nix b/pkgs/development/tools/gnulib/default.nix
index 1a5f173317d1..42159a21cd91 100644
--- a/pkgs/development/tools/gnulib/default.nix
+++ b/pkgs/development/tools/gnulib/default.nix
@@ -1,13 +1,13 @@
-{ lib, stdenv, fetchFromSavannah, python3, perl }:
+{ lib, stdenv, fetchgit, python3, perl }:
 
 stdenv.mkDerivation rec {
   pname = "gnulib";
-  version = "20231109";
+  version = "20241001";
 
-  src = fetchFromSavannah {
-    repo = "gnulib";
-    rev = "2dd1a7984c6b3e6056cef7e3f9933e0039c21634";
-    hash = "sha256-QtWf3mljEnr0TTogkoKN63Y5HTm14A2e/sIXX3xe2SE=";
+  src = fetchgit {
+    url = "https://git.savannah.gnu.org/git/gnulib.git";
+    rev = "0a01f6737dc5666c730bdfe6a038da53a4156cc2";
+    hash = "sha256-kbmXnXXoaTPGwjUJvnHWCQFS2KGQ9fsjIyloNmkKdc4=";
   };
 
   postPatch = ''
