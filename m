From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aiooncue: 0.3.7 -> 0.3.9
Date: Wed, 05 Feb 2025 08:28:38 +0000
Message-ID: <379536.patch.a8617981232b@nixpkgs.nixlore.dev>
In-Reply-To: <379536@nixpkgs.nixlore.dev>
References: <379536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379536/commits/a8617981232bc54c5e6dd4c1c7dd2579ab2b116f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bdraco/aiooncue/compare/refs/tags/0.3.7...0.3.9

Changelog: https://github.com/bdraco/aiooncue/releases/tag/0.3.9
---
 .../python-modules/aiooncue/default.nix       | 30 +++++++++++--------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/aiooncue/default.nix b/pkgs/development/python-modules/aiooncue/default.nix
index b0500a529925..790d5a952f3f 100644
--- a/pkgs/development/python-modules/aiooncue/default.nix
+++ b/pkgs/development/python-modules/aiooncue/default.nix
@@ -4,38 +4,42 @@
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "aiooncue";
-  version = "0.3.7";
-  format = "setuptools";
+  version = "0.3.9";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "bdraco";
-    repo = pname;
+    repo = "aiooncue";
     tag = version;
-    hash = "sha256-TKOpx+twnG9zj7RcwOn53ebT7eyLOFKyxChp9lCdoU8=";
+    hash = "sha256-0Cdt/rUsl4OMLUTSC8WJXEiwzrhyn7JJIcVE/55LlgU=";
   };
 
-  propagatedBuildInputs = [ aiohttp ];
-
-  # Module doesn't have tests
-  doCheck = false;
-
   postPatch = ''
-    substituteInPlace setup.py \
-      --replace '"pytest-runner",' ""
+    substituteInPlace pyproject.toml \
+      --replace '"setuptools>=75.8.0"' ""
   '';
 
+  build-system = [ setuptools ];
+
+  dependencies = [ aiohttp ];
+
+  # Tests are out-dated
+  doCheck = false;
+
   pythonImportsCheck = [ "aiooncue" ];
 
   meta = with lib; {
     description = "Module to interact with the Kohler Oncue API";
     homepage = "https://github.com/bdraco/aiooncue";
-    license = with licenses; [ asl20 ];
+    changelog = "https://github.com/bdraco/aiooncue/releases/tag/${version}";
+    license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
   };
 }
