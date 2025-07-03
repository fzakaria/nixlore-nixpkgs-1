From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.firedrake: 2025.04.1->2025.04.2
Date: Thu, 03 Jul 2025 15:45:17 +0000
Message-ID: <422129.patch.5535684eb8b1@nixpkgs.nixlore.dev>
In-Reply-To: <422129@nixpkgs.nixlore.dev>
References: <422129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422129/commits/5535684eb8b145d55feff696e848399d03809acb
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/firedrakeproject/firedrake/compare/2025.4.1...2025.4.2
Changelog: https://github.com/firedrakeproject/firedrake/releases/tag/2025.4.2
---
 pkgs/development/python-modules/firedrake/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/firedrake/default.nix b/pkgs/development/python-modules/firedrake/default.nix
index 9318a4c8bd1d..93dba808c5ca 100644
--- a/pkgs/development/python-modules/firedrake/default.nix
+++ b/pkgs/development/python-modules/firedrake/default.nix
@@ -57,21 +57,21 @@ let
 in
 buildPythonPackage rec {
   pname = "firedrake";
-  version = "2025.4.1";
+  version = "2025.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "firedrakeproject";
     repo = "firedrake";
     tag = version;
-    hash = "sha256-p/yquIKWynGY7UESDNBCf1cM8zpy8beuuRxSrSMvj7c=";
+    hash = "sha256-bAGmXoHPAdMYJMMQYVq98LYro1Vd+o9pfvXC3BsQUf0=";
   };
 
   postPatch =
     # relax build-dependency petsc4py
     ''
       substituteInPlace pyproject.toml --replace-fail \
-        "petsc4py==3.23.3" "petsc4py"
+        "petsc4py==3.23.4" "petsc4py"
     ''
     + lib.optionalString stdenv.hostPlatform.isLinux ''
       substituteInPlace firedrake/petsc.py --replace-fail \
