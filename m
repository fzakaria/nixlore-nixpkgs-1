From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.eq3btsmart: 1.4.1 -> 2.0.0
Date: Wed, 04 Dec 2024 01:51:52 +0000
Message-ID: <361625.patch.bed09def8730@nixpkgs.nixlore.dev>
In-Reply-To: <361625@nixpkgs.nixlore.dev>
References: <361625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361625/commits/bed09def8730445e2dd8fae17216ec73402c26c5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/EuleMitKeule/eq3btsmart/compare/refs/tags/1.4.1...2.0.0

Changelog: https://github.com/EuleMitKeule/eq3btsmart/releases/tag/2.0.0
---
 .../python-modules/eq3btsmart/default.nix           | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/eq3btsmart/default.nix b/pkgs/development/python-modules/eq3btsmart/default.nix
index f194e06c5131..8f05fafe4244 100644
--- a/pkgs/development/python-modules/eq3btsmart/default.nix
+++ b/pkgs/development/python-modules/eq3btsmart/default.nix
@@ -2,31 +2,32 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
   bleak,
-  construct,
   construct-typing,
   pytest-asyncio,
   pytestCheckHook,
+  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "eq3btsmart";
-  version = "1.4.1";
+  version = "2.0.0";
   pyproject = true;
 
+  disabled = pythonOlder "3.12";
+
   src = fetchFromGitHub {
     owner = "EuleMitKeule";
     repo = "eq3btsmart";
     rev = "refs/tags/${version}";
-    hash = "sha256-FRnCnSMtsiZ1AbZOMwO/I5UoFWP0xAFqRZsnrHG9WJA=";
+    hash = "sha256-30ULuK3uAb3Bc1AoCyol+TL/gcSh5hn7t+Ys7JA9faQ=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ setuptools ];
 
   dependencies = [
     bleak
-    construct
     construct-typing
   ];
 
