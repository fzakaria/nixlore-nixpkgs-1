From: "Jakob Klepp" <jakob.klepp@moonvision.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pre-commit: add setuptools to virtualenv
Date: Wed, 10 Jul 2024 14:50:47 +0000
Message-ID: <326136.patch.7c4ee90ed7de@nixpkgs.nixlore.dev>
In-Reply-To: <326136@nixpkgs.nixlore.dev>
References: <326136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326136/commits/7c4ee90ed7de64ad993965e19ec806876dcf3995
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add setuptools to virtualenv dependency of pre-commit.
Adding pre-commit as a propagatedBuildInput of pre-commit
directly doesn't work since propagation is disabled for
pre-commit https://github.com/NixOS/nixpkgs/pull/235123

Python3.12 no longer ships with distutils. Setuptools
package continues to provide distutils.
https://docs.python.org/3/whatsnew/3.12.html
Many pre-commit jobs require distutils to function.
---
 pkgs/tools/misc/pre-commit/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/pre-commit/default.nix b/pkgs/tools/misc/pre-commit/default.nix
index 0afa9180a47d..8491460dcf90 100644
--- a/pkgs/tools/misc/pre-commit/default.nix
+++ b/pkgs/tools/misc/pre-commit/default.nix
@@ -16,6 +16,11 @@
 }:
 
 with python3Packages;
+let
+  virtualenv-with-setuptools = virtualenv.overrideAttrs (prev: {
+    propagatedBuildInputs = prev.propagatedBuildInputs ++ [setuptools];
+  });
+in
 buildPythonApplication rec {
   pname = "pre-commit";
   version = "3.7.1";
@@ -42,7 +47,7 @@ buildPythonApplication rec {
     nodeenv
     pyyaml
     toml
-    virtualenv
+    virtualenv-with-setuptools
   ];
 
   nativeCheckInputs = [
