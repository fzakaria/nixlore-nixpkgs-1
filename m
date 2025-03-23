From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pytest-docker-tools: 3.1.3 -> 3.1.9
Date: Sun, 23 Mar 2025 13:46:10 +0000
Message-ID: <392386.patch.a4b2908bc674@nixpkgs.nixlore.dev>
In-Reply-To: <392386@nixpkgs.nixlore.dev>
References: <392386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392386/commits/a4b2908bc6740fe978a4c6c1a09da215e6c4d4f1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Jc2k/pytest-docker-tools/compare/refs/tags/v3.1.3...v3.1.9

Changelog: https://github.com/Jc2k/pytest-docker-tools/releases/tag/3.1.9
---
 .../pytest-docker-tools/default.nix           | 22 +++++--------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-docker-tools/default.nix b/pkgs/development/python-modules/pytest-docker-tools/default.nix
index 309db021c297..4462dde07535 100644
--- a/pkgs/development/python-modules/pytest-docker-tools/default.nix
+++ b/pkgs/development/python-modules/pytest-docker-tools/default.nix
@@ -3,37 +3,27 @@
   buildPythonPackage,
   docker,
   fetchFromGitHub,
-  fetchpatch,
-  poetry-core,
   pytest,
   pytestCheckHook,
   pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pytest-docker-tools";
-  version = "3.1.3";
+  version = "3.1.9";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "Jc2k";
     repo = "pytest-docker-tools";
-    tag = version;
-    hash = "sha256-6F3aSUyDlBBYG1kwOQvey7rujDdK83uJ3Q1dr8Uo1pw=";
+    tag = "v${version}";
+    hash = "sha256-WYfgO7Ch1hCj9cE43jgI+2JEwDOzNvuMtkVV3PdMiBs=";
   };
 
-  patches = [
-    # Switch to poetry-core, https://github.com/Jc2k/pytest-docker-tools/pull/48
-    (fetchpatch {
-      name = "switch-poetry-core.patch";
-      url = "https://github.com/Jc2k/pytest-docker-tools/pull/48/commits/a655e4a32b075e06e89dd907b06bc4ad90703988.patch";
-      hash = "sha256-CwCBld7p+bqBfxV9IyxcCvfxXfnUSzCLF2m0ZduIqkU=";
-    })
-  ];
-
-  build-system = [ poetry-core ];
+  build-system = [ setuptools ];
 
   buildInputs = [ pytest ];
 
