From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.opentsne: 1.0.1 -> 1.0.2
Date: Tue, 13 Aug 2024 17:01:43 +0000
Message-ID: <334432.patch.3b9a5c7421ce@nixpkgs.nixlore.dev>
In-Reply-To: <334432@nixpkgs.nixlore.dev>
References: <334432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334432/commits/3b9a5c7421ce8fb00803708d48c2a607eb8fce54
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/opentsne/default.nix           | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/opentsne/default.nix b/pkgs/development/python-modules/opentsne/default.nix
index 9dfe9b1ebde3..492d6ee00946 100644
--- a/pkgs/development/python-modules/opentsne/default.nix
+++ b/pkgs/development/python-modules/opentsne/default.nix
@@ -4,38 +4,35 @@
   fetchFromGitHub,
   cython,
   numpy,
-  oldest-supported-numpy,
   scipy,
   scikit-learn,
   pytestCheckHook,
   pythonOlder,
   setuptools,
-  wheel,
 }:
 
 let
   self = buildPythonPackage rec {
     pname = "opentsne";
-    version = "1.0.1";
+    version = "1.0.2";
     pyproject = true;
 
-    disabled = pythonOlder "3.7";
+    disabled = pythonOlder "3.9";
 
     src = fetchFromGitHub {
       owner = "pavlin-policar";
       repo = "openTSNE";
       rev = "refs/tags/v${version}";
-      hash = "sha256-UTfEjjNz1mm5fhyTw9GRlMNURwWlr6kLMjrMngkFV3Y=";
+      hash = "sha256-e1YXF9cdguzcEW0KanIHYlZQiUc+FH8IVOaPshAswco=";
     };
 
-    nativeBuildInputs = [
+    build-system = [
       cython
-      oldest-supported-numpy
+      numpy
       setuptools
-      wheel
     ];
 
-    propagatedBuildInputs = [
+    dependencies = [
       numpy
       scipy
       scikit-learn
