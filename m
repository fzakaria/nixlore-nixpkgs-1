From: "Palmer Cox" <p@lmercox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hypercorn: 0.16.0 -> 0.17.3
Date: Thu, 16 Jan 2025 06:39:51 +0000
Message-ID: <374235.patch.5fa6fba16f38@nixpkgs.nixlore.dev>
In-Reply-To: <374235@nixpkgs.nixlore.dev>
References: <374235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374235/commits/5fa6fba16f3898e1e61868b119ef079b49fa1281
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pgjones/hypercorn/blob/0.17.3/CHANGELOG.rs

Co-Authored-By: Martin Weinelt <hexa@darmstadt.ccc.de>
---
 .../python-modules/hypercorn/default.nix      | 29 ++++++++++++-------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/hypercorn/default.nix b/pkgs/development/python-modules/hypercorn/default.nix
index 2ac0cb8e381a..26c134aa5e30 100644
--- a/pkgs/development/python-modules/hypercorn/default.nix
+++ b/pkgs/development/python-modules/hypercorn/default.nix
@@ -3,10 +3,13 @@
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
-  exceptiongroup,
+  aioquic,
   h11,
   h2,
+  httpx,
   priority,
+  trio,
+  uvloop,
   wsproto,
   poetry-core,
   pytest-asyncio,
@@ -16,16 +19,16 @@
 
 buildPythonPackage rec {
   pname = "hypercorn";
-  version = "0.16.0";
-  format = "pyproject";
+  version = "0.17.3";
+  pyproject = true;
 
   disabled = pythonOlder "3.11"; # missing taskgroup dependency
 
   src = fetchFromGitHub {
     owner = "pgjones";
     repo = "Hypercorn";
-    rev = version;
-    hash = "sha256-pIUZCQmC3c6FiV0iMMwJGs9TMi6B/YM+vaSx//sAmKE=";
+    tag = version;
+    hash = "sha256-AtSMURz1rOr6VTQ7L2EQ4XZeKVEGTPXTbs3u7IhnZo8";
   };
 
   postPatch = ''
@@ -35,27 +38,31 @@ buildPythonPackage rec {
   build-system = [ poetry-core ];
 
   dependencies = [
-    exceptiongroup
     h11
     h2
     priority
     wsproto
   ];
 
+  optional-dependencies = {
+    h3 = [ aioquic ];
+    trio = [ trio ];
+    uvloop = [ uvloop ];
+  };
+
   nativeCheckInputs = [
+    httpx
     pytest-asyncio
     pytest-trio
     pytestCheckHook
-  ];
+  ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
-  disabledTests = [
-    # https://github.com/pgjones/hypercorn/issues/217
-    "test_startup_failure"
-  ];
+  __darwinAllowLocalNetworking = true;
 
   pythonImportsCheck = [ "hypercorn" ];
 
   meta = with lib; {
+    changelog = "https://github.com/pgjones/hypercorn/blob/${src.tag}/CHANGELOG.rst";
     homepage = "https://github.com/pgjones/hypercorn";
     description = "ASGI web server inspired by Gunicorn";
     mainProgram = "hypercorn";
