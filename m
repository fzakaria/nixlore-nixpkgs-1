From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.instructor: 1.6.4 -> 1.7.2
Date: Wed, 08 Jan 2025 09:13:58 +0000
Message-ID: <372075.patch.4e8d1afd23dd@nixpkgs.nixlore.dev>
In-Reply-To: <372075@nixpkgs.nixlore.dev>
References: <372075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372075/commits/4e8d1afd23dd3f476b6cec99f17a3e96c983ec8c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jxnl/instructor/releases/tag/1.7.2
---
 .../python-modules/instructor/default.nix     | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/instructor/default.nix b/pkgs/development/python-modules/instructor/default.nix
index e2427cec22a3..ee3ae0d6ede3 100644
--- a/pkgs/development/python-modules/instructor/default.nix
+++ b/pkgs/development/python-modules/instructor/default.nix
@@ -2,9 +2,10 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonOlder,
 
   # build-system
-  poetry-core,
+  hatchling,
 
   # dependencies
   aiohttp,
@@ -30,24 +31,19 @@
 
 buildPythonPackage rec {
   pname = "instructor";
-  version = "1.6.4";
+  version = "1.7.2";
   pyproject = true;
 
+  disabled = pythonOlder "3.9";
+
   src = fetchFromGitHub {
     owner = "jxnl";
     repo = "instructor";
     tag = version;
-    hash = "sha256-iPTZFXypcpO+PkcJHTdpkpiIU589XPcy+aNO/JqASCQ=";
+    hash = "sha256-65qNalbcg9MR5QhUJeutp3Y2Uox7cKX+ffo21LACeXE=";
   };
 
-  pythonRelaxDeps = [
-    "docstring-parser"
-    "jiter"
-    "pydantic"
-    "tenacity"
-  ];
-
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     aiohttp
@@ -91,7 +87,6 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    broken = lib.versionOlder pydantic.version "2"; # ImportError: cannot import name 'TypeAdapter' from 'pydantic'
     description = "Structured outputs for llm";
     homepage = "https://github.com/jxnl/instructor";
     changelog = "https://github.com/jxnl/instructor/releases/tag/${version}";
