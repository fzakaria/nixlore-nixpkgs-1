From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/67] Avoid top-level `with ...;` in pkgs/development/tools/pew/default.nix
Date: Tue, 19 Mar 2024 23:08:10 +0000
Message-ID: <297289.patch.3bf87f295e6d@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/3bf87f295e6d02f67dc31f9eb587da8be680740a
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pew/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/pew/default.nix b/pkgs/development/tools/pew/default.nix
index adcfc0efd4c7..e7e6105d304d 100644
--- a/pkgs/development/tools/pew/default.nix
+++ b/pkgs/development/tools/pew/default.nix
@@ -1,6 +1,13 @@
-{ lib, python3, fetchPypi }:
+{ lib, python3Packages, fetchPypi }:
 
-with python3.pkgs;
+let
+  inherit (python3Packages)
+    buildPythonApplication
+    setuptools
+    virtualenv
+    virtualenv-clone
+    ;
+in
 
 buildPythonApplication rec {
   pname = "pew";
