From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.openapi-core: 0.19.4 -> 0.19.5
Date: Sat, 19 Apr 2025 05:08:52 +0000
Message-ID: <399956.patch.8cb2a73e5d92@nixpkgs.nixlore.dev>
In-Reply-To: <399956@nixpkgs.nixlore.dev>
References: <399956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399956/commits/8cb2a73e5d9243585aa93b1fd6a999ceaeecbfa8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/p1c2u/openapi-core/compare/refs/tags/0.19.4...0.19.5

Changelog: https://github.com/python-openapi/openapi-core/releases/tag/0.19.5
---
 .../python-modules/openapi-core/default.nix           | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/openapi-core/default.nix b/pkgs/development/python-modules/openapi-core/default.nix
index 4d20420e3da9..49191376d940 100644
--- a/pkgs/development/python-modules/openapi-core/default.nix
+++ b/pkgs/development/python-modules/openapi-core/default.nix
@@ -21,7 +21,6 @@
   pytest-aiohttp,
   pytest-cov-stub,
   pytestCheckHook,
-  pythonOlder,
   responses,
   requests,
   starlette,
@@ -31,20 +30,22 @@
 
 buildPythonPackage rec {
   pname = "openapi-core";
-  version = "0.19.4";
+  version = "0.19.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "p1c2u";
     repo = "openapi-core";
     tag = version;
-    hash = "sha256-JvWusDokov8G0UO9oOkGicAI7wYZTnNywbvKMZKQWiQ=";
+    hash = "sha256-Q7Z6bq8TztNm2QLL7g23rOGnXVfiTDjquHAhcSWYlC4=";
   };
 
   build-system = [ poetry-core ];
 
+  pythonRelaxDeps = [
+    "werkzeug"
+  ];
+
   dependencies = [
     isodate
     more-itertools
