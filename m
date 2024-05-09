From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.todoist-api-python: 2.1.3 -> 2.1.4
Date: Thu, 09 May 2024 15:49:18 +0000
Message-ID: <310358.patch.228dc4659d0d@nixpkgs.nixlore.dev>
In-Reply-To: <310358@nixpkgs.nixlore.dev>
References: <310358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310358/commits/228dc4659d0dd7fd8c15788b5fb8e1a9538d747f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Doist/todoist-api-python/compare/refs/tags/v2.1.3...v2.1.4

Changelog: https://github.com/Doist/todoist-api-python/blob/v2.1.4/CHANGELOG.md
---
 .../todoist-api-python/default.nix            | 22 +++++--------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/todoist-api-python/default.nix b/pkgs/development/python-modules/todoist-api-python/default.nix
index 1c4ff4eafcd8..c5368ec677a0 100644
--- a/pkgs/development/python-modules/todoist-api-python/default.nix
+++ b/pkgs/development/python-modules/todoist-api-python/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   poetry-core,
   pytest-asyncio,
   pytestCheckHook,
@@ -13,30 +12,21 @@
 
 buildPythonPackage rec {
   pname = "todoist-api-python";
-  version = "2.1.3";
-  format = "pyproject";
+  version = "2.1.4";
+  pyproject = true;
 
   disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "Doist";
-    repo = pname;
+    repo = "todoist-api-python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Xi3B/Nl5bMbW0lYwrkEbBgFTEl07YkFyN18kN0WyGyw=";
+    hash = "sha256-CyIruMXz5zpDYUHknyFc4feD2rGQ3V4gifwrEqzFTFU=";
   };
 
-  patches = [
-    # Switch to poetry-core, https://github.com/Doist/todoist-api-python/pull/81
-    (fetchpatch {
-      name = "switch-to-poetry-core.patch";
-      url = "https://github.com/Doist/todoist-api-python/commit/42288e066d2f0c69611ab50cb57ca98b8c6bd1ca.patch";
-      hash = "sha256-yq+VVvjPYywvUn+ydyWVQPkiYPYWe9U6w38G54L2lkE=";
-    })
-  ];
-
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [ requests ];
+  dependencies = [ requests ];
 
   nativeCheckInputs = [
     pytest-asyncio
