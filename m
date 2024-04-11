From: "Benjamin Hajdukiewicz" <70604257+katanallama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] visions: allow optional-deps to be overridden
Date: Thu, 11 Apr 2024 13:00:49 +0000
Message-ID: <303350.patch.4e8e04a6ed19@nixpkgs.nixlore.dev>
In-Reply-To: <303350@nixpkgs.nixlore.dev>
References: <303350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303350/commits/4e8e04a6ed19dc6e4bced3550038b0bdd9709e0a
X-GitHub-Login: katanallama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/visions/default.nix        | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/visions/default.nix b/pkgs/development/python-modules/visions/default.nix
index 39a4a88f55ec..efac49b93038 100644
--- a/pkgs/development/python-modules/visions/default.nix
+++ b/pkgs/development/python-modules/visions/default.nix
@@ -14,8 +14,14 @@
 , pydot
 , pygraphviz
 , shapely
-,
 }:
+let
+  optional-dependencies = lib.fix (self: {
+    type-geometry = [ shapely ];
+    type-image-path = [ imagehash pillow ];
+    plotting = [ matplotlib pydot pygraphviz ];
+  });
+in
 buildPythonPackage rec {
   pname = "visions";
   version = "0.7.6";
@@ -26,17 +32,15 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "dylan-profiler";
     repo = "visions";
-    rev =
-      "5fe9dd0c2a5ada0162a005c880bac5296686a5aa"; # no tagged release for 0.7.6
+    rev = "5fe9dd0c2a5ada0162a005c880bac5296686a5aa"; # no tagged release for 0.7.6
     hash = "sha256-SZzDXm+faAvrfSOT0fwwAf9IH7upNybwKxbjw1CrHj8=";
   };
 
   propagatedBuildInputs = [ attrs multimethod networkx numpy pandas ];
 
-  nativeCheckInputs = [ pytestCheckHook imagehash ]
-    ++ passthru.optional-dependencies.type-geometry
-    ++ passthru.optional-dependencies.type-image-path
-    ++ passthru.optional-dependencies.plotting;
+  nativeCheckInputs =
+    [ pytestCheckHook imagehash ]
+    ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
 
   disabledTests = [
     "test_create_spark_session"
@@ -46,11 +50,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "visions" ];
 
-  passthru.optional-dependencies = {
-    type-geometry = [ shapely ];
-    type-image-path = [ imagehash pillow ];
-    plotting = [ matplotlib pydot pygraphviz ];
-  };
+  passthru.optional-dependencies = optional-dependencies;
 
   meta = with lib; {
     description = "Type system for data analysis in Python";
