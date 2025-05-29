From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rflink: 0.0.66 -> 0.0.67
Date: Thu, 29 May 2025 17:31:45 +0000
Message-ID: <412137.patch.cedbd5dfb716@nixpkgs.nixlore.dev>
In-Reply-To: <412137@nixpkgs.nixlore.dev>
References: <412137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412137/commits/cedbd5dfb716941ccd0c9690b7e3cb6d9308dd7b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aequitas/python-rflink/compare/refs/tags/0.0.66...refs/tags/0.0.67

Changelog: https://github.com/aequitas/python-rflink/releases/tag/0.0.67
---
 .../python-modules/rflink/default.nix         | 26 +++++++------------
 1 file changed, 9 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/rflink/default.nix b/pkgs/development/python-modules/rflink/default.nix
index a71ab45cabed..e26985722b96 100644
--- a/pkgs/development/python-modules/rflink/default.nix
+++ b/pkgs/development/python-modules/rflink/default.nix
@@ -2,35 +2,31 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  async-timeout,
   docopt,
   pyserial,
-  pyserial-asyncio,
+  pyserial-asyncio-fast,
   setuptools,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "rflink";
-  version = "0.0.66";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  version = "0.0.67";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aequitas";
     repo = "python-rflink";
     tag = version;
-    hash = "sha256-n6VLa0xX1qewMS7Kv+kiitezWRbRvDJRNuOmA7IV6u0=";
+    hash = "sha256-LAmn9/l+J++CvRa5gypuoQ41mZVSoVqbPpbqVSP6CN4=";
   };
 
-  propagatedBuildInputs = [
-    async-timeout
+  build-system = [ setuptools ];
+
+  dependencies = [
     docopt
     pyserial
-    pyserial-asyncio
-    setuptools
+    pyserial-asyncio-fast
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
@@ -38,10 +34,6 @@ buildPythonPackage rec {
   postPatch = ''
     substituteInPlace setup.py \
       --replace "version=version_from_git()" "version='${version}'"
-
-    substituteInPlace rflinkproxy/__main__.py --replace-fail \
-      "with async_timeout.timeout(CONNECTION_TIMEOUT):" \
-      "async with async_timeout.timeout(CONNECTION_TIMEOUT):"
   '';
 
   pythonImportsCheck = [ "rflink.protocol" ];
@@ -49,7 +41,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Library and CLI tools for interacting with RFlink 433MHz transceiver";
     homepage = "https://github.com/aequitas/python-rflink";
-    changelog = "https://github.com/aequitas/python-rflink/releases/tag/${version}";
+    changelog = "https://github.com/aequitas/python-rflink/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ dotlambda ];
   };
