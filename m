From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.weaviate-client: 4.9.3 -> 4.9.4
Date: Sun, 08 Dec 2024 06:20:01 +0000
Message-ID: <363077.patch.36306257be64@nixpkgs.nixlore.dev>
In-Reply-To: <363077@nixpkgs.nixlore.dev>
References: <363077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363077/commits/36306257be64ae6c632462b0d711d6518c7fd21c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b079cadebca9a83a04b744c6ae3095553f248f56)
---
 .../python-modules/weaviate-client/default.nix            | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/weaviate-client/default.nix b/pkgs/development/python-modules/weaviate-client/default.nix
index 46e350bc7e25..58cefeb5bef7 100644
--- a/pkgs/development/python-modules/weaviate-client/default.nix
+++ b/pkgs/development/python-modules/weaviate-client/default.nix
@@ -26,16 +26,16 @@
 
 buildPythonPackage rec {
   pname = "weaviate-client";
-  version = "4.9.3";
+  version = "4.9.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.12";
 
   src = fetchFromGitHub {
     owner = "weaviate";
     repo = "weaviate-python-client";
     rev = "refs/tags/v${version}";
-    hash = "sha256-F5vU5JKAOztoJwTe+OL3QKHbuhbbXL5WMia2AYrkRS0=";
+    hash = "sha256-lKb8oxWK8y73zPpPJVX25MYBa6C9n96ZkGxLm3Z9r9U=";
   };
 
   pythonRelaxDeps = [
@@ -67,7 +67,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytest-httpserver
     pytest-asyncio
-    pytestCheckHook # pytestCheckHook won't work
+    pytestCheckHook
   ];
 
   preCheck = ''
