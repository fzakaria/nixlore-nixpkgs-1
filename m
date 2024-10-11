From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3{11,12}Packages.uncompyle6: remove nose dependency
Date: Fri, 11 Oct 2024 23:04:54 +0000
Message-ID: <348013.patch.4c25f132374f@nixpkgs.nixlore.dev>
In-Reply-To: <348013@nixpkgs.nixlore.dev>
References: <348013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348013/commits/4c25f132374fb525563b55afffd7904ca9a82a1e
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream tests don’t use nose and we can’t run them anyway.
---
 pkgs/development/python-modules/uncompyle6/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/uncompyle6/default.nix b/pkgs/development/python-modules/uncompyle6/default.nix
index ec2bcae39a03..e5d9b4bef619 100644
--- a/pkgs/development/python-modules/uncompyle6/default.nix
+++ b/pkgs/development/python-modules/uncompyle6/default.nix
@@ -2,11 +2,9 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonOlder,
   setuptools,
   spark-parser,
   xdis,
-  nose,
   pytestCheckHook,
   hypothesis,
   six,
@@ -32,7 +30,6 @@ buildPythonPackage rec {
   pythonRelaxDeps = [ "spark-parser" ];
 
   nativeCheckInputs = [
-    nose
     pytestCheckHook
     hypothesis
     six
@@ -40,7 +37,7 @@ buildPythonPackage rec {
 
   # No tests are provided for versions past 3.8,
   # as the project only targets bytecode of versions <= 3.8
-  doCheck = pythonOlder "3.9";
+  doCheck = false;
 
   meta = {
     description = "A bytecode decompiler for Python versions 3.8 and below";
