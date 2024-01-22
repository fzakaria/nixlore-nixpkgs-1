From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python311Packages.githubkit: 0.10.7 -> 0.11.0
Date: Mon, 22 Jan 2024 09:22:02 +0000
Message-ID: <282843.patch.fb2e36252a37@nixpkgs.nixlore.dev>
In-Reply-To: <282843@nixpkgs.nixlore.dev>
References: <282843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282843/commits/fb2e36252a37c9d3ab324a7e80ba0def895b10e1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: yanyongyu/githubkit@refs/tags/v0.10.7...v0.11.0

Changelog: https://github.com/yanyongyu/githubkit/releases/tag/v0.11.0
---
 .../python-modules/githubkit/default.nix      | 36 +++++++++++++++----
 1 file changed, 30 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/githubkit/default.nix b/pkgs/development/python-modules/githubkit/default.nix
index 1a1a019c36d1..8d8fd8cd6e32 100644
--- a/pkgs/development/python-modules/githubkit/default.nix
+++ b/pkgs/development/python-modules/githubkit/default.nix
@@ -1,32 +1,42 @@
 { lib
 , anyio
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
+, hishel
 , httpx
 , poetry-core
 , pydantic
 , pyjwt
+, pytestCheckHook
 , pythonOlder
 , typing-extensions
 }:
 
 buildPythonPackage rec {
   pname = "githubkit";
-  version = "0.10.7";
+  version = "0.11.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-sKikL+761mBP7j+qugHKDQ0hVXT51FV8FYbB3ZJtweA=";
+  src = fetchFromGitHub {
+    owner = "yanyongyu";
+    repo = "githubkit";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-o7u/C9Ylw903Hat4xZdb0YYVtXKSu2WljD9uiLQeFIU=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "--cov=githubkit --cov-append --cov-report=term-missing" ""
+  '';
+
   nativeBuildInputs = [
     poetry-core
   ];
 
   propagatedBuildInputs = [
+    hishel
     httpx
     pydantic
     typing-extensions
@@ -48,14 +58,28 @@ buildPythonPackage rec {
     ];
     auth = [
       anyio
-      pyjwt  
+      pyjwt
     ];
   };
 
+  nativeCheckInputs = [
+    pytestCheckHook
+  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
+
   pythonImportsCheck = [
     "githubkit"
   ];
 
+  disabledTests = [
+    # Tests require network access
+    "test_graphql"
+    "test_async_graphql"
+    "test_call"
+    "test_async_call"
+    "test_versioned_call"
+    "test_versioned_async_call"
+  ];
+
   meta = {
     description = "GitHub SDK for Python";
     homepage = "https://github.com/yanyongyu/githubkit";
