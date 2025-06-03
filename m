From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.langchain-tests: 0.3.19 -> 0.3.20
Date: Tue, 03 Jun 2025 17:02:21 +0000
Message-ID: <413651.patch.5bfefc51d99f@nixpkgs.nixlore.dev>
In-Reply-To: <413651@nixpkgs.nixlore.dev>
References: <413651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413651/commits/5bfefc51d99f79cd3ea2364dc718ea4a623d20ac
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-tests%3D%3D0.3.20

diff: https://github.com/langchain-ai/langchain/compare/langchain-tests%3D%3D0.3.19...langchain-tests%3D%3D0.3.20
---
 .../python-modules/langchain-tests/default.nix       | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-tests/default.nix b/pkgs/development/python-modules/langchain-tests/default.nix
index 7c6bb1762386..2b3862edd3ee 100644
--- a/pkgs/development/python-modules/langchain-tests/default.nix
+++ b/pkgs/development/python-modules/langchain-tests/default.nix
@@ -10,6 +10,10 @@
   httpx,
   langchain-core,
   syrupy,
+  pytest-benchmark,
+  pytest-codspeed,
+  pytest-recording,
+  vcrpy,
 
   # buildInputs
   pytest,
@@ -26,14 +30,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-tests";
-  version = "0.3.19";
+  version = "0.3.20";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-tests==${version}";
-    hash = "sha256-DSTngWRFseJ6kSAY7Lxxkh77QFr0jhHxG3mH89QmdxA=";
+    hash = "sha256-RMuxWA/n8d71FReFKO3Y/5P0MYk4aZ5WU2/TRxf9UuE=";
   };
 
   sourceRoot = "${src.name}/libs/standard-tests";
@@ -51,8 +55,12 @@ buildPythonPackage rec {
     httpx
     langchain-core
     pytest-asyncio
+    pytest-benchmark
+    pytest-codspeed
+    pytest-recording
     pytest-socket
     syrupy
+    vcrpy
   ];
 
   buildInputs = [ pytest ];
