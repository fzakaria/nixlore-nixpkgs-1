From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pytensor: 2.25.2 -> 2.25.3
Date: Wed, 21 Aug 2024 11:53:56 +0000
Message-ID: <336314.patch.0c74484a51f5@nixpkgs.nixlore.dev>
In-Reply-To: <336314@nixpkgs.nixlore.dev>
References: <336314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336314/commits/0c74484a51f5c5ab396eeb962f7117de8ea38f03
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pymc-devs/pytensor/compare/refs/tags/rel-2.25.2...rel-2.25.3

Changelog: https://github.com/pymc-devs/pytensor/releases
---
 .../development/python-modules/pytensor/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
index 8bdbd027a7c8..e6a434532633 100644
--- a/pkgs/development/python-modules/pytensor/default.nix
+++ b/pkgs/development/python-modules/pytensor/default.nix
@@ -24,11 +24,13 @@
   pytestCheckHook,
   pythonOlder,
   tensorflow-probability,
+
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
   pname = "pytensor";
-  version = "2.25.2";
+  version = "2.25.3";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -37,7 +39,7 @@ buildPythonPackage rec {
     owner = "pymc-devs";
     repo = "pytensor";
     rev = "refs/tags/rel-${version}";
-    hash = "sha256-+82zQtC20Q2u3/ujnt8UfmK4oYCpH6Eo2TTlk2g3z+s=";
+    hash = "sha256-m0Fngbvt/N95/1moc8PW1KU/yfRE/NC+1d0Ste7V8HU=";
   };
 
   pythonRelaxDeps = [
@@ -90,6 +92,13 @@ buildPythonPackage rec {
     "tests/sparse/sandbox/"
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "rel-(.+)"
+    ];
+  };
+
   meta = {
     description = "Python library to define, optimize, and efficiently evaluate mathematical expressions involving multi-dimensional arrays";
     mainProgram = "pytensor-cache";
