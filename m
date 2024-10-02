From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] python312Packages.ircrobots: modernize
Date: Wed, 02 Oct 2024 14:49:04 +0000
Message-ID: <345945.patch.663225ca5859@nixpkgs.nixlore.dev>
In-Reply-To: <345945@nixpkgs.nixlore.dev>
References: <345945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345945/commits/663225ca5859d170e5d1b827d225130ac0b08361
X-GitHub-Login: jmatsushita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ircrobots/default.nix       | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/ircrobots/default.nix b/pkgs/development/python-modules/ircrobots/default.nix
index 370040f2b6fe..89e186f366db 100644
--- a/pkgs/development/python-modules/ircrobots/default.nix
+++ b/pkgs/development/python-modules/ircrobots/default.nix
@@ -2,21 +2,20 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
+  setuptools,
   anyio,
   asyncio-rlock,
   asyncio-throttle,
   ircstates,
   async-stagger,
   async-timeout,
-  python,
+  unittestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "ircrobots";
   version = "0.6.6";
-  format = "setuptools";
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jesopo";
@@ -25,10 +24,9 @@ buildPythonPackage rec {
     hash = "sha256-mIh3tERwHtGH9eA0AT8Lcnwp1Wn9lQhKkUjuZcOXO/c=";
   };
 
-  postPatch = ''
-    # too specific pins https://github.com/jesopo/ircrobots/issues/3
-    sed -iE 's/anyio.*/anyio/' requirements.txt
-  '';
+  build-system = [ setuptools ];
+
+  pythonRelaxDeps = true;
 
   propagatedBuildInputs = [
     anyio
@@ -39,9 +37,7 @@ buildPythonPackage rec {
     async-timeout
   ];
 
-  checkPhase = ''
-    ${python.interpreter} -m unittest test
-  '';
+  nativeCheckInputs = [ unittestCheckHook ];
 
   pythonImportsCheck = [ "ircrobots" ];
 
