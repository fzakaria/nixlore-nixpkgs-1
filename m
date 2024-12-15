From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.geocachingapi: 0.2.3 -> 0.3.0
Date: Sun, 15 Dec 2024 14:48:51 +0000
Message-ID: <365383.patch.5fe5c22a20e8@nixpkgs.nixlore.dev>
In-Reply-To: <365383@nixpkgs.nixlore.dev>
References: <365383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365383/commits/5fe5c22a20e8376d77a1ee8f84eecc2319707e0c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Sholofly/geocachingapi-python/compare/refs/tags/0.2.3...0.3.0

Changelog: https://github.com/Sholofly/geocachingapi-python/releases/tag/0.3.0
---
 .../python-modules/geocachingapi/default.nix      | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/geocachingapi/default.nix b/pkgs/development/python-modules/geocachingapi/default.nix
index 55e817ce2748..c20c548f77f7 100644
--- a/pkgs/development/python-modules/geocachingapi/default.nix
+++ b/pkgs/development/python-modules/geocachingapi/default.nix
@@ -5,14 +5,15 @@
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
+  reverse-geocode,
   setuptools-scm,
   yarl,
 }:
 
 buildPythonPackage rec {
   pname = "geocachingapi";
-  version = "0.2.3";
-  format = "setuptools";
+  version = "0.3.0";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -20,14 +21,15 @@ buildPythonPackage rec {
     owner = "Sholofly";
     repo = "geocachingapi-python";
     rev = "refs/tags/${version}";
-    hash = "sha256-C4nj4KFEwsY5V5f0Q1x+9sD8Ihz5m7b3jg2pOyB/pDg=";
+    hash = "sha256-zme1jqn3qtoo39zyj4dKxt9M7gypMqJu0bfgY1iYhjs=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aiohttp
     backoff
+    reverse-geocode
     yarl
   ];
 
@@ -39,7 +41,8 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python API to control the Geocaching API";
     homepage = "https://github.com/Sholofly/geocachingapi-python";
-    license = with licenses; [ mit ];
+    changelog = "https://github.com/Sholofly/geocachingapi-python/releases/tag/${version}";
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }
