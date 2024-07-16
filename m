From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pytensor: 2.25.1 -> 2.25.2
Date: Tue, 16 Jul 2024 06:09:35 +0000
Message-ID: <327569.patch.ca919544d344@nixpkgs.nixlore.dev>
In-Reply-To: <327569@nixpkgs.nixlore.dev>
References: <327569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327569/commits/ca919544d3444004ebad346808e750e24a4bbcb1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/pymc-devs/pytensor/compare/rel-2.25.1...rel-2.25.2

Changelog: https://github.com/pymc-devs/pytensor/releases/tag/rel-2.25.2
---
 pkgs/development/python-modules/pytensor/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
index 171f71dfbe8b..8bdbd027a7c8 100644
--- a/pkgs/development/python-modules/pytensor/default.nix
+++ b/pkgs/development/python-modules/pytensor/default.nix
@@ -28,7 +28,7 @@
 
 buildPythonPackage rec {
   pname = "pytensor";
-  version = "2.25.1";
+  version = "2.25.2";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -37,14 +37,9 @@ buildPythonPackage rec {
     owner = "pymc-devs";
     repo = "pytensor";
     rev = "refs/tags/rel-${version}";
-    hash = "sha256-Z0PQtuADqXiVnDcLoy+R5Mrg6KMGWILbLdMM5fNBqaM=";
+    hash = "sha256-+82zQtC20Q2u3/ujnt8UfmK4oYCpH6Eo2TTlk2g3z+s=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace "versioneer[toml]==0.28" "versioneer[toml]"
-  '';
-
   pythonRelaxDeps = [
     "scipy"
   ];
