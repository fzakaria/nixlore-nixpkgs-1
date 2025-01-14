From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.sphinx-autodoc-typehints: 2.5.0 -> 3.0.0
Date: Tue, 14 Jan 2025 16:22:37 +0000
Message-ID: <373768.patch.2e274f2e4fd5@nixpkgs.nixlore.dev>
In-Reply-To: <373768@nixpkgs.nixlore.dev>
References: <373768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373768/commits/2e274f2e4fd525b29d4b76d63d7da5d1b65bc6a1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tox-dev/sphinx-autodoc-typehints/releases/tag/3.0.0
---
 .../sphinx-autodoc-typehints/default.nix            | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-autodoc-typehints/default.nix b/pkgs/development/python-modules/sphinx-autodoc-typehints/default.nix
index 51f67fb4a0ad..2fa642d0b7ba 100644
--- a/pkgs/development/python-modules/sphinx-autodoc-typehints/default.nix
+++ b/pkgs/development/python-modules/sphinx-autodoc-typehints/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   hatch-vcs,
   hatchling,
   pythonOlder,
@@ -11,7 +11,7 @@
 
 let
   pname = "sphinx-autodoc-typehints";
-  version = "2.5.0";
+  version = "3.0.0";
 in
 
 buildPythonPackage {
@@ -20,10 +20,11 @@ buildPythonPackage {
 
   disabled = pythonOlder "3.7";
 
-  src = fetchPypi {
-    pname = "sphinx_autodoc_typehints";
-    inherit version;
-    hash = "sha256-JZ4QJrIY1WPXJ0P0F/zCWQapYUiX/jf5G9jX1Y90jDs=";
+  src = fetchFromGitHub {
+    owner = "tox-dev";
+    repo = "sphinx-autodoc-typehints";
+    tag = version;
+    hash = "sha256-v7gXUnSfp2TDljgG5z5PmY0Bewv9R8ZEzVH6epP/LBk=";
   };
 
   pythonRelaxDeps = [ "sphinx" ];
