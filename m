From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pluthon: 0.5.3 -> 1.0.0
Date: Wed, 31 Jul 2024 16:52:18 +0000
Message-ID: <331332.patch.6a295ece91bd@nixpkgs.nixlore.dev>
In-Reply-To: <331332@nixpkgs.nixlore.dev>
References: <331332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331332/commits/6a295ece91bdc591b5a71a371cc918e5fc464981
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pluthon/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pluthon/default.nix b/pkgs/development/python-modules/pluthon/default.nix
index 3467d9b21314..21994bd0817e 100644
--- a/pkgs/development/python-modules/pluthon/default.nix
+++ b/pkgs/development/python-modules/pluthon/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch2,
   buildPythonPackage,
   setuptools,
   pythonOlder,
@@ -13,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "pluthon";
-  version = "0.5.3";
+  version = "1.0.0";
 
   format = "pyproject";
 
@@ -21,18 +20,9 @@ buildPythonPackage rec {
     owner = "OpShin";
     repo = "pluthon";
     rev = version;
-    hash = "sha256-pX/XPZJQZaSY06nLLEvhf+1LEqYG3CdgPV/3Q6XOzTs=";
+    hash = "sha256-IYpkb/RXRu53HoeVKik7Jog5FyXwrWItrxSla9dN0s4=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      name = "pluthon-bump-uplc.patch";
-      # https://github.com/OpShin/pluthon/pull/21
-      url = "https://github.com/OpShin/pluthon/commit/4b0a40223f253643056cab12231264c5beffc666.patch?full_index=1";
-      hash = "sha256-dO9JaIpkugZFKsr3Hd0cFCy7K+cmf77UfrdkZ+sGQtA=";
-    })
-  ];
-
   propagatedBuildInputs = [
     setuptools
     uplc
