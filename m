From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pylance: 0.23.2 -> 0.24.0
Date: Sun, 09 Mar 2025 15:08:14 +0000
Message-ID: <388444.patch.232bc5a6c232@nixpkgs.nixlore.dev>
In-Reply-To: <388444@nixpkgs.nixlore.dev>
References: <388444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388444/commits/232bc5a6c2324609a95d4c4e288a6ac43ac9989e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lancedb/lance/compare/refs/tags/v0.23.2...v0.24.0

Changelog: https://github.com/lancedb/lance/releases/tag/v0.24.0
---
 pkgs/development/python-modules/pylance/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pylance/default.nix b/pkgs/development/python-modules/pylance/default.nix
index 9df9cc6b259a..c75bdcb643b1 100644
--- a/pkgs/development/python-modules/pylance/default.nix
+++ b/pkgs/development/python-modules/pylance/default.nix
@@ -27,21 +27,18 @@
   polars,
   pytestCheckHook,
   tqdm,
-
-  # passthru
-  nix-update-script,
 }:
 
 buildPythonPackage rec {
   pname = "pylance";
-  version = "0.23.2";
+  version = "0.24.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lancedb";
     repo = "lance";
     tag = "v${version}";
-    hash = "sha256-HVT/39zhcviVkF6dKM+ZIy7vGW6tOWEBUXTEIuFaVno=";
+    hash = "sha256-tzz+Zww6/owkcFhHBt8+2cvouCeqdspuv6Gy7HpZTP0=";
   };
 
   sourceRoot = "${src.name}/python";
@@ -53,7 +50,7 @@ buildPythonPackage rec {
       src
       sourceRoot
       ;
-    hash = "sha256-H5Z6YgaSfRrRPGZVbgNWxcFboS1I65p+08c1VgaL+lE=";
+    hash = "sha256-7GN4iAQMvqZkK5kjBMrNa8Q6fETW0HDZklSQGye+Huc=";
   };
 
   nativeBuildInputs = [
@@ -122,8 +119,6 @@ buildPythonPackage rec {
       "test_iter_over_dataset_fixed_size_lists"
     ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Python wrapper for Lance columnar format";
     homepage = "https://github.com/lancedb/lance";
