From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/22] python313Packages.atopile: 0.8.2 -> 0.9.0
Date: Wed, 26 Mar 2025 01:31:28 +0000
Message-ID: <393261.patch.8a90e3c12533@nixpkgs.nixlore.dev>
In-Reply-To: <393261@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261/commits/8a90e3c12533de49b712d12f201a71e6ee65b56f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/atopile/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
index cffb66ce64c8..8c7131e1e6ac 100644
--- a/pkgs/development/python-modules/atopile/default.nix
+++ b/pkgs/development/python-modules/atopile/default.nix
@@ -43,6 +43,7 @@
   shapely,
   typer,
   urllib3,
+  zstd,
   pythonOlder,
 
   # tests
@@ -54,7 +55,7 @@
 
 buildPythonPackage rec {
   pname = "atopile";
-  version = "0.8.2";
+  version = "0.9.0";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -63,7 +64,7 @@ buildPythonPackage rec {
     owner = "atopile";
     repo = "atopile";
     tag = "v${version}";
-    hash = "sha256-NnaPXNJAwLF9Q/5qqbZoz4nxfOIjnO5nefC7NnHZeWw=";
+    hash = "sha256-kmoOP9Dp3wBiabq022uKnN/UtpBfH6oSUOd0HC2f0I0=";
   };
 
   build-system = [
@@ -113,12 +114,14 @@ buildPythonPackage rec {
     shapely
     typer
     urllib3
+    zstd
   ];
 
   pythonRelaxDeps = [
     "black"
     "rich"
     "psutil"
+    "zstd"
   ];
 
   postPatch = ''
