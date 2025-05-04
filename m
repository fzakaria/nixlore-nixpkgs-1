From: "sarahec" <sarahec@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.langchain-tests: 0.3.17 -> 0.3.19
Date: Sun, 04 May 2025 22:23:08 +0000
Message-ID: <404232.patch.e5087a4daeb9@nixpkgs.nixlore.dev>
In-Reply-To: <404232@nixpkgs.nixlore.dev>
References: <404232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404232/commits/e5087a4daeb98f4d54bb5557e7106eb3a75fd482
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/langchain-ai/langchain/compare/langchain-tests%3D%3D0.3.17...langchain-tests%3D%3D0.3.19
---
 .../python-modules/langchain-tests/default.nix     | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-tests/default.nix b/pkgs/development/python-modules/langchain-tests/default.nix
index 77ef7dcac9f3..31229ae3484e 100644
--- a/pkgs/development/python-modules/langchain-tests/default.nix
+++ b/pkgs/development/python-modules/langchain-tests/default.nix
@@ -19,18 +19,21 @@
   pytest-asyncio,
   pytest-socket,
   pytestCheckHook,
+
+  # passthru
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
   pname = "langchain-tests";
-  version = "0.3.17";
+  version = "0.3.19";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-tests==${version}";
-    hash = "sha256-jhdCpZsRvCxDIfaZpdqAdx+rxJTU6QHDgNKc4w7XmR8=";
+    hash = "sha256-DSTngWRFseJ6kSAY7Lxxkh77QFr0jhHxG3mH89QmdxA=";
   };
 
   sourceRoot = "${src.name}/libs/standard-tests";
@@ -62,7 +65,12 @@ buildPythonPackage rec {
   ];
 
   passthru = {
-    inherit (langchain-core) updateScript;
+    passthru.updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "langchain-tests==([0-9.]+)"
+      ];
+    };
   };
 
   meta = {
