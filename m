From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.shapely: 2.0.6 -> 2.0.7
Date: Wed, 19 Feb 2025 20:26:34 +0000
Message-ID: <383474.patch.3817270aca40@nixpkgs.nixlore.dev>
In-Reply-To: <383474@nixpkgs.nixlore.dev>
References: <383474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383474/commits/3817270aca4068e39be2076a12a17d004cc51efe
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shapely/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/shapely/default.nix b/pkgs/development/python-modules/shapely/default.nix
index aad521182c22..a2ac95be3a29 100644
--- a/pkgs/development/python-modules/shapely/default.nix
+++ b/pkgs/development/python-modules/shapely/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchPypi,
-  fetchpatch,
   pytestCheckHook,
   pythonOlder,
 
@@ -17,24 +16,16 @@
 
 buildPythonPackage rec {
   pname = "shapely";
-  version = "2.0.6";
+  version = "2.0.7";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-mX9hWbFIQFnsI5ysqlNGf9i1Vk2r4YbNhKwpRGY7C/Y=";
+    hash = "sha256-KP4pl6q5qdwCbcajVdBOhYQVRrKl0jLtlT4zIauVjuU=";
   };
 
-  patches = [
-    # fixes build error with GCC 14
-    (fetchpatch {
-      url = "https://github.com/shapely/shapely/commit/05455886750680728dc751dc5888cd02086d908e.patch";
-      hash = "sha256-YnmiWFfjHHFZCxrmabBINM4phqfLQ+6xEc30EoV5d98=";
-    })
-  ];
-
   nativeBuildInputs = [
     cython
     geos # for geos-config
