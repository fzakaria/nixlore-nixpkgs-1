From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.langchain-aws: relax boto dependency
Date: Wed, 23 Oct 2024 19:05:24 +0000
Message-ID: <350758.patch.171dec98d81f@nixpkgs.nixlore.dev>
In-Reply-To: <350758@nixpkgs.nixlore.dev>
References: <350758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350758/commits/171dec98d81f55f2a6793e10c9b74c7a511d1438
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-aws/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-aws/default.nix b/pkgs/development/python-modules/langchain-aws/default.nix
index 767f2262c287..7e65e82eefeb 100644
--- a/pkgs/development/python-modules/langchain-aws/default.nix
+++ b/pkgs/development/python-modules/langchain-aws/default.nix
@@ -45,6 +45,11 @@ buildPythonPackage rec {
     numpy
   ];
 
+  pythonRelaxDeps = [
+    # Boto @ 1.35 has outstripped the version requirement
+    "boto3"
+  ];
+
   nativeCheckInputs = [
     langchain-standard-tests
     pytest-asyncio
