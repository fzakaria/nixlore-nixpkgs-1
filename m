From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python313Packages.aiobotocore: 2.19.0 -> 2.22.0
Date: Mon, 05 May 2025 23:39:59 +0000
Message-ID: <404517.patch.ba0baadb4267@nixpkgs.nixlore.dev>
In-Reply-To: <404517@nixpkgs.nixlore.dev>
References: <404517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404517/commits/ba0baadb42670c16670c36082bf6fb4b403d8bc1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aio-libs/aiobotocore/compare/refs/tags/2.19.0...refs/tags/2.22.0

Changelog: https://github.com/aio-libs/aiobotocore/blob/2.22.0/CHANGES.rst
---
 .../development/python-modules/aiobotocore/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/aiobotocore/default.nix b/pkgs/development/python-modules/aiobotocore/default.nix
index 75cbc510ccf0..b0d435e2efa0 100644
--- a/pkgs/development/python-modules/aiobotocore/default.nix
+++ b/pkgs/development/python-modules/aiobotocore/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   aiohttp,
   aioitertools,
   botocore,
@@ -24,16 +23,14 @@
 
 buildPythonPackage rec {
   pname = "aiobotocore";
-  version = "2.19.0";
+  version = "2.22.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "aiobotocore";
     tag = version;
-    hash = "sha256-8wtWIkGja4zb2OoYALH9hTR6i90sIjIjYWTUulfYIYA=";
+    hash = "sha256-Zzwj0osXqWSCWsuxlpiqpptzjLhFwlqfXqiWMP7CgXg=";
   };
 
   # Relax version constraints: aiobotocore works with newer botocore versions
@@ -75,7 +72,6 @@ buildPythonPackage rec {
     # Test requires network access
     "tests/test_version.py"
     # Test not compatible with latest moto
-    "tests/boto_tests/unit/test_eventstream.py"
     "tests/python3.8/test_eventstreams.py"
     "tests/test_basic_s3.py"
     "tests/test_batch.py"
@@ -94,7 +90,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python client for amazon services";
     homepage = "https://github.com/aio-libs/aiobotocore";
-    changelog = "https://github.com/aio-libs/aiobotocore/releases/tag/${src.tag}";
+    changelog = "https://github.com/aio-libs/aiobotocore/blob/${src.tag}/CHANGES.rst";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ teh ];
   };
