From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.ollama: move pydantic to dependencies
Date: Mon, 30 Dec 2024 12:49:49 +0000
Message-ID: <369388.patch.922e854dd83c@nixpkgs.nixlore.dev>
In-Reply-To: <369388@nixpkgs.nixlore.dev>
References: <369388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369388/commits/922e854dd83c2a386239796f31e2f86e953ebada
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ollama/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ollama/default.nix b/pkgs/development/python-modules/ollama/default.nix
index be11a601cc26..5d9867a9d718 100644
--- a/pkgs/development/python-modules/ollama/default.nix
+++ b/pkgs/development/python-modules/ollama/default.nix
@@ -35,11 +35,13 @@ buildPythonPackage rec {
 
   build-system = [ poetry-core ];
 
-  dependencies = [ httpx ];
+  dependencies = [
+    httpx
+    pydantic
+  ];
 
   nativeCheckInputs = [
     pillow
-    pydantic
     pytest-asyncio
     pytest-httpserver
     pytestCheckHook
