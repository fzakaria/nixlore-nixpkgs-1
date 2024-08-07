From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.rapidfuzz: 3.9.5 -> 3.9.6
Date: Wed, 07 Aug 2024 20:08:37 +0000
Message-ID: <333070.patch.92ac5eebfb7a@nixpkgs.nixlore.dev>
In-Reply-To: <333070@nixpkgs.nixlore.dev>
References: <333070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333070/commits/92ac5eebfb7ac4e2a43f9160ef86c6047821e3db
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/maxbachmann/RapidFuzz/compare/refs/tags/v3.9.5...v3.9.6

Changelog: https://github.com/maxbachmann/RapidFuzz/blob/refs/tags/v3.9.6/CHANGELOG.rst
---
 pkgs/development/python-modules/rapidfuzz/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rapidfuzz/default.nix b/pkgs/development/python-modules/rapidfuzz/default.nix
index 4da9eb0bd17d..59c78777a6fe 100644
--- a/pkgs/development/python-modules/rapidfuzz/default.nix
+++ b/pkgs/development/python-modules/rapidfuzz/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "rapidfuzz";
-  version = "3.9.5";
+  version = "3.9.6";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -28,13 +28,13 @@ buildPythonPackage rec {
     owner = "maxbachmann";
     repo = "RapidFuzz";
     rev = "refs/tags/v${version}";
-    hash = "sha256-uoiXUE36FjIzYrcoqVnHF5RpNeYm8Nkied9UzaEGeSY=";
+    hash = "sha256-vO63Zkc2ltgfpAq81qRP5MjQ08GTkJhnfqwLIxP5eEI=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "scikit-build~=0.18.0" "scikit-build" \
-      --replace-fail "Cython >=3.0.10, <3.1.0" "Cython"
+      --replace-fail "Cython >=3.0.11, <3.1.0" "Cython"
   '';
 
   build-system = [
