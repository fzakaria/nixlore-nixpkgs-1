From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] python312Packages.langchain-core: refactor
Date: Thu, 04 Apr 2024 21:04:22 +0000
Message-ID: <301647.patch.67f6c7f4c122@nixpkgs.nixlore.dev>
In-Reply-To: <301647@nixpkgs.nixlore.dev>
References: <301647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301647/commits/67f6c7f4c12244e9957b871e8aed1a8be2308df9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-core/default.nix      | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-core/default.nix b/pkgs/development/python-modules/langchain-core/default.nix
index d1a48870d255..42ed23f4f9d8 100644
--- a/pkgs/development/python-modules/langchain-core/default.nix
+++ b/pkgs/development/python-modules/langchain-core/default.nix
@@ -1,13 +1,13 @@
 { lib
+, anyio
 , buildPythonPackage
 , fetchPypi
-, pythonOlder
-, poetry-core
-, anyio
 , jsonpatch
 , langsmith
 , packaging
+, poetry-core
 , pydantic
+, pythonOlder
 , pythonRelaxDepsHook
 , pyyaml
 , requests
@@ -29,14 +29,18 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "langsmith"
+    "packaging"
   ];
 
-  nativeBuildInputs = [
+  build-system = [
     poetry-core
+  ];
+
+  nativeBuildInputs = [
     pythonRelaxDepsHook
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     anyio
     jsonpatch
     langsmith
