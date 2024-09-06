From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.langchain-core: 0.2.37 -> 0.2.38
Date: Fri, 06 Sep 2024 11:02:18 +0000
Message-ID: <340049.patch.10c750a91846@nixpkgs.nixlore.dev>
In-Reply-To: <340049@nixpkgs.nixlore.dev>
References: <340049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340049/commits/10c750a9184687673ec60a7d602ba7d5ab9a628c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/langchain-ai/langchain/compare/refs/tags/langchain-core==0.2.37...0.2.38

Changelog: https://github.com/langchain-ai/langchain/releases/tag/v0.2.38
---
 .../python-modules/langchain-core/default.nix | 31 ++++++++++++-------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-core/default.nix b/pkgs/development/python-modules/langchain-core/default.nix
index 2ade17e754a7..4fa5de47893e 100644
--- a/pkgs/development/python-modules/langchain-core/default.nix
+++ b/pkgs/development/python-modules/langchain-core/default.nix
@@ -3,38 +3,45 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  freezegun,
-  grandalf,
-  httpx,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
   jsonpatch,
   langsmith,
-  numpy,
   packaging,
-  poetry-core,
+  pyyaml,
+  tenacity,
+
+  # optional-dependencies
   pydantic,
+
+  # tests
+  freezegun,
+  grandalf,
+  httpx,
+  numpy,
   pytest-asyncio,
   pytest-mock,
   pytest-xdist,
   pytestCheckHook,
-  pythonOlder,
-  pyyaml,
   syrupy,
-  tenacity,
+
+  # passthru
   writeScript,
 }:
 
 buildPythonPackage rec {
   pname = "langchain-core";
-  version = "0.2.37";
+  version = "0.2.38";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     rev = "refs/tags/langchain-core==${version}";
-    hash = "sha256-An2ApN0pgCrQjqu9XPFfPyPvWx0+6JnUkGPrcD0/3kg=";
+    hash = "sha256-3nRirzQe5KCVoeJ29fYelYuOD6r4adJof4NXreyfrzY=";
   };
 
   sourceRoot = "${src.name}/libs/core";
