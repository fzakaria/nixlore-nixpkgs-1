From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.qdrant-client: refactor
Date: Thu, 04 Apr 2024 20:57:34 +0000
Message-ID: <301644.patch.d3477df1ea84@nixpkgs.nixlore.dev>
In-Reply-To: <301644@nixpkgs.nixlore.dev>
References: <301644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301644/commits/d3477df1ea84cab8f759798aff24af415c13c7af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qdrant-client/default.nix  | 26 +++++++++----------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/qdrant-client/default.nix b/pkgs/development/python-modules/qdrant-client/default.nix
index 79cd40c2a2f3..1f919bfcb6df 100644
--- a/pkgs/development/python-modules/qdrant-client/default.nix
+++ b/pkgs/development/python-modules/qdrant-client/default.nix
@@ -1,48 +1,46 @@
 { lib
 , buildPythonPackage
+, fastembed
 , fetchFromGitHub
 , grpcio
 , grpcio-tools
 , httpx
 , numpy
-, pytestCheckHook
 , poetry-core
+, portalocker
 , pydantic
+, pytest-asyncio
+, pytestCheckHook
 , pythonOlder
 , urllib3
-, portalocker
-, fastembed
-# check inputs
-, pytest-asyncio
 }:
 
 buildPythonPackage rec {
   pname = "qdrant-client";
   version = "1.8.2";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "qdrant";
-    repo = pname;
+    repo = "qdrant-client";
     rev = "refs/tags/v${version}";
     hash = "sha256-skPBKSqtwMfm5Tvvhg0pSOsnrf0tfvsUgwxjnUbj3NA=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     poetry-core
   ];
 
-  propagatedBuildInputs = [
-    numpy
-    httpx
+  dependencies = [
     grpcio
-    # typing-extensions
     grpcio-tools
+    httpx
+    numpy
+    portalocker
     pydantic
     urllib3
-    portalocker
   ] ++ httpx.optional-dependencies.http2;
 
   pythonImportsCheck = [
@@ -54,7 +52,7 @@ buildPythonPackage rec {
     pytest-asyncio
   ];
 
-  # tests require network access
+  # Tests require network access
   doCheck = false;
 
   passthru.optional-dependencies = {
