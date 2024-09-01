From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/49] python312Packages.zeroconf: 0.132.2 -> 0.133.0
Date: Sun, 01 Sep 2024 02:37:12 +0000
Message-ID: <338722.patch.4c7f4d90f836@nixpkgs.nixlore.dev>
In-Reply-To: <338722@nixpkgs.nixlore.dev>
References: <338722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338722/commits/4c7f4d90f8364f53f602deb70a541e225075f615
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jstasiak/python-zeroconf/compare/refs/tags/0.132.2...0.133.0

Changelog: https://github.com/python-zeroconf/python-zeroconf/releases/tag/0.133.0
---
 .../python-modules/zeroconf/default.nix           | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/zeroconf/default.nix b/pkgs/development/python-modules/zeroconf/default.nix
index a611985ad855..c23d94c7af64 100644
--- a/pkgs/development/python-modules/zeroconf/default.nix
+++ b/pkgs/development/python-modules/zeroconf/default.nix
@@ -7,6 +7,7 @@
   ifaddr,
   poetry-core,
   pytest-asyncio,
+  pytest-cov-stub,
   pytest-timeout,
   pythonOlder,
   pytestCheckHook,
@@ -15,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "zeroconf";
-  version = "0.132.2";
+  version = "0.133.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -24,14 +25,9 @@ buildPythonPackage rec {
     owner = "jstasiak";
     repo = "python-zeroconf";
     rev = "refs/tags/${version}";
-    hash = "sha256-Jmz9zs//EVdBbEElq6OEfGZiOiMvjV5CJxZOM/lHvok=";
+    hash = "sha256-nS3zr+56K819GujzA4uLqcZJb4OxbAOV3FfxssDEEQA=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "Cython>=3.0.8" "Cython"
-  '';
-
   build-system = [
     cython
     poetry-core
@@ -42,14 +38,11 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytest-asyncio
+    pytest-cov-stub
     pytest-timeout
     pytestCheckHook
   ];
 
-  preCheck = ''
-    sed -i '/addopts/d' pyproject.toml
-  '';
-
   disabledTests = [
     # OSError: [Errno 19] No such device
     "test_close_multiple_times"
